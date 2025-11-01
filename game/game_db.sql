-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 09, 2025 at 06:39 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `game_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
(25, 'Can add user register', 7, 'add_userregister'),
(26, 'Can change user register', 7, 'change_userregister'),
(27, 'Can delete user register', 7, 'delete_userregister'),
(28, 'Can view user register', 7, 'view_userregister'),
(29, 'Can add login', 8, 'add_login'),
(30, 'Can change login', 8, 'change_login'),
(31, 'Can delete login', 8, 'delete_login'),
(32, 'Can view login', 8, 'view_login'),
(33, 'Can add feedback', 9, 'add_feedback'),
(34, 'Can change feedback', 9, 'change_feedback'),
(35, 'Can delete feedback', 9, 'delete_feedback'),
(36, 'Can view feedback', 9, 'view_feedback'),
(37, 'Can add habit', 10, 'add_habit'),
(38, 'Can change habit', 10, 'change_habit'),
(39, 'Can delete habit', 10, 'delete_habit'),
(40, 'Can view habit', 10, 'view_habit'),
(41, 'Can add user habit', 11, 'add_userhabit'),
(42, 'Can change user habit', 11, 'change_userhabit'),
(43, 'Can delete user habit', 11, 'delete_userhabit'),
(44, 'Can view user habit', 11, 'view_userhabit');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$720000$ErRidvPdxWjr1eiCvgnrBF$BpQnbYPSP/iJzJ3EJnEf7FJ7bWNjuFc7S8KnDqowPCc=', '2025-10-04 10:07:54.324491', 1, 'admin', '', '', 'admin@gmail.com', 1, 1, '2025-10-02 10:37:05.741200');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(3, 'auth', 'group'),
(2, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(9, 'home', 'feedback'),
(10, 'home', 'habit'),
(8, 'home', 'login'),
(11, 'home', 'userhabit'),
(7, 'home', 'userregister'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-10-02 10:32:29.256506'),
(2, 'auth', '0001_initial', '2025-10-02 10:32:30.197830'),
(3, 'admin', '0001_initial', '2025-10-02 10:32:30.397058'),
(4, 'admin', '0002_logentry_remove_auto_add', '2025-10-02 10:32:30.397058'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2025-10-02 10:32:30.412683'),
(6, 'contenttypes', '0002_remove_content_type_name', '2025-10-02 10:32:31.511518'),
(7, 'auth', '0002_alter_permission_name_max_length', '2025-10-02 10:32:31.690932'),
(8, 'auth', '0003_alter_user_email_max_length', '2025-10-02 10:32:31.725780'),
(9, 'auth', '0004_alter_user_username_opts', '2025-10-02 10:32:31.725780'),
(10, 'auth', '0005_alter_user_last_login_null', '2025-10-02 10:32:31.787098'),
(11, 'auth', '0006_require_contenttypes_0002', '2025-10-02 10:32:31.806810'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2025-10-02 10:32:31.815820'),
(13, 'auth', '0008_alter_user_username_max_length', '2025-10-02 10:32:31.818862'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2025-10-02 10:32:31.834499'),
(15, 'auth', '0010_alter_group_name_max_length', '2025-10-02 10:32:31.866477'),
(16, 'auth', '0011_update_proxy_permissions', '2025-10-02 10:32:31.882101'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2025-10-02 10:32:31.897724'),
(18, 'sessions', '0001_initial', '2025-10-02 10:32:31.953596'),
(19, 'home', '0001_initial', '2025-10-02 10:32:39.694257'),
(20, 'home', '0002_feedback', '2025-10-03 05:19:37.353805'),
(21, 'home', '0003_habit', '2025-10-04 06:30:51.027567'),
(22, 'home', '0004_userhabit', '2025-10-04 07:10:48.393197');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('65frwf77qpt7fo0uv1whsjec2gu7dns3', 'eyJ1bmFtZSI6ImxhbDEiLCJzbG9naWQiOjEsInVzZXJfaWQiOjF9:1v4v5z:qw6eJXB7zG6-8WvH5PqvCQkQHTCbZwQmguCgqamw6S4', '2025-10-18 05:46:15.375888'),
('7r4591dhcluh1bf5oczdvjqlttv9r3i8', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxLCJ0b2RheSI6IjIwMjUtMTAtMDcifQ:1v60eH:4E0tlkoK6kLvGe3WAZCsbdaFm93Lb_5a8mgD9ItDLUo', '2025-10-21 05:54:09.277836'),
('pazodbx3a7771l3ejmc5eq5ovie9qnar', 'eyJ1bmFtZSI6ImxhbDEiLCJzbG9naWQiOjEsInVzZXJfaWQiOjF9:1v4Zer:IN5fjoe--cdpSsAsbWaPJpb_1I1qY8BKcDT7_cPcbX8', '2025-10-17 06:52:49.325251'),
('ztn31wjghdpg1jr5a7hx8hnxkj4vowl1', 'eyJhbmFtZSI6ImFkbWluIiwic2xvZ2lkIjoxfQ:1v4Y5P:fNU4aOiNSWZ7ZWWXrjUbxjt5m60ucBruCp_QQpWx32Y', '2025-10-17 05:12:07.290816');

-- --------------------------------------------------------

--
-- Table structure for table `home_habit`
--

CREATE TABLE `home_habit` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `points` int(11) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_habit`
--

INSERT INTO `home_habit` (`id`, `name`, `points`, `created_at`, `updated_at`) VALUES
(1, 'Daily Reading ', 10, '2025-10-04 06:51:46.832839', '2025-10-04 06:51:46.832839'),
(2, 'Exercise', 15, '2025-10-04 06:51:57.252128', '2025-10-04 06:51:57.252128'),
(3, 'Meditation', 10, '2025-10-04 06:52:34.315356', '2025-10-04 06:52:34.315356'),
(4, 'Drink Water', 5, '2025-10-04 06:52:37.835222', '2025-10-04 06:52:37.835222'),
(5, 'Healthy Eating', 10, '2025-10-04 06:52:59.401358', '2025-10-04 06:52:59.401358'),
(6, 'before Sleep 11 pm', 10, '2025-10-04 06:53:40.093819', '2025-10-04 06:53:40.093819'),
(7, 'Plan the Day', 5, '2025-10-04 06:53:52.394862', '2025-10-04 06:53:52.394862'),
(8, 'Learning/Skill Development', 15, '2025-10-04 06:54:08.292474', '2025-10-04 06:54:08.292474'),
(9, 'Gratitude Journal', 5, '2025-10-04 06:54:24.665782', '2025-10-04 06:54:24.665782'),
(10, 'No Screen Before Bed', 5, '2025-10-04 06:54:38.096885', '2025-10-04 06:54:38.096885');

-- --------------------------------------------------------

--
-- Table structure for table `home_userhabit`
--

CREATE TABLE `home_userhabit` (
  `id` bigint(20) NOT NULL,
  `completed` tinyint(1) NOT NULL,
  `date` date NOT NULL,
  `habit_id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `home_userhabit`
--

INSERT INTO `home_userhabit` (`id`, `completed`, `date`, `habit_id`, `user_id`) VALUES
(31, 1, '2025-10-04', 1, 1),
(32, 0, '2025-10-04', 2, 1),
(33, 1, '2025-10-04', 3, 1),
(34, 1, '2025-10-04', 4, 1),
(35, 0, '2025-10-04', 5, 1),
(36, 1, '2025-10-04', 6, 1),
(37, 0, '2025-10-04', 7, 1),
(38, 1, '2025-10-04', 8, 1),
(39, 0, '2025-10-04', 9, 1),
(40, 0, '2025-10-04', 10, 1),
(41, 1, '2025-10-04', 1, 3),
(42, 1, '2025-10-04', 2, 3),
(43, 0, '2025-10-04', 3, 3),
(44, 1, '2025-10-04', 4, 3),
(45, 0, '2025-10-04', 5, 3),
(46, 0, '2025-10-04', 6, 3),
(47, 0, '2025-10-04', 7, 3),
(48, 0, '2025-10-04', 8, 3),
(49, 0, '2025-10-04', 9, 3),
(50, 1, '2025-10-04', 10, 3),
(51, 0, '2025-10-04', 1, 2),
(52, 0, '2025-10-04', 2, 2),
(53, 0, '2025-10-04', 3, 2),
(54, 0, '2025-10-04', 4, 2),
(55, 0, '2025-10-04', 5, 2),
(56, 0, '2025-10-04', 6, 2),
(57, 0, '2025-10-04', 7, 2),
(58, 0, '2025-10-04', 8, 2),
(59, 0, '2025-10-04', 9, 2),
(60, 0, '2025-10-04', 10, 2);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `fd_id` int(11) NOT NULL,
  `date` datetime(6) NOT NULL,
  `feedback` longtext NOT NULL,
  `reply` longtext DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`fd_id`, `date`, `feedback`, `reply`, `user_id`) VALUES
(3, '2025-10-04 09:35:16.771652', 'HELLLO', 'YES', 1),
(4, '2025-10-06 09:37:57.947403', 'super game', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login`
--

CREATE TABLE `tbl_login` (
  `login_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` longtext NOT NULL,
  `status` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_login`
--

INSERT INTO `tbl_login` (`login_id`, `username`, `password`, `status`) VALUES
(1, 'lal1', 'lal', 'Approved'),
(2, 'haritha', 'haritha', 'Approved'),
(3, 'maya', 'maya', 'Approved');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user_register`
--

CREATE TABLE `tbl_user_register` (
  `user_id` int(11) NOT NULL,
  `Name` varchar(50) DEFAULT NULL,
  `phone_number` bigint(20) DEFAULT NULL,
  `Email` varchar(50) NOT NULL,
  `Address` longtext NOT NULL,
  `login_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_user_register`
--

INSERT INTO `tbl_user_register` (`user_id`, `Name`, `phone_number`, `Email`, `Address`, `login_id`) VALUES
(1, 'lal  m', 7652345672, 'lal@gmail.com', 'lal vilasam', 1),
(2, 'haritha', 7631234567, 'haritha@gmail.com', 'haritha vilasam', 2),
(3, 'maya', 9671123456, 'maya@ktu.ac.in', 'maya vilasam', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indexes for table `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indexes for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indexes for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indexes for table `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indexes for table `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indexes for table `home_habit`
--
ALTER TABLE `home_habit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `home_userhabit`
--
ALTER TABLE `home_userhabit`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `home_userhabit_user_id_habit_id_date_020713c2_uniq` (`user_id`,`habit_id`,`date`),
  ADD KEY `home_userhabit_habit_id_880bae2e_fk_home_habit_id` (`habit_id`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`fd_id`),
  ADD KEY `tbl_feedback_user_id_3cb0c17a_fk_tbl_user_register_user_id` (`user_id`);

--
-- Indexes for table `tbl_login`
--
ALTER TABLE `tbl_login`
  ADD PRIMARY KEY (`login_id`);

--
-- Indexes for table `tbl_user_register`
--
ALTER TABLE `tbl_user_register`
  ADD PRIMARY KEY (`user_id`),
  ADD KEY `tbl_user_register_login_id_62163e64_fk_tbl_login_login_id` (`login_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `home_habit`
--
ALTER TABLE `home_habit`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `home_userhabit`
--
ALTER TABLE `home_userhabit`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=141;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `fd_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_login`
--
ALTER TABLE `tbl_login`
  MODIFY `login_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_user_register`
--
ALTER TABLE `tbl_user_register`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Constraints for table `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Constraints for table `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Constraints for table `home_userhabit`
--
ALTER TABLE `home_userhabit`
  ADD CONSTRAINT `home_userhabit_habit_id_880bae2e_fk_home_habit_id` FOREIGN KEY (`habit_id`) REFERENCES `home_habit` (`id`),
  ADD CONSTRAINT `home_userhabit_user_id_7a84f5a6_fk_tbl_user_register_user_id` FOREIGN KEY (`user_id`) REFERENCES `tbl_user_register` (`user_id`);

--
-- Constraints for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD CONSTRAINT `tbl_feedback_user_id_3cb0c17a_fk_tbl_user_register_user_id` FOREIGN KEY (`user_id`) REFERENCES `tbl_user_register` (`user_id`);

--
-- Constraints for table `tbl_user_register`
--
ALTER TABLE `tbl_user_register`
  ADD CONSTRAINT `tbl_user_register_login_id_62163e64_fk_tbl_login_login_id` FOREIGN KEY (`login_id`) REFERENCES `tbl_login` (`login_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
