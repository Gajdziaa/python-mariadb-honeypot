CREATE DATABASE IF NOT EXISTS `my data`
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `my data`;
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `employees` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `imię` VARCHAR(30) DEFAULT NULL,
  `nazwisko` VARCHAR(30) DEFAULT NULL,
  `dział` VARCHAR(50) DEFAULT NULL,
  `data_dołączenia` DATE NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `employees` (`id`, `imię`, `nazwisko`, `dział`, `data_dołączenia`) VALUES
(1, 'Rafał', 'Sobczak', 'IT', '2020-05-15'),
(2, 'Katarzyna', 'Rogolska', 'HR', '2020-11-24'),
(3, 'Krzysztof', 'Jurek', 'Marketing', '2022-01-08'),
(4, 'Julia', 'Karczmarczyk', 'Finanse i księgowość', '2024-08-20');
