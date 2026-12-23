-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 23, 2026 at 12:16 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `adoption_portal`
--

-- --------------------------------------------------------

--
-- Table structure for table `adoption_applications`
--

CREATE TABLE `adoption_applications` (
  `application_id` int(11) NOT NULL,
  `applicant_id` int(11) NOT NULL,
  `social_worker_id` int(11) DEFAULT NULL,
  `program_id` int(11) DEFAULT NULL,
  `foster_home_id` int(11) NOT NULL,
  `application_date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('submitted','under_review','assessment','approved','matched','completed','rejected','withdrawn') NOT NULL DEFAULT 'submitted',
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `adoption_matches`
--

CREATE TABLE `adoption_matches` (
  `match_id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `child_id` int(11) NOT NULL,
  `match_date` date NOT NULL,
  `status` enum('proposed','accepted','declined','completed') NOT NULL DEFAULT 'proposed',
  `notes` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `adoption_programs`
--

CREATE TABLE `adoption_programs` (
  `program_id` int(11) NOT NULL,
  `ad_name` varchar(150) NOT NULL,
  `ad_description` text NOT NULL,
  `ad_eligibility_requirements` text DEFAULT NULL,
  `ad_is_active` tinyint(1) NOT NULL DEFAULT 1,
  `ad_created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `adoption_programs`
--

INSERT INTO `adoption_programs` (`program_id`, `ad_name`, `ad_description`, `ad_eligibility_requirements`, `ad_is_active`, `ad_created_at`) VALUES
(31, 'Infant Adoption Program', 'A program designed to connect eligible adoptive parents with infants who need a safe, loving and permanent family environment.', 'Applicants must be at least 18 years old, financially stable, emotionally prepared, and willing to undergo a social worker assessment and home study.', 1, '2026-12-23 10:28:55'),
(32, 'Child Adoption Program', 'Supports the adoption of children who are in need of permanent family care, stability, protection and emotional support.', 'Applicants must complete the adoption application process, background checks, interviews and home assessments.', 1, '2026-12-23 10:28:55'),
(33, 'Special Needs Adoption Program', 'Provides opportunities for children with special needs to find supportive families who can meet their individual care requirements.', 'Applicants must demonstrate the ability and willingness to provide appropriate medical, emotional and developmental support.', 1, '2026-12-23 10:28:55'),
(34, 'Sibling Group Adoption Program', 'Encourages the adoption of siblings together to preserve family relationships and maintain important emotional bonds.', 'Applicants must demonstrate sufficient living space, financial stability and the ability to care for multiple children.', 1, '2026-12-23 10:28:55'),
(35, 'Older Child Adoption Program', 'Helps older children and teenagers find permanent, supportive homes where they can develop meaningful family relationships.', 'Applicants must demonstrate patience, emotional readiness and the ability to support the developmental needs of older children.', 1, '2026-12-23 10:28:55'),
(36, 'Emergency Placement Support Program', 'Provides temporary care and support for children who require immediate protection while long-term care arrangements are assessed.', 'Applicants must meet foster care approval requirements and complete relevant background checks and social worker assessments.', 0, '2026-12-23 10:28:55');

-- --------------------------------------------------------

--
-- Table structure for table `applicants`
--

CREATE TABLE `applicants` (
  `applicant_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `s_marital_status` varchar(50) DEFAULT NULL,
  `s_occupation` varchar(150) DEFAULT NULL,
  `s_address` text DEFAULT NULL,
  `s_adoption_preferences` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `applicants`
--

INSERT INTO `applicants` (`applicant_id`, `user_id`, `s_marital_status`, `s_occupation`, `s_address`, `s_adoption_preferences`) VALUES
(13, 23, NULL, NULL, NULL, NULL),
(14, 24, NULL, NULL, NULL, NULL),
(15, 25, NULL, NULL, NULL, NULL),
(16, 26, NULL, NULL, NULL, NULL),
(17, 27, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `application_documents`
--

CREATE TABLE `application_documents` (
  `document_id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `document_type` varchar(100) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp(),
  `verification_status` enum('pending','verified','rejected') NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `children`
--

CREATE TABLE `children` (
  `child_id` int(11) NOT NULL,
  `c_reference_code` varchar(50) NOT NULL,
  `c_Fullname` varchar(300) NOT NULL,
  `c_date_of_birth` date DEFAULT NULL,
  `c_gender` varchar(30) DEFAULT NULL,
  `status` enum('in_care','eligible_for_adoption','matched','adopted','reunified') NOT NULL DEFAULT 'in_care',
  `special_needs` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `children`
--

INSERT INTO `children` (`child_id`, `c_reference_code`, `c_Fullname`, `c_date_of_birth`, `c_gender`, `status`, `special_needs`, `created_at`) VALUES
(3, 'CHD-2026-001', 'Lerato Mokoena', '2018-05-14', 'Female', 'in_care', 'No special needs reported', '2026-12-23 10:37:56'),
(4, 'CHD-2026-002', 'Kagiso Nkosi', '2016-09-22', 'Male', 'eligible_for_adoption', 'Requires additional educational support', '2026-12-23 10:37:56'),
(5, 'CHD-2026-003', 'Amogelang Dlamini', '2020-02-11', 'Female', 'in_care', 'Requires regular medical monitoring', '2026-12-23 10:37:56'),
(6, 'CHD-2026-004', 'Thabo Molefe', '2015-11-30', 'Male', 'matched', NULL, '2026-12-23 10:37:56'),
(7, 'CHD-2026-005', 'Naledi Khumalo', '2019-07-08', 'Female', 'reunified', NULL, '2026-12-23 10:37:56');

-- --------------------------------------------------------

--
-- Table structure for table `enquiries`
--

CREATE TABLE `enquiries` (
  `enquiry_id` int(11) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `status` enum('new','in_progress','resolved') NOT NULL DEFAULT 'new',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fosterhomes`
--

CREATE TABLE `fosterhomes` (
  `foster_home_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `fh_name` varchar(150) NOT NULL,
  `fh_address` text NOT NULL,
  `fh_contact_number` varchar(20) DEFAULT NULL,
  `fh_email` varchar(255) DEFAULT NULL,
  `fh_capacity` int(11) NOT NULL DEFAULT 1,
  `fh_available_spaces` int(11) NOT NULL DEFAULT 1,
  `fh_status` enum('pending','approved','rejected','inactive') NOT NULL DEFAULT 'pending',
  `fh_created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `fosterhomes`
--

INSERT INTO `fosterhomes` (`foster_home_id`, `user_id`, `fh_name`, `fh_address`, `fh_contact_number`, `fh_email`, `fh_capacity`, `fh_available_spaces`, `fh_status`, `fh_created_at`) VALUES
(11, 23, 'Hope Haven Foster Care Centre', '12 Nelson Mandela Drive, Polokwane, Limpopo', '0152914567', 'info@hopehaven.co.za', 20, 8, 'approved', '2026-10-10 09:30:00'),
(12, 24, 'Sunrise Children\'s Home', '45 Commissioner Street, Johannesburg, Gauteng', '0114567890', 'admin@sunrisehome.co.za', 30, 12, 'approved', '2026-10-15 10:15:00'),
(13, 25, 'Little Angels Foster Home', '18 Thabo Mbeki Street, Pretoria, Gauteng', '0123456789', 'info@littleangels.co.za', 15, 5, 'approved', '2026-10-20 11:00:00'),
(14, 26, 'Safe Haven Children\'s Centre', '76 Church Street, Nelspruit, Mpumalanga', '0137524680', 'contact@safehaven.co.za', 25, 0, 'approved', '2026-11-02 08:45:00'),
(15, 27, 'Bright Futures Foster Home', '33 Market Street, Mookgophong, Limpopo', '0147432567', 'info@brightfutures.co.za', 18, 7, 'pending', '2026-11-10 14:20:00'),
(16, 23, 'New Beginnings Children\'s Home', '21 Main Road, Rustenburg, North West', '0145678901', 'admin@newbeginnings.co.za', 22, 10, 'approved', '2026-11-15 09:00:00'),
(17, 24, 'Rainbow House Foster Centre', '9 Oxford Road, East London, Eastern Cape', '0437890123', 'info@rainbowhouse.co.za', 12, 4, 'rejected', '2026-11-20 12:30:00'),
(18, 25, 'Caring Hearts Children\'s Home', '54 Voortrekker Road, Kimberley, Northern Cape', '0534567890', 'contact@caringhearts.co.za', 16, 6, 'approved', '2026-12-01 10:00:00'),
(19, 26, 'Peaceful Place Foster Home', '87 Marine Drive, Durban, KwaZulu-Natal', '0315678901', 'admin@peacefulplace.co.za', 20, 0, 'inactive', '2026-12-05 13:15:00'),
(20, 27, 'Growing Together Foster Centre', '14 Church Street, Bloemfontein, Free State', '0512345678', 'info@growingtogether.co.za', 28, 15, 'approved', '2026-12-10 08:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(11) NOT NULL,
  `image_data` longblob NOT NULL,
  `image_type` varchar(100) NOT NULL,
  `alt_text` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gallery`
--

INSERT INTO `gallery` (`id`, `image_data`, `image_type`, `alt_text`) VALUES
(6, 0x2f75706c6f6164732f31653432623962622d316537372d343039392d383331382d6262653861646337656531302e6a7067, 'image/jpeg', 'Mother hug'),
(7, 0x2f75706c6f6164732f39363638633536612d303530312d346338372d383734642d6665653431303835393065362e6a7067, 'image/jpeg', 'home'),
(8, 0x2f75706c6f6164732f61636436376532342d636663332d346261372d613131352d3664663765666666323334642e6a7067, 'image/jpeg', 'playing'),
(9, 0x2f75706c6f6164732f33643830323330372d303839652d343932322d616133302d6334653437623734663166392e6a7067, 'image/jpeg', 'see'),
(10, 0x2f75706c6f6164732f62383166376134362d643133332d346330332d393832302d6262353762643031636639322e6a7067, 'image/jpeg', 'living'),
(14, 0x2f75706c6f6164732f65323337316432642d303137322d346537652d623039312d3134363331633061316236382e6a7067, 'image/jpeg', 'colour'),
(15, 0x2f75706c6f6164732f64383263333837632d333036392d346233612d383936322d3737346632343033376333612e6a7067, 'image/jpeg', 'black'),
(16, 0x2f75706c6f6164732f39366337343833342d316434642d343330322d383235622d3233313839656566646537612e6a7067, 'image/jpeg', 'hands');

-- --------------------------------------------------------

--
-- Table structure for table `homes`
--

CREATE TABLE `homes` (
  `home_id` int(11) NOT NULL,
  `foster_home_id` int(11) NOT NULL,
  `home_name` varchar(150) NOT NULL,
  `home_address` varchar(255) NOT NULL,
  `home_description` text DEFAULT NULL,
  `home_capacity` int(11) NOT NULL DEFAULT 1,
  `home_status` enum('available','occupied','maintenance','inactive') NOT NULL DEFAULT 'available',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ourstories`
--

CREATE TABLE `ourstories` (
  `Story_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `author_id` int(11) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `is_published` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_id` int(11) NOT NULL,
  `s_service_name` varchar(150) NOT NULL,
  `s_description` text NOT NULL,
  `s_contact_email` varchar(255) DEFAULT NULL,
  `s_contact_phone` varchar(20) DEFAULT NULL,
  `s_created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`service_id`, `s_service_name`, `s_description`, `s_contact_email`, `s_contact_phone`, `s_created_at`) VALUES
(1, 'Adoption Services', 'Provides guidance and support to individuals and families interested in adopting children. Our team assists with applications, assessments and the adoption process.', 'adoption@fosterhomes.co.za', '0111234567', '2026-12-23 10:30:39'),
(2, 'Foster Care Services', 'Connects children in need of temporary care with approved foster parents who can provide safe, supportive and nurturing home environments.', 'fostercare@fosterhomes.co.za', '0111234568', '2026-12-23 10:30:39'),
(3, 'Social Work Services', 'Provides professional social work support, child welfare assessments, family counselling and assistance with child protection matters.', 'socialwork@fosterhomes.co.za', '0111234569', '2026-12-23 10:30:39'),
(4, 'Child Protection Services', 'Supports the protection and well-being of vulnerable children through assessments, referrals, intervention and collaboration with relevant authorities.', 'childprotection@fosterhomes.co.za', '0111234570', '2026-12-23 10:30:39'),
(5, 'Family Support and Counselling', 'Offers counselling, guidance and emotional support to foster families, adoptive parents and children throughout their care journey.', 'familysupport@fosterhomes.co.za', '0111234571', '2026-12-23 10:30:39'),
(6, 'Post-Adoption Support', 'Provides ongoing guidance and support to adoptive families to help children and parents adjust and build healthy family relationships.', 'support@fosterhomes.co.za', '0111234572', '2026-12-23 10:30:39'),
(7, 'Foster Parent Training', 'Provides educational resources and preparation sessions to help prospective foster parents understand their responsibilities and the needs of children in care.', 'training@fosterhomes.co.za', '0111234573', '2026-12-23 10:30:39'),
(8, 'Family Reunification Services', 'Supports safe family reunification by helping children and their families work towards rebuilding relationships where reunification is appropriate.', 'reunification@fosterhomes.co.za', '0111234574', '2026-12-23 10:30:39');

-- --------------------------------------------------------

--
-- Table structure for table `social_workers`
--

CREATE TABLE `social_workers` (
  `social_worker_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `s_registration_number` varchar(100) NOT NULL,
  `s_organisation_name` varchar(200) DEFAULT NULL,
  `s_office_location` varchar(255) DEFAULT NULL,
  `s_specialisation` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `social_workers`
--

INSERT INTO `social_workers` (`social_worker_id`, `user_id`, `s_registration_number`, `s_organisation_name`, `s_office_location`, `s_specialisation`) VALUES
(9, 24, 'SACSSP-2020-00145', 'Department of Social Development', 'Johannesburg, Gauteng', 'Child Protection and Foster Care'),
(10, 25, 'SACSSP-2021-00236', 'Child Welfare South Africa', 'Pretoria, Gauteng', 'Adoption and Family Support'),
(11, 26, 'SACSSP-2019-00378', 'National Child Protection Organisation', 'Polokwane, Limpopo', 'Child Counselling and Family Reunification');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `u_full_name` varchar(150) NOT NULL,
  `u_BirthID` varchar(255) NOT NULL,
  `u_email` varchar(255) NOT NULL,
  `u_password_hash` varchar(255) NOT NULL,
  `u_phone` varchar(20) DEFAULT NULL,
  `u_role` enum('admin','social_worker','adoptive_parent','birth_parent') NOT NULL DEFAULT 'adoptive_parent',
  `u_is_active` tinyint(1) NOT NULL DEFAULT 1,
  `u_created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `u_full_name`, `u_BirthID`, `u_email`, `u_password_hash`, `u_phone`, `u_role`, `u_is_active`, `u_created_at`) VALUES
(23, 'Thabiso', 'Thindisa', 'homes@gmail.com', '$2a$12$tUvNYD//ENfhha/bBpuUfuJ/6KRP9Q6tw3.lOkyK.qC43ZXQEJp/a', '0865134972', 'admin', 1, '2026-12-23 10:17:27'),
(24, 'John Mokoena', '9203255800087', 'john.mokoena@gmail.com', '$2a$12$HJ5XQdgip4YbkuvB7P17CucErynL8bX5kJFLQC2ysKOebtP9CYol6', '0784567890', 'social_worker', 1, '2026-12-23 10:22:01'),
(25, 'Mary Nkosi', '9807125800088', 'mary.nkosi@gmail.com', '$2a$12$9ihvfIOufe03jtnUdf7bRO9ltw4.2/lDNmZ//KH4LlG1vndJTI5gu', '0795678901', 'social_worker', 1, '2026-12-23 10:23:27'),
(26, 'Peter Molefe', '8904205800089', 'peter.molefe@gmail.com', '$2a$12$9RW3lRC.MloPBlofIyPIMOcWKha8d.nwoFZbBxCFw.6oO4mTy5CVC', '0712345678', 'social_worker', 1, '2026-12-23 10:24:26'),
(27, 'Thabiso Admin', '0006044430040', 'thabisohome@gmail.com', '$2a$12$ux51Q1hPz0whYsBm93fwRefigq7ZMs4Yo815a6T2dDD2CLHsj3/6K', NULL, 'adoptive_parent', 1, '2026-12-23 11:11:29');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `adoption_applications`
--
ALTER TABLE `adoption_applications`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `idx_applications_foster_home` (`foster_home_id`),
  ADD KEY `FK_Applications_Applicants` (`applicant_id`),
  ADD KEY `FK_Applications_SocialWorkers` (`social_worker_id`),
  ADD KEY `FK_Applications_Programs` (`program_id`);

--
-- Indexes for table `adoption_matches`
--
ALTER TABLE `adoption_matches`
  ADD PRIMARY KEY (`match_id`),
  ADD UNIQUE KEY `UQ_Matches_Application_Child` (`application_id`,`child_id`),
  ADD KEY `FK_Matches_Children` (`child_id`);

--
-- Indexes for table `adoption_programs`
--
ALTER TABLE `adoption_programs`
  ADD PRIMARY KEY (`program_id`);

--
-- Indexes for table `applicants`
--
ALTER TABLE `applicants`
  ADD PRIMARY KEY (`applicant_id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `application_documents`
--
ALTER TABLE `application_documents`
  ADD PRIMARY KEY (`document_id`),
  ADD KEY `FK_Documents_Applications` (`application_id`);

--
-- Indexes for table `children`
--
ALTER TABLE `children`
  ADD PRIMARY KEY (`child_id`),
  ADD UNIQUE KEY `c_reference_code` (`c_reference_code`);

--
-- Indexes for table `enquiries`
--
ALTER TABLE `enquiries`
  ADD PRIMARY KEY (`enquiry_id`);

--
-- Indexes for table `fosterhomes`
--
ALTER TABLE `fosterhomes`
  ADD PRIMARY KEY (`foster_home_id`),
  ADD KEY `FK_FosterHomes_Users` (`user_id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `homes`
--
ALTER TABLE `homes`
  ADD PRIMARY KEY (`home_id`),
  ADD KEY `idx_homes_foster_home` (`foster_home_id`);

--
-- Indexes for table `ourstories`
--
ALTER TABLE `ourstories`
  ADD PRIMARY KEY (`Story_id`),
  ADD KEY `FK_News_Users` (`author_id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`);

--
-- Indexes for table `social_workers`
--
ALTER TABLE `social_workers`
  ADD PRIMARY KEY (`social_worker_id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD UNIQUE KEY `s_registration_number` (`s_registration_number`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `u_BirthID` (`u_BirthID`),
  ADD UNIQUE KEY `u_email` (`u_email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `adoption_applications`
--
ALTER TABLE `adoption_applications`
  MODIFY `application_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `adoption_matches`
--
ALTER TABLE `adoption_matches`
  MODIFY `match_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `adoption_programs`
--
ALTER TABLE `adoption_programs`
  MODIFY `program_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `applicants`
--
ALTER TABLE `applicants`
  MODIFY `applicant_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `application_documents`
--
ALTER TABLE `application_documents`
  MODIFY `document_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `children`
--
ALTER TABLE `children`
  MODIFY `child_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `enquiries`
--
ALTER TABLE `enquiries`
  MODIFY `enquiry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `fosterhomes`
--
ALTER TABLE `fosterhomes`
  MODIFY `foster_home_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `homes`
--
ALTER TABLE `homes`
  MODIFY `home_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ourstories`
--
ALTER TABLE `ourstories`
  MODIFY `Story_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `social_workers`
--
ALTER TABLE `social_workers`
  MODIFY `social_worker_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `adoption_applications`
--
ALTER TABLE `adoption_applications`
  ADD CONSTRAINT `FK_Applications_Applicants` FOREIGN KEY (`applicant_id`) REFERENCES `applicants` (`applicant_id`),
  ADD CONSTRAINT `FK_Applications_FosterHomes` FOREIGN KEY (`foster_home_id`) REFERENCES `fosterhomes` (`foster_home_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `FK_Applications_Programs` FOREIGN KEY (`program_id`) REFERENCES `adoption_programs` (`program_id`),
  ADD CONSTRAINT `FK_Applications_SocialWorkers` FOREIGN KEY (`social_worker_id`) REFERENCES `social_workers` (`social_worker_id`);

--
-- Constraints for table `adoption_matches`
--
ALTER TABLE `adoption_matches`
  ADD CONSTRAINT `FK_Matches_Applications` FOREIGN KEY (`application_id`) REFERENCES `adoption_applications` (`application_id`),
  ADD CONSTRAINT `FK_Matches_Children` FOREIGN KEY (`child_id`) REFERENCES `children` (`child_id`);

--
-- Constraints for table `applicants`
--
ALTER TABLE `applicants`
  ADD CONSTRAINT `FK_Applicants_Users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `application_documents`
--
ALTER TABLE `application_documents`
  ADD CONSTRAINT `FK_Documents_Applications` FOREIGN KEY (`application_id`) REFERENCES `adoption_applications` (`application_id`);

--
-- Constraints for table `fosterhomes`
--
ALTER TABLE `fosterhomes`
  ADD CONSTRAINT `FK_FosterHomes_Users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `homes`
--
ALTER TABLE `homes`
  ADD CONSTRAINT `FK_Homes_FosterHomes` FOREIGN KEY (`foster_home_id`) REFERENCES `fosterhomes` (`foster_home_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `social_workers`
--
ALTER TABLE `social_workers`
  ADD CONSTRAINT `FK_SocialWorkers_Users` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
