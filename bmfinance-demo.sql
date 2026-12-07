-- BM Finance - base de démonstration
-- Jeu de données fictif pour tester l'application en local.
-- Compte de démonstration : demo@bmfinance.local / demo1234 (à changer immédiatement en production).

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `bmfinance` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `bmfinance`;

--
-- Table `article`
--
CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `legende` varchar(255) DEFAULT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `posted` tinyint(1) NOT NULL DEFAULT 0,
  `lastArticle` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `article` (`id`, `title`, `legende`, `description`, `image`, `date`, `posted`, `lastArticle`) VALUES
(1, 'Comprendre le risque de portefeuille', 'Les bases de l''allocation', '<p>Exemple d''article de démonstration sur le risque et la diversification.</p>', 'img/article/default.png', '2024-01-15', 1, 0),
(2, 'Épargner sur le long terme', 'Pourquoi la régularité paie', '<p>Exemple d''article de démonstration sur l''épargne programmée.</p>', 'img/article/default.png', '2024-02-01', 1, 1),
(3, 'Lire un graphique de performance', 'Les indicateurs essentiels', '<p>Exemple d''article de démonstration sur la lecture des courbes.</p>', 'img/article/default.png', '2024-02-20', 1, 0);

--
-- Table `graph`
--
CREATE TABLE `graph` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `graph` (`id`, `title`, `description`, `image`) VALUES
(1, 'Prudent', 'Profil d''investissement prudent, orienté préservation du capital.', 'img/graphique/Prudent.png'),
(2, 'Équilibré', 'Profil d''investissement équilibré, compromis rendement/risque.', 'img/graphique/Equilibre.png'),
(3, 'Dynamique', 'Profil d''investissement dynamique, orienté performance.', 'img/graphique/Dynamique.png'),
(4, 'Performance', 'Suivi de la performance historique du portefeuille.', 'img/graphique/Performance.png');

--
-- Table `page`
--
CREATE TABLE `page` (
  `id` int(11) NOT NULL,
  `titlePage` varchar(255) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `page` (`id`, `titlePage`, `title`, `description`, `image`) VALUES
(1, 'presentation', 'Présentation', '<p>Page de présentation de démonstration.</p>', 'img/page/default.png');

--
-- Table `partenaire`
--
CREATE TABLE `partenaire` (
  `id` int(11) NOT NULL,
  `legende` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `link` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `partenaire` (`id`, `legende`, `image`, `link`) VALUES
(1, 'Partenaire de démonstration 1', 'img/partenaire/1.jpg', 'https://example.com'),
(2, 'Partenaire de démonstration 2', 'img/partenaire/2.png', 'https://example.com'),
(3, 'Partenaire de démonstration 3', 'img/partenaire/3.jpg', 'https://example.com');

--
-- Table `user`
--
CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `lastName` varchar(255) NOT NULL,
  `mail` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO `user` (`id`, `name`, `lastName`, `mail`, `password`, `token`, `active`) VALUES
(1, 'Demo', 'User', 'demo@bmfinance.local', '$2y$10$sq0zIVSvyEEaLwkLLVrOJOAAO/WRLLxZlVeLhO5MhTeKpUIEiONuS', NULL, 1);

ALTER TABLE `article` ADD PRIMARY KEY (`id`);
ALTER TABLE `graph` ADD PRIMARY KEY (`id`);
ALTER TABLE `page` ADD PRIMARY KEY (`id`);
ALTER TABLE `partenaire` ADD PRIMARY KEY (`id`);
ALTER TABLE `user` ADD PRIMARY KEY (`id`);

ALTER TABLE `article` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `graph` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `page` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `partenaire` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
ALTER TABLE `user` MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

COMMIT;
