import subprocess
import os
import tempfile
import shutil
import logging
import time
import hashlib
from datetime import datetime
from urllib.parse import urlparse
import mysql.connector
from pathlib import Path


# ==== [ C O N F I G ] ====

root_path = "/var/www/example.com/html/pfFeeds/mirror/"

RETRIES = 2
TIMEOUT = 30
RETRY_DELAY = 5

conn = mysql.connector.connect(
    host="",
    port="",
    user="",
    password="",
    database=""
)

# ==== [ E N D   C O N F I G ] ====


logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s"
)


# validate HTTP: and HTTPS: only URLs (LFI protection)
def validate_url(url: str) -> bool:
    parsed = urlparse(url)
    return parsed.scheme in ("http", "https") and parsed.netloc != ""



def file_info(path):
    try:
        with open(path, "rb") as f:
            data = f.read()
        size = os.path.getsize(path)
        return hashlib.md5(data).hexdigest(), size
    except FileNotFoundError:
        return None, None



def download_file(url, output_file):
    if not validate_url(url):
         raise ValueError("Only HTTP/HTTPS URLs are allowed")

    http_code = None

    for attempt in range(1, RETRIES + 1):
        try:
            logging.info(f"Attempt {attempt}/{RETRIES} downloading {url}")

            cmd = [
                "/usr/bin/curl",
                "-L",
                "-s",
                "--max-time", str(TIMEOUT),
                "-o", output_file,
                "-w", "%{http_code}",
                url
            ]

            result = subprocess.run(
                cmd,
                capture_output=True,
                text=True,
                check=True,
                timeout=TIMEOUT + 5
            )

            http_code = result.stdout.strip()
            logging.info(f"Download finished with HTTP code {http_code}")

            return http_code

        except subprocess.TimeoutExpired:
            logging.error("Process timeout expired")

        except subprocess.CalledProcessError as e:
            logging.error("curl returned non-zero exit status")
            logging.error(e.stderr)

        except Exception as e:
            logging.exception(f"Unexpected error: {e}")

        if attempt < RETRIES:
            logging.info(f"Retrying in {RETRY_DELAY} seconds...")
            time.sleep(RETRY_DELAY)

    logging.error("All retry attempts failed")
    return http_code


cursor = conn.cursor(dictionary=True)


# id 			: group ID [KEY]
# feed_group		: Feed group (PRI1, PRI2, .. DoH, SCANNERS etc)
# feed_type		: IPv4 or DNSBL
# feed_id		: Unique feed ID record (1..190)
# group_id		: Group ID [FOREIGN KEY FOT pfb_groups]
# source		: Feed source name (Easylist, CINS Army, Green Snow etc)
# source_website	: Source URL (https://www.botvrij.eu/, https://cinsarmy.com/ etc)
# header		: Feed name (GreenSnow, AZORult, EasyList_Russian etc)
# download_url		: Feed URL (download link)
# save_to		: Save to file (advblock_rus.txt, ip-blacklist.txt etc)
# size_kb		: Feed size (KB)
# last_check		: Date of last check
# last_modified		: Date of last feed update (checksum cmp.)
# last_http_code	: Last HTTP code (200 OK, 404, 403, 500 etc)
# last_hash		: md5 checksum
# total_count		: Download counts (all)
# errors_count		: Non 200-OK HTTP codes count
# is_active		: 1 - to download, 0 - not to download
# comment		: Comment

query = """
SELECT
    g.id,
    g.feed_group,
    CASE
        WHEN g.feed_type = '0' THEN 'IPv4'
        WHEN g.feed_type = '1' THEN 'DNSBL'
    END       AS feed_type,
    f.id      AS feed_id,
    f.header,
    f.download_url,
    f.save_to,
    f.last_hash,
    f.errors_count
FROM pfb_groups g
LEFT JOIN pfb_feeds f ON f.group_id = g.id WHERE is_active = 1
ORDER BY g.id, f.id;
"""

cursor.execute(query)

# query to array
rows = cursor.fetchall()

for row in rows:
    full_path = root_path + row["feed_type"] + "/" + row["feed_group"]
    path = Path(full_path)
    path.mkdir(parents=True, exist_ok=True)

    temp_file = tempfile.mktemp()
    status_code = download_file(row["download_url"], temp_file)
    has_changes = False

    hash, size = file_info(temp_file)

    if status_code == "200":
       if hash != row["last_hash"] and size > 16:
        try:
            shutil.copy(temp_file, full_path + "/" + row["save_to"])
            has_changes = True
            logging.info(f"Feed file is copied")
        except Exception as e:
            logging.error("File copy error")
    else:
        logging.error("Non 200-OK http code!    [ skipped ]")

    last_modified = datetime.now() if has_changes else None
    error_increment = 1 if status_code != "200" else 0

    if os.path.exists(temp_file):
        os.remove(temp_file)

    query = """
    UPDATE pfb_feeds
    SET
       last_check = NOW(),
       last_modified = IFNULL(%s, last_modified),
       last_http_code = %s,
       last_hash = IFNULL(%s, last_hash),
       size_kb = IFNULL(%s, size_kb),
       total_count = total_count + 1,
       errors_count = errors_count + %s
    WHERE id = %s
    """

    cursor.execute(query,(last_modified, status_code, hash, size, error_increment, row["feed_id"]))
    print(str(row["feed_id"]) + ": " + row["download_url"] + " HTTP status code: ", status_code)

conn.commit()
cursor.close()
conn.close()

