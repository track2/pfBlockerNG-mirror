
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `pfFeeds_mirror`
--

-- --------------------------------------------------------

--
-- Table structure for table `pfb_feeds`
--

CREATE TABLE `pfb_feeds` (
  `id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `source` varchar(128) NOT NULL,
  `source_website` varchar(256) NOT NULL,
  `download_url` varchar(256) NOT NULL,
  `header` varchar(100) NOT NULL,
  `save_to` varchar(100) NOT NULL,
  `size_kb` int(11) DEFAULT NULL,
  `lines_count` int(11) DEFAULT NULL,
  `last_check` datetime DEFAULT NULL,
  `last_modified` datetime DEFAULT NULL,
  `last_http_code` varchar(5) DEFAULT NULL,
  `last_hash` varchar(32) DEFAULT NULL,
  `total_count` varchar(100) DEFAULT NULL,
  `errors_count` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `use_in_prod` enum('0','1') DEFAULT NULL,
  `comment` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pfb_feeds`
--

INSERT INTO `pfb_feeds` (`id`, `group_id`, `source`, `source_website`, `download_url`, `header`, `save_to`, `size_kb`, `lines_count`, `last_check`, `last_modified`, `last_http_code`, `last_hash`, `total_count`, `errors_count`, `is_active`, `use_in_prod`, `comment`) VALUES
(1, 1, 'Abuse Feodo Tracker', 'https://feodotracker.abuse.ch/', 'https://feodotracker.abuse.ch/downloads/ipblocklist_recommended.txt', 'Abuse_Feodo_C2', 'ipblocklist_recommended.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(2, 1, 'Abuse SSL Blacklist', 'https://sslbl.abuse.ch/', 'https://sslbl.abuse.ch/blacklist/sslipblacklist.txt', 'Abuse_SSLBL', 'sslipblacklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(3, 1, 'CINS Army', 'https://cinsarmy.com/', 'https://cinsarmy.com/list/ci-badguys.txt', 'CINS_army', 'ci-badguys.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(4, 1, 'Emerging Threats', 'http://doc.emergingthreats.net/bin/view/Main/AllRulesets', 'https://rules.emergingthreats.net/fwrules/emerging-Block-IPs.txt', 'ET_Block', 'emerging-Block-IPs.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(5, 1, 'Emerging Threats', 'http://doc.emergingthreats.net/bin/view/Main/CompromisedHost', 'https://rules.emergingthreats.net/blockrules/compromised-ips.txt', 'ET_Comp', 'compromised-ips.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(6, 1, 'Internet Storm Center', 'https://isc.sans.edu/', 'https://isc.sans.edu/block.txt', 'ISC_Block', 'block.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(7, 1, 'Pulsedive', 'https://pulsedive.com/products/feed.php', 'https://pulsedive.com/premium?key=_API_KEY_&types=ip', 'Pulsedive', 'pulsedive.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(8, 1, 'Spamhaus', 'https://www.spamhaus.org/drop/', 'https://www.spamhaus.org/drop/drop.txt', 'Spamhaus_Drop', 'drop.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(9, 1, 'Spamhaus', 'https://www.spamhaus.org/drop/', 'https://www.spamhaus.org/drop/edrop.txt', 'Spamhaus_eDrop', 'edrop.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(10, 1, 'Talos-Snort', 'https://www.talosintelligence.com/', 'https://talosintelligence.com/documents/ip-blacklist', 'Talos_BL', 'ip-blacklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(11, 2, 'Alienvault', 'https://www.alienvault.com/', 'https://reputation.alienvault.com/reputation.snort.gz', 'Alienvault', 'reputation.snort.gz', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(12, 3, 'Bambenek Consulting', 'https://faf.bambenekconsulting.com/feeds/', 'https://_API_KEY_@faf.bambenekconsulting.com/feeds/dga/c2-ipmasterlist-high.txt', 'BBC_C2', 'c2-ipmasterlist-high.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(13, 3, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/all.txt', 'BlockListDE_All', 'blocklistde_all.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(14, 3, 'BotScout', 'https://botscout.com/', 'https://botscout.com/last_caught_cache.txt', 'BotScout', 'last_caught_cache.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(15, 3, 'Daniel Gerzo', 'http://danger.rulez.sk/index.php/bruteforceblocker/', 'http://danger.rulez.sk/projects/bruteforceblocker/blist.php', 'DangerRulez', 'blist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(16, 3, 'Green Snow', 'https://greensnow.co/', 'https://blocklist.greensnow.co/greensnow.txt', 'GreenSnow', 'greensnow.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(17, 3, 'MaxMind', 'https://www.maxmind.com/en/high-risk-ip-sample-list', 'https://www.maxmind.com/en/high-risk-ip-sample-list', 'MaxMind_BD_Proxy', 'high-risk-ip-sample-list', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(18, 3, 'Stop Forum Spam', 'https://www.stopforumspam.com/', 'https://www.stopforumspam.com/downloads/toxic_ip_cidr.txt', 'SFS_Toxic', 'toxic_ip_cidr.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(19, 4, 'AZORult Tracker', 'https://azorult-tracker.net/about', 'https://azorult-tracker.net/api/list/ip?format=plain', 'AZORult', 'azorult_plain.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(20, 4, 'Binary Defense', 'https://www.binarydefense.com/', 'https://www.binarydefense.com/banlist.txt', 'BDS_Ban', 'banlist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(21, 4, 'Botvrij', 'https://www.botvrij.eu/', 'https://www.botvrij.eu/data/ioclist.ip-dst.raw', 'Botvrij_IP', 'ioclist.ip-dst.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(22, 4, 'CoinBlocker', 'https://zerodot1.gitlab.io/CoinBlockerListsWeb/index.html', 'https://zerodot1.gitlab.io/CoinBlockerLists/MiningServerIPList.txt', 'CoinBlocker', 'MiningServerIPList.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(23, 4, 'Cyber Crime WHQ', 'https://cybercrime-tracker.net/about.php', 'https://cybercrime-tracker.net/fuckerz.php', 'CCT_IP', 'fuckerz.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(24, 4, 'Darklist.de', 'https://www.darklist.de/', 'https://www.darklist.de/raw.php', 'Darklist', 'darklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(25, 4, 'Internet Storm Center', 'https://isc.sans.edu/', 'https://isc.sans.edu/api/threatlist/miner', 'ISC_Miner', 'isc_miner.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(26, 4, 'Myip.ms', 'https://myip.ms/browse/blacklist/', 'https://www.myip.ms/files/blacklist/csf/latest_blacklist.txt', 'Myip_BL', 'latest_blacklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(27, 4, 'NoVirusThanks', 'http://www.ipspamlist.com/', 'http://www.ipspamlist.com/public_feeds.csv', 'NVT_BL', 'public_feeds.csv', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(28, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php', 'HoneyPot_IPs', 'list_of_ips.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(29, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=b', 'HoneyPot_Bad', 'list_bad.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(30, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=p', 'HoneyPot_Com', 'list_com.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(31, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=d', 'HoneyPot_Dict', 'list_dict.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(32, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=h', 'HoneyPot_Harv', 'list_harv.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(33, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=w', 'HoneyPot_Mal', 'list_mal.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(34, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=r', 'HoneyPot_Rule', 'list_rule.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(35, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=se', 'HoneyPot_Search', 'list_search.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(36, 4, 'Project HoneyPot', 'https://www.projecthoneypot.org/', 'https://www.projecthoneypot.org/list_of_ips.php?t=s', 'HoneyPot_Spam', 'list_spam.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(37, 5, 'BBcan177', 'https://forum.netgate.com/user/bbcan177', 'https://gist.githubusercontent.com/BBcan177/bf29d47ea04391cb3eb0/raw', 'MS_1', 'BBcan177.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(38, 6, 'The Great Wall', 'https://github.com/Sekhan/TheGreatWall', 'https://raw.githubusercontent.com/Sekhan/TheGreatWall/master/TheGreatWall_ipv4', 'TheGreatWall_DoH_IP', 'TheGreatWall_ipv4.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(39, 7, 'Internet Storm Center - Errata Security Masscan', 'https://blog.erratasec.com/', 'https://isc.sans.edu/api/threatlist/erratasec', 'ISC_Errata', 'erratasec.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(40, 7, 'Internet Storm Center - Shodan', 'https://isc.sans.edu/', 'https://isc.sans.edu/api/threatlist/shodan/', 'ISC_Shodan', 'isc_shodan.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(41, 7, 'Internet Storm Center - Rapid7 Sonar', 'https://www.rapid7.com/research/project-sonar/', 'https://isc.sans.edu/api/threatlist/rapid7sonar', 'ISC_Rapid7Sonar', 'rapid7sonar.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(42, 7, 'Internet Storm Center - ShadowServer', 'https://www.shadowserver.org/', 'https://isc.sans.edu/api/threatlist/shadowserver', 'ISC_Shadowserver', 'shadowserver.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(43, 7, 'Internet Storm Center - Onyphe', 'https://isc.sans.edu/', 'https://isc.sans.edu/api/threatlist/onyphe', 'ISC_Onyphe', 'onyphe.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(44, 7, 'Maltrail', 'https://github.com/stamparm/maltrail', 'https://raw.githubusercontent.com/stamparm/maltrail/master/trails/static/mass_scanner.txt', 'Maltrail_Scanners_All', 'maltrail_mass_scanner.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(45, 8, 'Stop Forum Spam', 'https://www.stopforumspam.com/downloads', 'https://www.stopforumspam.com/downloads/bannedips.zip', 'SFS_IPs', 'bannedips.zip', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(46, 9, 'Binary Defense', 'https://www.binarydefense.com/', 'https://www.binarydefense.com/tor.txt', 'BDS_TOR', 'tor.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(47, 9, 'Dan.me', 'https://www.dan.me.uk/', 'https://www.dan.me.uk/torlist/?exit', 'DMe_TOR_EN', 'torlist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(48, 9, 'Rueckgr Tor', 'https://torstatus.rueckgr.at/', 'https://torstatus.rueckgr.at/ip_list_all.php/Tor_ip_list_ALL.csv', 'RUECKGR_TOR_All', 'tor_ip_list_ALL.csv', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(49, 9, 'Emerging Threats', 'http://doc.emergingthreats.net/bin/view/Main/TorRules', 'https://rules.emergingthreats.net/blockrules/emerging-tor.rules', 'ET_TOR_All', 'emerging-tor.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(50, 9, 'Tor Project Bulk Exit List', 'https://www.torproject.org/', 'https://check.torproject.org/torbulkexitlist', 'PROJECT_TOR_EN', 'torbulkexitlist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(51, 9, 'Internet Storm Center', 'https://isc.sans.edu/', 'https://isc.sans.edu/api/threatlist/torexit', 'ISC_TOR', 'torexit.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(52, 10, 'Lashback', 'https://blacklist.lashback.com/', 'http://www.unsubscore.com/blacklist.txt', 'LB_BL', 'blacklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(53, 10, 'Nix Spam', 'https://www.heise.de/ix/NiX-Spam-DNSBL-and-blacklist-for-download-499637.html', 'https://www.nixspam.net/download/nixspam-ip.dump.gz', 'Nix_Spam', 'nixspam-ip.dump.gz', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(54, 10, 'SpamCop', 'https://www.spamcop.net/spamstats.shtml', 'https://www.spamcop.net/w3m?action=map;net=cmaxratio;mask=65535;sort=spamcnt;format=text', 'SpamCop_SC', 'spamcop.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(55, 10, 'Toasted Spam', 'http://toastedspam.com/', 'http://toastedspam.com/deny', 'Toastedspam', 'toastedspam.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(56, 11, 'Public DNS', 'https://public-dns.info/', 'https://public-dns.info/nameservers.txt', 'Public_DNS4', 'nameservers.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(57, 12, 'Internic', 'https://www.internic.net/', 'https://www.internic.net/domain/named.root', 'Resolver4', 'internic.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(58, 13, 'Clarketm', 'https://github.com/clarketm/proxy-list', 'https://raw.githubusercontent.com/clarketm/proxy-list/master/proxy-list-raw.txt', 'Clarketm_Proxy_IP', 'proxy-list-raw.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(59, 14, 'Ngosang', 'https://github.com/ngosang/trackerslist', 'https://raw.githubusercontent.com/ngosang/trackerslist/master/trackers_all_ip.txt', 'NGOSANG_TORRENT_IP', 'trackers_all_ip.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(60, 15, 'Ejrv VPN', 'https://github.com/ejrv/VPNs', 'https://raw.githubusercontent.com/ejrv/VPNs/master/vpn-ipv4.txt', 'Ejrv_VPNv4', 'vpn-ipv4.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(61, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/apache.txt', 'BlockListDE_Apache', 'apache.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(62, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://www.blocklist.de/lists/asterisk.txt', 'BlockListDE_Asterisk', 'asterisk.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(63, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/bots.txt', 'BlockListDE_Bots', 'bots.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(64, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/bruteforcelogin.txt', 'BlockListDE_Brute', 'bruteforcelogin.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(65, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://www.blocklist.de/lists/email.txt', 'BlockListDE_Email', 'email.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(66, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/ftp.txt', 'BlockListDE_FTP', 'ftp.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(67, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://www.blocklist.de/lists/proftpd.txt', 'BlockListDE_FTPD', 'proftpd.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(68, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://www.blocklist.de/lists/ircbot.txt', 'BlockListDE_IRC', 'ircbot.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(69, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/imap.txt', 'BlockListDE_IMAP', 'imap.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(70, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/mail.txt', 'BlockListDE_Mail', 'mail.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(71, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://www.blocklist.de/lists/pop3.txt', 'BlockListDE_POP3', 'pop3.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(72, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://www.blocklist.de/lists/postfix.txt', 'BlockListDE_Postfix', 'postfix.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(73, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/sip.txt', 'BlockListDE_SIP', 'sip.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(74, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/ssh.txt', 'BlockListDE_SSH', 'ssh.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(75, 16, 'BlockList DE', 'https://www.blocklist.de/', 'https://lists.blocklist.de/lists/strongips.txt', 'BlockListDE_Strong', 'strongips.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(76, 17, 'AWS', 'https://docs.aws.amazon.com/general/latest/gr/aws-ip-ranges.html', 'https://ip-ranges.amazonaws.com/ip-ranges.json', 'AWS', 'aws_ip_ranges.json', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(77, 18, 'EasyList', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/easylist_noelemhide.txt', 'EasyList', 'easylist_noelemhide.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(78, 18, 'EasyPrivacy', 'https://easylist.to/', 'https://easylist.to/easylist/easyprivacy.txt', 'EasyPrivacy', 'easyprivacy.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(79, 18, 'EasyList Arabic', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/Liste_AR.txt', 'EasyList_Arabic', 'Liste_AR.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(80, 18, 'EasyList Bulgarian', 'https://easylist.to/', 'https://stanev.org/abp/adblock_bg.txt', 'EasyList_Bulgarian', 'adblock_bg.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(81, 18, 'EasyList Chinese', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/easylistchina.txt', 'EasyList_Chinese', 'easylistchina.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(82, 18, 'EasyList Czech/Slovak', 'https://easylist.to/', 'https://raw.githubusercontent.com/tomasko126/easylistczechandslovak/master/filters.txt', 'EasyList_Czech_Slovak', 'filters.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(83, 18, 'EasyList Dutch', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/easylistdutch.txt', 'EasyList_Dutch', 'easylistdutch.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(84, 18, 'EasyList Finland', 'https://easylist.to/', 'https://raw.githubusercontent.com/finnish-easylist-addition/finnish-easylist-addition/master/Finland_adb.txt', 'EasyList_Finland', 'Finland_adb.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(85, 18, 'EasyList French', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/liste_fr.txt', 'EasyList_French', 'liste_fr.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(86, 18, 'EasyList German', 'https://easylist.to/', 'https://easylist.to/easylistgermany/easylistgermany.txt', 'EasyList_German', 'easylistgermany.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(87, 18, 'EasyList Greek', 'https://easylist.to/', 'https://www.void.gr/kargig/void-gr-filters.txt', 'EasyList_Greek', 'void-gr-filters.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(88, 18, 'EasyList Hebrew', 'https://easylist.to/', 'https://raw.githubusercontent.com/easylist/EasyListHebrew/master/EasyListHebrew.txt', 'EasyList_Hebrew', 'EasyListHebrew.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(89, 18, 'EasyList Indonesian', 'https://easylist.to/', 'https://raw.githubusercontent.com/heradhis/indonesianadblockrules/master/subscriptions/abpindo.txt', 'EasyList_Indonesian', 'abpindo.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(90, 18, 'EasyList Italian', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/easylistitaly.txt', 'EasyList_Italian', 'easylistitaly.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(91, 18, 'EasyList Japanese', 'https://easylist.to/', 'https://raw.githubusercontent.com/k2jp/abp-japanese-filters/master/abp_jp.txt', 'EasyList_Japanese', 'abp_jp.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(92, 18, 'EasyList Latvian', 'https://easylist.to/', 'https://notabug.org/latvian-list/adblock-latvian/raw/master/lists/latvian-list.txt', 'EasyList_Latvian', 'latvian-list.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(93, 18, 'EasyList Lithuanian', 'https://easylist.to/', 'https://raw.githubusercontent.com/EasyList-Lithuania/easylist_lithuania/master/easylistlithuania.txt', 'EasyList_Lithuanian', 'easylistlithuania.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(94, 18, 'EasyList Norwegian/Danish/Icelandic', 'https://easylist.to/', 'https://raw.githubusercontent.com/DandelionSprout/adfilt/master/NorwegianExperimentalList%20alternate%20versions/AdawayHosts', 'EasyList_Norwegian_Danish_Icelandic', 'AdawayHosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(95, 18, 'EasyList Polish', 'https://easylist.to/', 'https://raw.githubusercontent.com/MajkiIT/polish-ads-filter/master/polish-adblock-filters/adblock.txt', 'EasyList_Polish', 'adblock_polish.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(96, 18, 'EasyList Portuguese', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/easylistportuguese.txt', 'EasyList_Portuguese', 'easylistportuguese.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(97, 18, 'EasyList Russian', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/advblock.txt', 'EasyList_Russian', 'advblock_rus.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(98, 18, 'EasyList Spanish', 'https://easylist.to/', 'https://easylist-downloads.adblockplus.org/easylistspanish.txt', 'EasyList_Spanish', 'easylistspanish.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(99, 18, 'EasyList Turkish', 'https://easylist.to/', 'https://adguard.com/en/filter-rules.html?id=13', 'EasyList_Turkish', 'easylist_turkish.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(100, 18, 'EasyList Vietnamese', 'https://easylist.to/', 'https://raw.githubusercontent.com/abpvn/abpvn/master/filter/abpvn.txt', 'EasyList_Vietnamese', 'abpvn.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(101, 19, 'Adaway', 'https://adaway.org/', 'https://adaway.org/hosts.txt', 'Adaway', 'hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(102, 19, 'Disconnect.Me', 'https://disconnect.me/disconnect', 'https://s3.amazonaws.com/lists.disconnect.me/simple_ad.txt', 'D_Me_ADs', 'simple_ad.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(103, 19, 'Disconnect.Me', 'https://disconnect.me/disconnect', 'https://s3.amazonaws.com/lists.disconnect.me/simple_tracking.txt', 'D_Me_Tracking', 'simple_tracking.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(104, 19, 'Yoyo', 'https://pgl.yoyo.org/adservers/', 'https://pgl.yoyo.org/adservers/serverlist.php?hostformat=nohtml', 'Yoyo', 'yoyo.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(105, 20, 'Steven Black', 'https://github.com/StevenBlack/hosts', 'https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts', 'StevenBlack_ADs', 'StevenBlack_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, '1', NULL),
(106, 21, 'Edwin-zvs', 'https://github.com/edwin-zvs/email-providers', 'https://raw.githubusercontent.com/edwin-zvs/email-providers/master/email-providers.csv', 'Edwin_Email', 'email-providers.csv', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(107, 22, 'Dan Pollock', 'https://someonewhocares.org/', 'https://someonewhocares.org/hosts/hosts', 'SWC', 'swc_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(108, 22, 'Disconnect.Me', 'https://disconnect.me/disconnect', 'https://s3.amazonaws.com/lists.disconnect.me/simple_malvertising.txt', 'D_Me_Malv', 'simple_malvertising.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(109, 22, 'Disconnect.Me', 'https://disconnect.me/disconnect', 'https://s3.amazonaws.com/lists.disconnect.me/simple_malware.txt', 'D_Me_Malw', 'simple_malware.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(110, 22, 'Maltrail', 'https://github.com/stamparm/maltrail', 'https://raw.githubusercontent.com/stamparm/aux/master/maltrail-malware-domains.txt', 'Maltrail_BD', 'maltrail-malware-domains.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(111, 22, 'MVPS Hosts', 'https://winhelp2002.mvps.org/', 'https://winhelp2002.mvps.org/hosts.txt', 'MVPS', 'mvps_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(112, 22, 'Spam404', 'http://www.spam404.com/blog/category/Blacklist', 'https://raw.githubusercontent.com/Dawsey21/Lists/master/main-blacklist.txt', 'Spam404', 'main-blacklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(113, 22, 'Stop Forum Spam', 'https://www.stopforumspam.com/downloads', 'https://www.stopforumspam.com/downloads/toxic_domains_whole.txt', 'SFS_Toxic_BD', 'toxic_domains_whole.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(114, 23, 'Abuse URLhaus', 'https://urlhaus.abuse.ch/', 'https://urlhaus.abuse.ch/downloads/hostfile/', 'Abuse_urlhaus', 'urlhaus_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(115, 23, 'Bambenek Consulting', 'https://faf.bambenekconsulting.com/feeds/', 'https://_API_KEY_@faf.bambenekconsulting.com/feeds/dga/c2-dommasterlist-high.txt', 'BBC_DC2', 'c2-dommasterlist-high.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(116, 23, 'Internet Storm Center', 'https://isc.sans.edu/suspicious_domains.html', 'https://isc.sans.edu/feeds/suspiciousdomains_High.txt', 'ISC_SDH', 'suspiciousdomains_High.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(117, 23, 'Malware Patrol', 'https://lists.malwarepatrol.net/', 'https://lists.malwarepatrol.net/cgi/getfile?receipt=_API_KEY_&product=37&list=pfblockerng', 'MPatrol', 'mpatrol.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(118, 23, 'OpenPhish', 'https://openphish.com/phishing_feeds.html', 'https://openphish.com/feed.txt', 'OpenPhish', 'openphish_feed.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(119, 23, 'PhishTank', 'https://www.phishtank.com/', 'https://data.phishtank.com/data/online-valid.csv.bz2', 'PhishTank', 'online-valid.csv.bz2', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(120, 24, 'BBcan177', 'https://forum.netgate.com/user/bbcan177', 'https://gist.githubusercontent.com/BBcan177/4a8bf37c131be4803cb2/raw', 'MS_2', 'BBcan177.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(121, 25, 'Enumer', 'http://enumer.org/', 'http://enumer.org/public-stun.txt', 'ENUMER_STUN', 'public-stun.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(122, 26, 'The Great Wall', 'https://github.com/Sekhan/TheGreatWall', 'https://raw.githubusercontent.com/Sekhan/TheGreatWall/master/TheGreatWall.txt', 'TheGreatWall_DoH', 'TheGreatWall.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(123, 26, 'Bambenek Consulting', 'https://github.com/bambenek/block-doh', 'https://raw.githubusercontent.com/bambenek/block-doh/master/doh-hosts.txt', 'Bambenek_DoH', 'doh-hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(124, 26, 'Dallas Haselhorst', 'https://github.com/oneoffdallas/dohservers', 'https://raw.githubusercontent.com/oneoffdallas/dohservers/master/list.txt', 'Oneoffdallas_DoH', 'list.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(125, 27, 'Ngosang', 'https://github.com/ngosang/trackerslist', 'https://raw.githubusercontent.com/ngosang/trackerslist/master/trackers_all.txt', 'NGOSANG_TORRENT', 'ngosang_trackers_all.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(126, 28, 'Bambenek Consulting', 'https://faf.bambenekconsulting.com/feeds/', 'https://_API_KEY_@faf.bambenekconsulting.com/feeds/dga-feed-high.gz', 'BBC_DGA', 'dga-feed-high.gz', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(127, 29, 'Abuse', 'https://threatfox.abuse.ch/', 'https://threatfox.abuse.ch/downloads/hostfile/', 'Abuse_ThreatFox', 'abuse_hostfile.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(128, 29, 'The AntiSocial Engineer', 'https://theantisocialengineer.com/blacklist/', 'https://theantisocialengineer.com/AntiSocial_Blacklist_Community_V1.txt', 'AntiSocial_UK_BD', 'AntiSocial_Blacklist_Community_V1.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(129, 29, 'AZORult Tracker', 'https://azorult-tracker.net/about', 'https://azorult-tracker.net/api/list/domain?format=plain', 'AZORult_BD', 'azorult_domains.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(130, 29, 'Botvrij', 'https://www.botvrij.eu/', 'https://www.botvrij.eu/data/ioclist.domain.raw', 'Botvrij_Dom', 'ioclist_domain.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(131, 29, 'c-APT-ure', 'https://c-apt-ure.blogspot.com/', 'http://security-research.dyndns.org/pub/malware-feeds/ponmocup-infected-domains-shadowserver.csv', 'Ponmocup', 'ponmocup-infected-domains-shadowserver.csv', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(132, 29, 'Cyber Crime WHQ', 'https://cybercrime-tracker.net/about.php', 'https://cybercrime-tracker.net/all.php', 'CCT_BD', 'cct_all.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(133, 29, 'Gwillem', 'https://github.com/gwillem/magento-malware-scanner/tree/master/rules', 'https://raw.githubusercontent.com/gwillem/magento-malware-scanner/master/rules/burner-domains.txt', 'Magento', 'burner-domains.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(134, 29, 'H3X', 'https://tracker.h3x.eu/about/', 'https://tracker.h3x.eu/api/sites_1month.php', 'H3X_1M', 'sites_1month.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(135, 29, 'Malc0de', 'https://malc0de.com/', 'https://malc0de.com/bl/BOOT', 'Malc0de', 'malc0de.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(136, 29, 'Maltrail', 'https://github.com/stamparm/blackbook', 'https://raw.githubusercontent.com/stamparm/blackbook/master/blackbook.txt', 'Maltrail_Blackbook', 'blackbook.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(137, 29, 'Pulsedive', 'https://pulsedive.com/products/feed.php', 'https://pulsedive.com/premium?key=_API_KEY_&types=domain', 'Pulsedive_BD', 'pulsedive.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(138, 29, 'Steven Black', 'https://github.com/StevenBlack/hosts', 'https://raw.githubusercontent.com/StevenBlack/hosts/master/data/StevenBlack/hosts', 'StevenBlack_BD', 'StevenBlack_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(139, 29, 'VXVault', 'http://vxvault.net/ViriList.php', 'http://vxvault.net/URL_List.php', 'VXVault', 'vxvault.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(140, 29, 'Mitchell Krog', 'https://github.com/mitchellkrogza/Badd-Boyz-Hosts', 'https://raw.githubusercontent.com/mitchellkrogza/Badd-Boyz-Hosts/master/hosts', 'Krog_BD', 'krogbd_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(141, 29, 'KAD', 'https://github.com/azet12/KAD', 'https://raw.githubusercontent.com/azet12/KADhosts/master/KADhosts.txt', 'KAD_BD', 'KADhosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(142, 29, 'Kowabit', 'https://www.kowabit.de/blcklst/', 'https://list.kwbt.de/fritzboxliste.txt', 'Kowabit', 'fritzboxliste.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(143, 29, 'Joewein', 'https://www.joewein.de/sw/bl-text.htm', 'https://www.joewein.net/dl/bl/dom-bl-base.txt', 'Joewein_base', 'dom-bl-base.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(144, 29, 'Joewein', 'https://www.joewein.de/sw/bl-text.htm', 'https://www.joewein.net/dl/bl/dom-bl.txt', 'Joewein_new', 'dom-bl.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(145, 29, 'Piwik', 'https://github.com/piwik/referrer-spam-blacklist', 'https://raw.githubusercontent.com/piwik/referrer-spam-blacklist/master/spammers.txt', 'Piwik_Spam', 'spammers.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(146, 29, 'Quidsup', 'https://quidsup.net/notrack/blocklist.php', 'https://gitlab.com/quidsup/notrack-blocklists/raw/master/notrack-blocklist.txt', 'Quidsup_Trackers', 'notrack-blocklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(147, 29, 'Quidsup', 'https://quidsup.net/notrack/blocklist.php', 'https://gitlab.com/quidsup/notrack-blocklists/raw/master/notrack-malware.txt', 'Quidsup_Mal', 'notrack-malware.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(148, 29, 'Yhonay', 'https://github.com/Yhonay/antipopads', 'https://raw.githubusercontent.com/Yhonay/antipopads/master/hosts', 'Yhonay_BD', 'yhonay_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(149, 29, 'yHosts', 'https://github.com/vokins/yhosts', 'https://raw.githubusercontent.com/vokins/yhosts/master/hosts.txt', 'yHosts', 'yHosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(150, 30, 'CoinBlocker', 'https://zerodot1.gitlab.io/CoinBlockerListsWeb/index.html', 'https://zerodot1.gitlab.io/CoinBlockerLists/list.txt', 'CoinBlocker_All', 'coinblocker_list.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(151, 30, 'CoinBlocker', 'https://zerodot1.gitlab.io/CoinBlockerListsWeb/index.html', 'https://zerodot1.gitlab.io/CoinBlockerLists/list_optional.txt', 'CoinBlocker_Opt', 'coinblocker_list_optional.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(152, 30, 'Monero Miner', 'https://laskowski-tech.com/2017/12/15/crypto-miners-on-webservers-part-2/', 'https://raw.githubusercontent.com/Hestat/minerchk/master/hostslist.txt', 'MoneroMiner', 'moneroMiner_hostslist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(153, 30, 'NoCoin', 'https://github.com/hoshsadiq/adblock-nocoin-list', 'https://raw.githubusercontent.com/hoshsadiq/adblock-nocoin-list/master/hosts.txt', 'NoCoin', 'NoCoin_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(154, 31, 'OISD', 'https://oisd.nl/', 'https://dbl.oisd.nl/', 'OISD', 'oisd.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(155, 31, 'Phishing Army', 'https://phishing.army/', 'https://phishing.army/download/phishing_army_blocklist.txt', 'PhishingArmy', 'phishing_army_blocklist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(156, 31, 'Phishing Army', 'https://phishing.army/', 'https://phishing.army/download/phishing_army_blocklist_extended.txt', 'PhishingArmy_agr', 'phishing_army_blocklist_extended.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(157, 32, 'PolishFiltersTeam KADhosts', 'https://github.com/PolishFiltersTeam/KADhosts', 'https://raw.githubusercontent.com/PolishFiltersTeam/KADhosts/master/KADhosts.txt', 'KADhosts', 'KADhosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(158, 32, 'Fademind\'s Spammers', 'https://github.com/FadeMind/hosts.extras/', 'https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.Spam/hosts', 'FM_Spam', 'spam_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(159, 32, 'WaLLy3K\'s Blacklist', 'https://firebog.net/', 'https://v.firebog.net/hosts/static/w3kbl.txt', 'WaLLy3Ks', 'w3kbl.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(160, 32, 'Matomo Referrer Spam', 'https://github.com/matomo-org/referrer-spam-blacklist', 'https://raw.githubusercontent.com/matomo-org/referrer-spam-blacklist/master/spammers.txt', 'Matomo_Spam', 'spammers.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(161, 32, 'Someone Who Cares', 'https://someonewhocares.org/', 'https://someonewhocares.org/hosts/zero/hosts', 'SWC', 'swc_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(162, 32, 'neoFelhz\'s neoHosts', 'https://github.com/neofelhz/neohosts', 'https://cdn.jsdelivr.net/gh/neoFelhz/neohosts@gh-pages/basic/hosts', 'neoHosts', 'neohosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(163, 32, 'RooneyMcNibNug\'s SNAFU list', 'https://github.com/RooneyMcNibNug/pihole-stuff/', 'https://raw.githubusercontent.com/RooneyMcNibNug/pihole-stuff/master/SNAFU.txt', 'SNAFU_List', 'SNAFU.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(164, 32, 'paulgb\'s BarbBlock', 'https://github.com/paulgb/BarbBlock', 'https://paulgb.github.io/BarbBlock/blacklists/hosts-file.txt', 'BarbBlock', 'barbblock-hosts-file.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(165, 33, 'Adguard DNS', 'https://firebog.net/', 'https://v.firebog.net/hosts/AdguardDNS.txt', 'Adguard_DNS', 'AdguardDNS.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(166, 33, 'LanikSJ\'s Admiral Anti-Adblock', 'https://firebog.net/', 'https://v.firebog.net/hosts/Admiral.txt', 'LanikSJ', 'Admiral.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(167, 33, 'Anudeep ND\'s Blacklist', 'https://github.com/anudeepND/blacklist', 'https://raw.githubusercontent.com/anudeepND/blacklist/master/adservers.txt', 'Anudeep_BL', 'adservers.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(168, 33, 'Easylist', 'https://firebog.net/', 'https://v.firebog.net/hosts/Easylist.txt', 'Easylist_FB', 'Easylist.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(169, 33, 'Peter Lowe\'s Adservers', 'https://pgl.yoyo.org/adservers/', 'https://pgl.yoyo.org/adservers/serverlist.php?hostformat=hosts&showintro=0&mimetype=plaintext', 'PL_Adservers', 'PLAdservers.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(170, 33, 'Fademind\'s Unchecky Ads', 'https://github.com/FadeMind/hosts.extras', 'https://raw.githubusercontent.com/FadeMind/hosts.extras/master/UncheckyAds/hosts', 'Fademinds', 'fademinds_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(171, 33, 'hostsVN', 'https://github.com/bigdargon/hostsVN', 'https://raw.githubusercontent.com/bigdargon/hostsVN/master/hosts', 'hostsVN', 'vn_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(172, 33, 'Jdlingyu\'s Ad-wars', 'https://github.com/jdlingyu/ad-wars', 'https://raw.githubusercontent.com/jdlingyu/ad-wars/master/hosts', 'Ad_Wars', 'AdWars_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(173, 34, 'Easyprivacy', 'https://firebog.net/', 'https://v.firebog.net/hosts/Easyprivacy.txt', 'Easyprivacy', 'Easyprivacy.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(174, 34, 'Fabrice Prigent\'s Ads', 'https://firebog.net/', 'https://v.firebog.net/hosts/Prigent-Ads.txt', 'Prigent_Ads', 'Prigent-Ads.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(175, 34, 'Fademind\'s 2o7 Network Trackers', 'https://github.com/Fademind/hosts.extras', 'https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.2o7Net/hosts', 'Fademind_2o7', 'fademind_hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(176, 34, 'Crazy Max\'s Microsoft Telemetry', 'https://github.com/crazy-max/WindowsSpyBlocker', 'https://raw.githubusercontent.com/crazy-max/WindowsSpyBlocker/master/data/hosts/spy.txt', 'Max_MS', 'spy.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(177, 34, 'Geoffrey Frogeye\'s First-Party Trackers', 'https://hostfiles.frogeye.fr/', 'https://hostfiles.frogeye.fr/firstparty-trackers-hosts.txt', 'Frogeye_First', 'firstparty-trackers-hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(178, 34, 'Geoffrey Frogeye\'s Multi-Party Trackers', 'https://hostfiles.frogeye.fr/', 'https://hostfiles.frogeye.fr/multiparty-trackers-hosts.txt', 'Frogeye_Multi', 'multiparty-trackers-hosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(179, 34, 'Lightswitch05\'s Ads & Tracking', 'https://www.github.developerdan.com/hosts/', 'https://www.github.developerdan.com/hosts/lists/ads-and-tracking-extended.txt', 'Lightswitch05', 'ads-and-tracking-extended.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(180, 34, 'Perflyst\'s Android Trackers', 'https://github.com/Perflyst/PiHoleBlocklist', 'https://raw.githubusercontent.com/Perflyst/PiHoleBlocklist/master/android-tracking.txt', 'Perflyst_Android', 'android-tracking.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(181, 34, 'Perflyst\'s SmartTV Domains', 'https://github.com/Perflyst/PiHoleBlocklist', 'https://raw.githubusercontent.com/Perflyst/PiHoleBlocklist/master/SmartTV.txt', 'Perflyst_TV', 'SmartTV.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(182, 34, 'Perflyst\'s Amazon FireTV Domains', 'https://github.com/Perflyst/PiHoleBlocklist', 'https://raw.githubusercontent.com/Perflyst/PiHoleBlocklist/master/AmazonFireTV.txt', 'Perflyst_FireTV', 'AmazonFireTV.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(183, 35, 'DandelionSprout\'s Anti Malware Filter', 'https://github.com/DandelionSprout/adfilt', 'https://raw.githubusercontent.com/DandelionSprout/adfilt/master/Alternate%20versions%20Anti-Malware%20List/AntiMalwareHosts.txt', 'DandelionSprouts', 'AntiMalwareHosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(184, 35, 'DigitalSide Threat-Intel', 'https://osint.digitalside.it/', 'https://osint.digitalside.it/Threat-Intel/lists/latestdomains.txt', 'DigitalSide', 'latestdomains.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(185, 35, 'Fabrice Prigent\'s Cryptojacking', 'https://firebog.net/', 'https://v.firebog.net/hosts/Prigent-Crypto.txt', 'Prigent_Crypto', 'Prigent-Crypto.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(186, 35, 'Mandiant APT1 Report', 'https://bitbucket.org/ethanr/dns-blacklists', 'https://bitbucket.org/ethanr/dns-blacklists/raw/8575c9f96e5b4a1308f2f12394abd86d0927a4a0/bad_lists/Mandiant_APT1_Report_Appendix_D.txt', 'APT1_Report', 'Mandiant_APT1_Report_Appendix_D.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(187, 35, 'Phishing Army\'s Extended Blocklist', 'https://www.phishing.army/', 'https://phishing.army/download/phishing_army_blocklist_extended.txt', 'Phishing_Army', 'phishing_army_blocklist_extended.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(188, 35, 'Fademind\'s Risky Hosts', 'https://github.com/FadeMind/hosts.extras', 'https://raw.githubusercontent.com/FadeMind/hosts.extras/master/add.Risk/hosts', 'Risky_Hosts', 'riskyhosts.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(189, 35, 'URLhaus Malicious URL blocklist', 'https://urlhaus.abuse.ch/api/', 'https://urlhaus.abuse.ch/downloads/hostfile/', 'URLhaus_Mal', 'urlhaus_mal.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(190, 35, 'Fabrice Prigent\'s Malware', 'https://firebog.net/', 'https://v.firebog.net/hosts/Prigent-Malware.txt', 'Prigent_Malware', 'Prigent-Malware.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(191, 35, 'Turkey High Risk Phishing Blacklist', 'https://github.com/HorusTeknoloji/TR-PhishingList', 'https://raw.githubusercontent.com/HorusTeknoloji/TR-PhishingList/master/url-lists.txt', 'Turkey_High_Risk', 'url-lists.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(192, 36, 'ZeroDot1 CoinBlockerLists', 'https://gitlab.com/ZeroDot1/CoinBlockerLists', 'https://zerodot1.gitlab.io/CoinBlockerLists/hosts_browser', 'ZeroDot1', 'ZeroDot1.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 0, NULL, NULL),
(193, 36, 'Chad Mayfield (All)', 'https://github.com/chadmayfield/my-pihole-blocklists', 'https://raw.githubusercontent.com/chadmayfield/my-pihole-blocklists/master/lists/pi_blocklist_porn_all.list', 'Chad_Mayfield', 'pi_blocklist_porn_all.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(194, 36, 'Chad Mayfield (Top 1M)', 'https://github.com/chadmayfield/my-pihole-blocklists', 'https://raw.githubusercontent.com/chadmayfield/my-pihole-blocklists/master/lists/pi_blocklist_porn_top1m.list', 'Chad_Mayfield_1M', 'pi_blocklist_porn_top1m.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL),
(195, 36, 'Anudeep ND\'s Facebook Blacklist', 'https://github.com/anudeepND/blacklist', 'https://raw.githubusercontent.com/anudeepND/blacklist/master/facebook.txt', 'Anudeep_Facebook', 'facebook.txt', NULL, NULL, NULL, NULL, NULL, NULL, '0', 0, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pfb_groups`
--

CREATE TABLE `pfb_groups` (
  `id` int(11) NOT NULL,
  `feed_group` varchar(100) NOT NULL,
  `feed_type` enum('0','1') NOT NULL COMMENT '0 - IP feed, 1 - DNSBL'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pfb_groups`
--

INSERT INTO `pfb_groups` (`id`, `feed_group`, `feed_type`) VALUES
(1, 'PRI1', '0'),
(2, 'PRI2', '0'),
(3, 'PRI3', '0'),
(4, 'PRI4', '0'),
(5, 'PRI5', '0'),
(6, 'DoH_IP', '0'),
(7, 'SCANNERS', '0'),
(8, 'SFS', '0'),
(9, 'TOR', '0'),
(10, 'MAIL', '0'),
(11, 'DNS_4', '0'),
(12, 'Internic_4', '0'),
(13, 'Proxy_IP', '0'),
(14, 'Torrent_IP', '0'),
(15, 'VPN_4', '0'),
(16, 'BlockListDE', '0'),
(17, 'AWS_4', '0'),
(18, 'EasyList', '1'),
(19, 'ADs', '1'),
(20, 'ADs_Basic', '1'),
(21, 'Email', '1'),
(22, 'Malicious', '1'),
(23, 'Phishing', '1'),
(24, 'BBcan177', '1'),
(25, 'STUN', '1'),
(26, 'DoH', '1'),
(27, 'Torrent', '1'),
(28, 'BBC', '1'),
(29, 'Malicious2', '1'),
(30, 'Cryptojackers', '1'),
(31, 'Compilation', '1'),
(32, 'Firebog_Suspicious', '1'),
(33, 'Firebog_Advertising', '1'),
(34, 'Firebog_Trackers', '1'),
(35, 'Firebog_Malicious', '1'),
(36, 'Firebog_Other', '1');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `pfb_feeds`
--
ALTER TABLE `pfb_feeds`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pfb_groups`
--
ALTER TABLE `pfb_groups`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `pfb_feeds`
--
ALTER TABLE `pfb_feeds`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=196;

--
-- AUTO_INCREMENT for table `pfb_groups`
--
ALTER TABLE `pfb_groups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
