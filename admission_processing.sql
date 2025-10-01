-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 07, 2023 at 09:30 AM
-- Server version: 5.7.36
-- PHP Version: 7.4.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `admission_processing`
--

-- --------------------------------------------------------

--
-- Table structure for table `add_course`
--

DROP TABLE IF EXISTS `add_course`;
CREATE TABLE IF NOT EXISTS `add_course` (
  `course_id` int(11) NOT NULL AUTO_INCREMENT,
  `course` varchar(50) NOT NULL,
  `subjects` varchar(50) NOT NULL,
  `discription` varchar(50) NOT NULL,
  `photo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`course_id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `add_course`
--

INSERT INTO `add_course` (`course_id`, `course`, `subjects`, `discription`, `photo`) VALUES
(15, 'BCA', '5 subjects', 'It is best course for computer science', 'images/bca-admission-2021.jpeg'),
(13, 'MCA', '4 subjects', 'These is the best course after BCA', 'images/Blog-Creative-MCA.jpg'),
(12, 'BTECH', '7 subjects', 'These is the best course for Engineer\'s', 'images/BTech-in-Computer-Science2.jpg'),
(14, 'MTECH', '7 subject', 'These course is very high in demand for jobs.', 'images/download_3LL8SwW.jpg'),
(20, 'mtech', '7 subjects', 'This is best course for computer engineers..', 'images/download_3LL8SwW_1RNlTgu_fDR48xa.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=37 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add studentsmodel', 7, 'add_studentsmodel'),
(26, 'Can change studentsmodel', 7, 'change_studentsmodel'),
(27, 'Can delete studentsmodel', 7, 'delete_studentsmodel'),
(28, 'Can view studentsmodel', 7, 'view_studentsmodel'),
(29, 'Can add adminmodel', 8, 'add_adminmodel'),
(30, 'Can change adminmodel', 8, 'change_adminmodel'),
(31, 'Can delete adminmodel', 8, 'delete_adminmodel'),
(32, 'Can view adminmodel', 8, 'view_adminmodel'),
(33, 'Can add applicationmodel', 9, 'add_applicationmodel'),
(34, 'Can change applicationmodel', 9, 'change_applicationmodel'),
(35, 'Can delete applicationmodel', 9, 'delete_applicationmodel'),
(36, 'Can view applicationmodel', 9, 'view_applicationmodel');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'permission'),
(3, 'auth', 'group'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'studentapp', 'studentsmodel'),
(8, 'adminapp', 'adminmodel'),
(9, 'studentapp', 'applicationmodel');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=37 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2022-12-23 08:46:58.418538'),
(2, 'auth', '0001_initial', '2022-12-23 08:46:58.696830'),
(3, 'admin', '0001_initial', '2022-12-23 08:46:58.762888'),
(4, 'admin', '0002_logentry_remove_auto_add', '2022-12-23 08:46:58.770976'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2022-12-23 08:46:58.779061'),
(6, 'contenttypes', '0002_remove_content_type_name', '2022-12-23 08:46:58.819324'),
(7, 'auth', '0002_alter_permission_name_max_length', '2022-12-23 08:46:58.892493'),
(8, 'auth', '0003_alter_user_email_max_length', '2022-12-23 08:46:58.917611'),
(9, 'auth', '0004_alter_user_username_opts', '2022-12-23 08:46:58.925662'),
(10, 'auth', '0005_alter_user_last_login_null', '2022-12-23 08:46:58.942067'),
(11, 'auth', '0006_require_contenttypes_0002', '2022-12-23 08:46:58.942067'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2022-12-23 08:46:58.950441'),
(13, 'auth', '0008_alter_user_username_max_length', '2022-12-23 08:46:58.975194'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2022-12-23 08:46:59.000059'),
(15, 'auth', '0010_alter_group_name_max_length', '2022-12-23 08:46:59.024375'),
(16, 'auth', '0011_update_proxy_permissions', '2022-12-23 08:46:59.040597'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2022-12-23 08:46:59.065547'),
(18, 'sessions', '0001_initial', '2022-12-23 08:46:59.090268'),
(19, 'studentapp', '0001_initial', '2022-12-27 10:43:53.385515'),
(20, 'adminapp', '0001_initial', '2022-12-29 04:27:02.545192'),
(21, 'studentapp', '0002_applicationmodel', '2022-12-29 09:22:13.016878'),
(22, 'adminapp', '0002_adminmodel_xyz', '2022-12-29 10:08:23.193982'),
(23, 'studentapp', '0003_applicationmodel_dob', '2022-12-31 04:54:47.509055'),
(24, 'studentapp', '0004_remove_applicationmodel_dob_applicationmodel_date', '2022-12-31 05:03:36.710064'),
(25, 'studentapp', '0005_applicationmodel_verification_status', '2022-12-31 06:20:02.256626'),
(26, 'adminapp', '0003_rename_student_id_adminmodel_course_id', '2022-12-31 08:04:46.061400'),
(27, 'studentapp', '0006_rename_student_id_applicationmodel_application_id_and_more', '2022-12-31 08:04:46.141267'),
(28, 'studentapp', '0007_applicationmodel_email', '2023-01-02 04:23:42.739817'),
(29, 'studentapp', '0008_remove_applicationmodel_email', '2023-01-02 04:26:11.283369'),
(30, 'studentapp', '0009_applicationmodel_email', '2023-01-02 05:20:18.077590'),
(31, 'adminapp', '0004_remove_adminmodel_xyz', '2023-01-03 01:34:18.962377'),
(32, 'adminapp', '0005_adminmodel_photo', '2023-01-04 03:45:34.482152'),
(33, 'studentapp', '0010_applicationmodel_last_qualifications_and_more', '2023-01-04 05:53:45.614647'),
(34, 'studentapp', '0011_applicationmodel_block1_applicationmodel_block2_and_more', '2023-01-04 07:48:35.703161'),
(35, 'studentapp', '0012_remove_applicationmodel_date', '2023-01-04 08:08:43.313372'),
(36, 'studentapp', '0013_applicationmodel_application_status', '2023-01-05 05:00:38.541241');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('q8hocmdf7j86u2l24eakue5gtswqrdsu', 'eyJzdHVkZW50X2lkIjo0fQ:1pCBwi:rWR8zw_Z73og1wLa6ajwdYIC33Fs0cLwUchU3QA23uY', '2023-01-16 03:57:08.534180'),
('wl1abxmq244uyv4ve0soxqdlc3dl3i04', 'eyJzdHVkZW50X2lkIjo2fQ:1pCDgR:RSxd57tAPE3FKRnz_y_mUz2HMzrzn6oIjWI2KAGnsKg', '2023-01-16 05:48:27.706187'),
('tasenahkjaxm9nire7nkx9g52y8w3ndr', 'eyJzdHVkZW50X2lkIjo2fQ:1pCFdx:WFjU7PcfWe3sATPImCWY0_J5D8JgXCMJEDqlImR0luE', '2023-01-16 07:54:01.699528'),
('agtozzv5ra4psibdxou3enyajyew8cz9', 'eyJzdHVkZW50X2lkIjoxMH0:1pDKnv:UO1sE_AJkW5yj4FEEYNLqUzWVVtx5NevUAZQAsDA_FE', '2023-01-19 07:36:47.156616'),
('9nabyb2lupx3afoihx71zo5jzl8yru5d', 'eyJzdHVkZW50X2lkIjoxNX0:1pDguk:JN_PBjCIlD9R42nKosQZSFREyWApmaIBFLct_87nU6M', '2023-01-20 07:13:18.828634'),
('b494nce23sc1ve48378mcj6yxl46yhzh', 'eyJzdHVkZW50X2lkIjozMH0:1pE5BK:wVFFa34tENbuTl5WGSpzvVcN1YR9GKEm3Uajd0XZihM', '2023-01-21 09:08:02.202933');

-- --------------------------------------------------------

--
-- Table structure for table `student_application`
--

DROP TABLE IF EXISTS `student_application`;
CREATE TABLE IF NOT EXISTS `student_application` (
  `application_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  `father` varchar(50) DEFAULT NULL,
  `mobile` varchar(50) DEFAULT NULL,
  `country` varchar(50) DEFAULT NULL,
  `religion` varchar(50) DEFAULT NULL,
  `gender` varchar(50) DEFAULT NULL,
  `city` varchar(50) DEFAULT NULL,
  `course` varchar(50) DEFAULT NULL,
  `verification_status` varchar(50) DEFAULT NULL,
  `student_id` int(11) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `Last_qualifications` varchar(100) DEFAULT NULL,
  `aadhar` varchar(100) DEFAULT NULL,
  `certificates` varchar(100) DEFAULT NULL,
  `block1` varchar(100) DEFAULT NULL,
  `block2` varchar(100) DEFAULT NULL,
  `block3` varchar(100) DEFAULT NULL,
  `application_status` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`application_id`),
  KEY `student_application_student_id_93e05b71` (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=131 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `student_application`
--

INSERT INTO `student_application` (`application_id`, `name`, `father`, `mobile`, `country`, `religion`, `gender`, `city`, `course`, `verification_status`, `student_id`, `email`, `Last_qualifications`, `aadhar`, `certificates`, `block1`, `block2`, `block3`, `application_status`) VALUES
(127, 'md suhail khan', 'khan', '7842505334', 'India', 'muslim', 'Male', 'lb nager', 'MCA', 'invalid', 30, 'nusrathome121@gmail.', 'last_certificate_va3oSWW', 'aadhar_RkJYOsN', 'cerficate_FQaYzOM', '367cfce10ae7532f4ba7c0cbaf37fcb9c5cae984e11e495cceb384ef416a7533', 'd74e40a44b3610594bc794f9c610571154b0f8659c27ff05953bb78fd8948e62', '2e334ff09000d27d2639a6d8d171435940227b1ff7ff5d688874d84d5cf02700', 'pending'),
(128, 'admin', 'ad', '7842505334', 'India', 'muslim', 'Female', 'lb nager', 'MCA', 'valid', 31, 'sdfadsfasdf', 'last_certificate_NduAYLF', 'aadhar_3SDOZQa', 'cerficate_nqPaSRn', '643b737f8ace600f1dd976f53194f890dafebf907c7aa3f0b5a665d1486c6b09', '6e989c5a83fa723998d310037163135fa6434fe57214d499898876b377f98718', '362d485fd6a06d91fefc6828d94b9d87faf45dc21d277ecb7daef2f0d449c68e', 'accepted'),
(129, 'admin', 'ad', '7842505334', 'India', 'muslim', 'Female', 'lb nager', 'MCA', 'invalid', 31, 'tiger@gmail.comasdfsaf', 'last_certificate2_PXEy4uI', 'aadhar2_4np915f', 'cerficate2_WAYDCrU', '1ca9d7f9b7398e4776db01c76c04a00659cf5fd76a422e23f5bbf44fcccd27ef', '7ffc1a2aa8ebe9fd6e7f76a7741be84c1269be8d4862cf050db85648b49ec479', '2d819d745d3df49a564dc93f50597efc4a2023c73f0c3d53d99cfd501208cb64', 'pending'),
(130, 'admin', 'ad', '7842505334', 'India', 'muslim', 'Female', 'lb nager', 'BCA', 'pending', 32, 'nusath121@gmail.com', 'last_certificate3_swBHciY', 'aadhar3_ScGpJ3t', 'cerficate3_n8hXNYj', '41023c1bddd0ac6ba9eee682082ca758eee92aebe701d91773359f7709d51bf3', '92e22e2a8b5245f3bbc2188fc6efd62a96085c28b68040b29eea950fb6d5dc0b', '4ebb635e0f39d616a4f6e5eba4a2e8f6f776d5edfb085b95000347b4dc82cc46', 'pending'),
(126, 'md suhail ', 'khan', '7842505334', 'India', 'muslim', 'Male', 'lb nager', 'MCA', 'valid', 30, 'nusrathhome121@gmail.com', 'last_certificate_50L4Heg', 'aadhar_5Fh9OWz', 'cerficate_nLWlbvU', '0f4de2324062b88a74077f0c13ecdaba61d6cf27e187358ce01a2dc0cc122c6e', '7b82da52e0415cfb1099a15dbcef83b06fc6ddacc7007515c4b5741108be21a9', '49f0760f87ecec3c14c5d1845fff488af3e01732f181661615e5867c1ecee2c1', 'accepted');

-- --------------------------------------------------------

--
-- Table structure for table `student_registration`
--

DROP TABLE IF EXISTS `student_registration`;
CREATE TABLE IF NOT EXISTS `student_registration` (
  `student_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `father` varchar(50) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `date_of_birth` varchar(50) NOT NULL,
  `city` varchar(50) NOT NULL,
  `photo` varchar(100) DEFAULT NULL,
  `gender` varchar(50) NOT NULL,
  `password` varchar(8) DEFAULT NULL,
  PRIMARY KEY (`student_id`)
) ENGINE=MyISAM AUTO_INCREMENT=33 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `student_registration`
--

INSERT INTO `student_registration` (`student_id`, `name`, `father`, `email`, `phone`, `date_of_birth`, `city`, `photo`, `gender`, `password`) VALUES
(32, 'user', 'ad', 'nusath121@gmail.com', '7842505334', '2023-01-01', 'lb nager', 'images/avatar-01_XMV7wKb_eiFniF5_bIQpRzC_DzUkSpa.jpg', 'Female', '1234'),
(31, 'admin', 'ad', 'asdfaf', '7842505334', '2023-01-01', 'lb nager', 'images/author_vZBTQTZ_YxmZ9dO_d1mPqXd_5KPKZFr.jpg', 'Female', '123'),
(30, 'md suhail khan', 'khan', 'nusrathhome121@gmail.com', '7842505334', '2023-01-01', 'lb nager', 'images/author_vZBTQTZ_YxmZ9dO_hnWAjQP.jpg', 'Male', 'tiger');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
