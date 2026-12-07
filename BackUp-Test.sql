-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               13.0.2-MariaDB - MariaDB Server
-- Server OS:                    Win64
-- HeidiSQL Version:             12.20.0.7320
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for ariana
CREATE DATABASE IF NOT EXISTS `ariana` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;
USE `ariana`;

-- Dumping structure for table ariana.users
CREATE TABLE IF NOT EXISTS `users` (
  `pid` int(11) NOT NULL AUTO_INCREMENT,
  `pName` varchar(25) NOT NULL,
  `pKey` varchar(61) NOT NULL,
  `pEmail` varchar(256) NOT NULL,
  `pMoney` int(11) DEFAULT 0,
  `pBank` int(11) DEFAULT 0,
  `pLevel` int(11) DEFAULT 1,
  `pXP` int(11) DEFAULT 0,
  `pGold` int(11) DEFAULT 0,
  `pWanted` int(11) DEFAULT 0,
  `pJobId` int(11) DEFAULT 0,
  `pMonthTimePlay` int(11) DEFAULT 0,
  `pTimePlay` int(11) DEFAULT 0,
  `pTimePlaymin` int(11) DEFAULT 0,
  `pAdmin` int(11) DEFAULT 0,
  `AutoLogin` int(11) DEFAULT 0,
  `pIP` varchar(50) NOT NULL,
  `pGPCI` varchar(50) NOT NULL,
  `pDrivLic` int(11) DEFAULT 0,
  `pFlyLic` int(11) DEFAULT 0,
  `pSailingLic` int(11) DEFAULT 0,
  `pWeaponLic` int(11) DEFAULT 0,
  `pLastLogin` timestamp NULL DEFAULT current_timestamp(),
  `pSex` int(11) DEFAULT 0,
  `pLang` int(11) DEFAULT 1,
  `pPer` datetime DEFAULT '0000-00-00 00:00:00',
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `pRefCode` varchar(10) DEFAULT NULL,
  `pSaveSeq` int(11) DEFAULT 0,
  PRIMARY KEY (`pid`),
  UNIQUE KEY `pName` (`pName`),
  UNIQUE KEY `pRefCode` (`pRefCode`),
  KEY `idx_pPer` (`pPer`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table ariana.users: ~5 rows (approximately)
INSERT INTO `users` (`pid`, `pName`, `pKey`, `pEmail`, `pMoney`, `pBank`, `pLevel`, `pXP`, `pGold`, `pWanted`, `pJobId`, `pMonthTimePlay`, `pTimePlay`, `pTimePlaymin`, `pAdmin`, `AutoLogin`, `pIP`, `pGPCI`, `pDrivLic`, `pFlyLic`, `pSailingLic`, `pWeaponLic`, `pLastLogin`, `pSex`, `pLang`, `pPer`, `created_at`, `pRefCode`, `pSaveSeq`) VALUES
	(1, 'Mohamad', '$2b$09$acbVBzaRQ23ky54/sGQUS.XUHU6kekIs6iyijJiSHiy0Q5WYtEQzW', 'mohamadhasanabolgazi@gmail.com', 46908233, 0, 10, 0, 0, 0, 0, 19, 18, 403, 0, 0, '2.147.253.228', 'ED40ED0E8089CC44C08EE9580F4C8C44EE8EE990', 7, 7, 0, 0, '2026-12-07 06:33:46', 1, 1, '0000-00-00 00:00:00', '2026-11-23 14:49:01', '36C26550', 4),
	(2, 'Peyman', '$2b$09$8R7Ehcb3rqqR7BZ1KdrQ7u1DKL1Bg1CXBzWxgwm5MaKHvZUtCaAVq', 'amir96197762@gmail.com', 9529, 0, 10, 5, 99999, 0, 0, 0, 5, 1907, 0, 1, '5.22.43.77', 'ED40ED0E8089CC44C08EE9580F4C8C44EE8EE990', 55, 56, 0, 0, '2026-12-02 11:53:01', 1, 1, '0000-00-00 00:00:00', '2026-11-24 17:10:40', 'A3E329E4', 0),
	(3, 'Vexer', '$2b$09$yB/ptaHAn94oNQaZ.YNZqeatMGdSbpGS6XF/MzItjOvY/TvThgkYC', 'mohamadhasanabolgazi@gmail.com', 13400, 0, 10, 7, 0, 0, 0, 7, 8, 2728, 0, 0, '2.147.237.123', 'ED40ED0E8089CC44C08EE9580F4C8C44EE8EE990', 57, 57, 0, 0, '2026-12-06 09:15:43', 1, 1, '0000-00-00 00:00:00', '2026-11-24 17:20:59', '640C0CAF', 0),
	(4, 'Amir', '$2b$09$eQZLzUnNRFyuZfqyAINX/un6TQUGVTCTDJYxni4Ye.fCkjf.dx4By', 'amirjomhor88@Gmail.com', 9999, 0, 10, 0, 0, 0, 0, 0, 7, 2799, 0, 0, '89.34.56.78', 'ED40ED0E8089CC44C08EE9580F4C8C44EE8EE990', 60, 0, 0, 0, '2026-12-04 11:19:45', 1, 1, '0000-00-00 00:00:00', '2026-11-30 15:34:35', 'AB5DFF49', 0),
	(5, 'Persian', '$2b$09$AjdMGHD8duWTtzNf2EkHbuoeLvqdrb61OfBS9iky9RNCpwqBH/Y9y', 'mohamadhasanabolgazi@gmail.com', 6930, 0, 10, 2, 0, 0, 0, 2, 2, 1330, 0, 0, '2.147.237.123', 'ED40ED0E8089CC44C08EE9580F4C8C44EE8EE990', 58, 58, 0, 0, '2026-12-06 10:29:11', 1, 1, '0000-00-00 00:00:00', '2026-12-03 12:45:57', '3E46042B', 0);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
