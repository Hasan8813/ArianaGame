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
  `pLevel` int(11) DEFAULT 1,
  `pXP` int(11) DEFAULT 0,
  `pGold` int(11) DEFAULT 0,
  `pWanted` int(11) DEFAULT 0,
  `pJobId` int(11) DEFAULT 0,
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
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table ariana.users: ~3 rows (approximately)
INSERT INTO `users` (`pid`, `pName`, `pKey`, `pEmail`, `pMoney`, `pLevel`, `pXP`, `pGold`, `pWanted`, `pJobId`, `pTimePlay`, `pTimePlaymin`, `pAdmin`, `AutoLogin`, `pIP`, `pGPCI`, `pDrivLic`, `pFlyLic`, `pSailingLic`, `pWeaponLic`, `pLastLogin`, `pSex`, `pLang`, `pPer`, `created_at`, `pRefCode`, `pSaveSeq`) VALUES
	(1, 'Mohamad', '$2b$09$acbVBzaRQ23ky54/sGQUS.XUHU6kekIs6iyijJiSHiy0Q5WYtEQzW', 'mohamadhasanabolgazi@gmail.com', 47175490, 30, 7, 0, 0, 0, 7, 491, 0, 0, '2.147.40.24', 'ED40ED0E8089CC44C08EE9580F4C8C44EE8EE990', 53, 53, 53, 0, '2026-11-28 15:01:08', 1, 1, '0000-00-00 00:00:00', '2026-11-23 14:49:01', '6E2C2088', 0),
	(2, 'Peyman', '$2b$09$8R7Ehcb3rqqR7BZ1KdrQ7u1DKL1Bg1CXBzWxgwm5MaKHvZUtCaAVq', 'amir96197762@gmail.com', 9529, 10, 4, 99999, 0, 0, 4, 2806, 0, 1, '5.218.126.84', '89C58A50D9DC4E9FC8898DF5985884C94EE9CDE0', 56, 57, 58, 0, '2026-11-28 05:45:48', 1, 1, '0000-00-00 00:00:00', '2026-11-24 17:10:40', '54687B28', 0),
	(3, 'Vexer', '$2b$09$yB/ptaHAn94oNQaZ.YNZqeatMGdSbpGS6XF/MzItjOvY/TvThgkYC', 'mohamadhasanabolgazi@gmail.com', 17960, 10, 0, 0, 0, 0, 0, 6000, 0, 0, '2.147.99.39', '3952314F524834355456464955525858554F3353', 0, 0, 0, 0, '2026-11-26 10:02:20', 1, 1, '0000-00-00 00:00:00', '2026-11-24 17:20:59', '0B5EE9F8', 0);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
