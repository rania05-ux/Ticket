-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 28 déc. 2026 à 23:23
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `ticket_booking`
--

-- --------------------------------------------------------

--
-- Structure de la table `event`
--

CREATE TABLE `event` (
  `id` bigint(20) NOT NULL,
  `description` varchar(1000) DEFAULT NULL,
  `start_date_time` datetime(6) NOT NULL,
  `status` enum('CANCELLED','COMPLETED','DRAFT','PUBLISHED') NOT NULL,
  `title` varchar(255) NOT NULL,
  `room_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `event`
--

INSERT INTO `event` (`id`, `description`, `start_date_time`, `status`, `title`, `room_id`) VALUES
(1, NULL, '2027-01-15 19:00:00.000000', 'PUBLISHED', 'Concert', 1),
(2, 'Automated integration test', '2027-01-15 19:00:00.000000', 'PUBLISHED', 'Concurrency Test 1762501266', 2),
(3, 'Automated integration test', '2027-01-15 19:00:00.000000', 'PUBLISHED', 'Concurrency Test 1125703605', 3);

-- --------------------------------------------------------

--
-- Structure de la table `event_seat`
--

CREATE TABLE `event_seat` (
  `id` bigint(20) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `status` enum('AVAILABLE','HELD','SOLD') NOT NULL,
  `event_id` bigint(20) NOT NULL,
  `seat_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `event_seat`
--

INSERT INTO `event_seat` (`id`, `price`, `status`, `event_id`, `seat_id`) VALUES
(1, 20.00, 'AVAILABLE', 1, 1),
(2, 20.00, 'AVAILABLE', 1, 2),
(3, 20.00, 'AVAILABLE', 1, 3),
(4, 20.00, 'AVAILABLE', 1, 4),
(5, 20.00, 'AVAILABLE', 1, 5),
(6, 20.00, 'AVAILABLE', 1, 6),
(7, 20.00, 'AVAILABLE', 1, 7),
(8, 20.00, 'AVAILABLE', 1, 8),
(9, 20.00, 'AVAILABLE', 1, 9),
(10, 20.00, 'AVAILABLE', 1, 10),
(11, 20.00, 'AVAILABLE', 2, 11),
(12, 20.00, 'SOLD', 2, 12),
(13, 20.00, 'AVAILABLE', 2, 13),
(14, 20.00, 'AVAILABLE', 2, 14),
(15, 20.00, 'AVAILABLE', 2, 15),
(16, 20.00, 'AVAILABLE', 2, 16),
(17, 20.00, 'AVAILABLE', 2, 17),
(18, 20.00, 'AVAILABLE', 2, 18),
(19, 20.00, 'AVAILABLE', 2, 19),
(20, 20.00, 'AVAILABLE', 2, 20),
(21, 20.00, 'AVAILABLE', 3, 21),
(22, 20.00, 'SOLD', 3, 22),
(23, 20.00, 'AVAILABLE', 3, 23),
(24, 20.00, 'AVAILABLE', 3, 24),
(25, 20.00, 'AVAILABLE', 3, 25),
(26, 20.00, 'AVAILABLE', 3, 26),
(27, 20.00, 'AVAILABLE', 3, 27),
(28, 20.00, 'AVAILABLE', 3, 28),
(29, 20.00, 'AVAILABLE', 3, 29),
(30, 20.00, 'AVAILABLE', 3, 30);

-- --------------------------------------------------------

--
-- Structure de la table `reservation`
--

CREATE TABLE `reservation` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `status` enum('CANCELLED','CONFIRMED','EXPIRED','PENDING') NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `event_id` bigint(20) NOT NULL,
  `user_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `reservation`
--

INSERT INTO `reservation` (`id`, `created_at`, `expires_at`, `status`, `total_amount`, `event_id`, `user_id`) VALUES
(1, '2026-12-24 13:28:07.000000', '2026-12-24 13:38:07.000000', 'EXPIRED', 20.00, 1, 1),
(2, '2026-12-24 13:44:49.000000', '2026-12-24 13:45:49.000000', 'EXPIRED', 20.00, 2, 3),
(3, '2026-12-24 13:44:50.000000', '2026-12-24 13:45:50.000000', 'CONFIRMED', 20.00, 2, 3),
(4, '2026-12-24 13:45:15.000000', '2026-12-24 13:46:15.000000', 'CANCELLED', 20.00, 2, 4),
(5, '2026-12-24 13:45:18.000000', '2026-12-24 13:46:18.000000', 'CANCELLED', 20.00, 2, 3),
(6, '2026-12-24 13:45:20.000000', '2026-12-24 13:46:20.000000', 'EXPIRED', 20.00, 2, 3),
(7, '2026-12-24 13:45:20.000000', '2026-12-24 13:46:20.000000', 'EXPIRED', 20.00, 2, 3),
(8, '2026-12-24 13:51:28.000000', '2026-12-24 13:52:28.000000', 'CANCELLED', 20.00, 3, 8),
(9, '2026-12-24 13:51:28.000000', '2026-12-24 13:52:28.000000', 'CONFIRMED', 20.00, 3, 8),
(10, '2026-12-24 13:51:29.000000', '2026-12-24 13:52:29.000000', 'CANCELLED', 20.00, 3, 9),
(11, '2026-12-24 13:51:29.000000', '2026-12-24 13:52:29.000000', 'CANCELLED', 20.00, 3, 8),
(12, '2026-12-24 13:51:29.000000', '2026-12-24 13:52:29.000000', 'CANCELLED', 60.00, 3, 8),
(13, '2026-12-24 13:51:29.000000', '2026-12-24 13:52:29.000000', 'EXPIRED', 20.00, 3, 8);

-- --------------------------------------------------------

--
-- Structure de la table `reservation_item`
--

CREATE TABLE `reservation_item` (
  `id` bigint(20) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `event_seat_id` bigint(20) NOT NULL,
  `reservation_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `reservation_item`
--

INSERT INTO `reservation_item` (`id`, `price`, `event_seat_id`, `reservation_id`) VALUES
(1, 20.00, 1, 1),
(2, 20.00, 11, 2),
(3, 20.00, 12, 3),
(4, 20.00, 13, 4),
(5, 20.00, 14, 5),
(6, 20.00, 18, 6),
(7, 20.00, 19, 7),
(8, 20.00, 21, 8),
(9, 20.00, 22, 9),
(10, 20.00, 23, 10),
(11, 20.00, 24, 11),
(12, 20.00, 25, 12),
(13, 20.00, 26, 12),
(14, 20.00, 27, 12),
(15, 20.00, 29, 13);

-- --------------------------------------------------------

--
-- Structure de la table `room`
--

CREATE TABLE `room` (
  `id` bigint(20) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `room`
--

INSERT INTO `room` (`id`, `name`) VALUES
(1, 'Salle 1935205495'),
(3, 'Test Room 1125703605'),
(2, 'Test Room 1762501266');

-- --------------------------------------------------------

--
-- Structure de la table `seat`
--

CREATE TABLE `seat` (
  `id` bigint(20) NOT NULL,
  `row_label` varchar(5) NOT NULL,
  `seat_number` int(11) NOT NULL,
  `room_id` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `seat`
--

INSERT INTO `seat` (`id`, `row_label`, `seat_number`, `room_id`) VALUES
(1, 'A', 1, 1),
(2, 'A', 2, 1),
(3, 'A', 3, 1),
(4, 'A', 4, 1),
(5, 'A', 5, 1),
(6, 'B', 1, 1),
(7, 'B', 2, 1),
(8, 'B', 3, 1),
(9, 'B', 4, 1),
(10, 'B', 5, 1),
(11, 'A', 1, 2),
(12, 'A', 2, 2),
(13, 'A', 3, 2),
(14, 'A', 4, 2),
(15, 'A', 5, 2),
(16, 'B', 1, 2),
(17, 'B', 2, 2),
(18, 'B', 3, 2),
(19, 'B', 4, 2),
(20, 'B', 5, 2),
(21, 'A', 1, 3),
(22, 'A', 2, 3),
(23, 'A', 3, 3),
(24, 'A', 4, 3),
(25, 'A', 5, 3),
(26, 'B', 1, 3),
(27, 'B', 2, 3),
(28, 'B', 3, 3),
(29, 'B', 4, 3),
(30, 'B', 5, 3);

-- --------------------------------------------------------

--
-- Structure de la table `ticket`
--

CREATE TABLE `ticket` (
  `id` bigint(20) NOT NULL,
  `code` varchar(40) NOT NULL,
  `issued_at` datetime(6) NOT NULL,
  `status` enum('CANCELLED','USED','VALID') NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `reservation_item_id` bigint(20) NOT NULL,
  `qr_code_data` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `ticket`
--

INSERT INTO `ticket` (`id`, `code`, `issued_at`, `status`, `used_at`, `reservation_item_id`, `qr_code_data`) VALUES
(1, 'TCK-88A8F4E71ACE', '2026-12-24 13:45:11.000000', 'USED', '2026-12-24 13:45:14.000000', 3, 'TICKET:TCK-88A8F4E71ACE;EVENT:2;SEAT:A2'),
(2, 'TCK-D2CB1EF13FB2', '2026-12-24 13:45:15.000000', 'CANCELLED', NULL, 4, 'TICKET:TCK-D2CB1EF13FB2;EVENT:2;SEAT:A3'),
(3, 'TCK-81529E14C6D0', '2026-12-24 13:51:28.000000', 'USED', '2026-12-24 13:51:29.000000', 9, 'TICKET:TCK-81529E14C6D0;EVENT:3;SEAT:A2'),
(4, 'TCK-5B4804E518FF', '2026-12-24 13:51:29.000000', 'CANCELLED', NULL, 10, 'TICKET:TCK-5B4804E518FF;EVENT:3;SEAT:A3');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `role` enum('ADMIN','USER') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `created_at`, `email`, `name`, `role`) VALUES
(1, '2026-12-24 13:28:06.000000', 'a1935205495@test.com', 'Alice', 'USER'),
(2, '2026-12-24 13:28:06.000000', 'b1935205495@test.com', 'Bob', 'USER'),
(3, '2026-12-24 13:44:09.000000', 'Alice1762501266@test.com', 'Alice', 'USER'),
(4, '2026-12-24 13:44:17.000000', 'Bob1762501266@test.com', 'Bob', 'USER'),
(5, '2026-12-24 13:44:23.000000', 'Charlie1762501266@test.com', 'Charlie', 'USER'),
(6, '2026-12-24 13:44:37.000000', 'David1762501266@test.com', 'David', 'USER'),
(7, '2026-12-24 13:44:41.000000', 'Eve1762501266@test.com', 'Eve', 'USER'),
(8, '2026-12-24 13:51:25.000000', 'Alice1125703605@test.com', 'Alice', 'USER'),
(9, '2026-12-24 13:51:25.000000', 'Bob1125703605@test.com', 'Bob', 'USER'),
(10, '2026-12-24 13:51:25.000000', 'Charlie1125703605@test.com', 'Charlie', 'USER'),
(11, '2026-12-24 13:51:25.000000', 'David1125703605@test.com', 'David', 'USER'),
(12, '2026-12-24 13:51:25.000000', 'Eve1125703605@test.com', 'Eve', 'USER');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKo2xb2v3munbkxledunsapvbqy` (`room_id`);

--
-- Index pour la table `event_seat`
--
ALTER TABLE `event_seat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKere78ykau101gjetywwe630cy` (`event_id`,`seat_id`),
  ADD KEY `FKn73ajeogver09hq5a1u5xv4y8` (`seat_id`);

--
-- Index pour la table `reservation`
--
ALTER TABLE `reservation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK7frrxg8uwj7ekfxebjrumyjfo` (`event_id`),
  ADD KEY `FKrea93581tgkq61mdl13hehami` (`user_id`);

--
-- Index pour la table `reservation_item`
--
ALTER TABLE `reservation_item`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKkxqhi3ykhchxct9p1dc1r0qbp` (`event_seat_id`),
  ADD KEY `FK5q15u0qksddpr6yw4p988o96j` (`reservation_id`);

--
-- Index pour la table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK4l8mm4fqoos6fcbx76rvqxer` (`name`);

--
-- Index pour la table `seat`
--
ALTER TABLE `seat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK7di0sdku9xmu3g6qe1329emwa` (`room_id`,`row_label`,`seat_number`);

--
-- Index pour la table `ticket`
--
ALTER TABLE `ticket`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKbxs74dmpyjw6rsd4xec3pfr0c` (`code`),
  ADD UNIQUE KEY `UKabdokxe9364gl0ocerbi5j04p` (`reservation_item_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `event`
--
ALTER TABLE `event`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `event_seat`
--
ALTER TABLE `event_seat`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT pour la table `reservation`
--
ALTER TABLE `reservation`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT pour la table `reservation_item`
--
ALTER TABLE `reservation_item`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT pour la table `room`
--
ALTER TABLE `room`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `seat`
--
ALTER TABLE `seat`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT pour la table `ticket`
--
ALTER TABLE `ticket`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `event`
--
ALTER TABLE `event`
  ADD CONSTRAINT `FKo2xb2v3munbkxledunsapvbqy` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`);

--
-- Contraintes pour la table `event_seat`
--
ALTER TABLE `event_seat`
  ADD CONSTRAINT `FK5amo8iv3utlgkwwvajkds0obk` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`),
  ADD CONSTRAINT `FKn73ajeogver09hq5a1u5xv4y8` FOREIGN KEY (`seat_id`) REFERENCES `seat` (`id`);

--
-- Contraintes pour la table `reservation`
--
ALTER TABLE `reservation`
  ADD CONSTRAINT `FK7frrxg8uwj7ekfxebjrumyjfo` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`),
  ADD CONSTRAINT `FKrea93581tgkq61mdl13hehami` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Contraintes pour la table `reservation_item`
--
ALTER TABLE `reservation_item`
  ADD CONSTRAINT `FK5q15u0qksddpr6yw4p988o96j` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`id`),
  ADD CONSTRAINT `FKkxqhi3ykhchxct9p1dc1r0qbp` FOREIGN KEY (`event_seat_id`) REFERENCES `event_seat` (`id`);

--
-- Contraintes pour la table `seat`
--
ALTER TABLE `seat`
  ADD CONSTRAINT `FKd7f42843rt05tt66t6vcb7s9u` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`);

--
-- Contraintes pour la table `ticket`
--
ALTER TABLE `ticket`
  ADD CONSTRAINT `FKgywyds5116c67h2ywegavmksk` FOREIGN KEY (`reservation_item_id`) REFERENCES `reservation_item` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
