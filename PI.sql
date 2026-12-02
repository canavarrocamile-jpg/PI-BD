-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 2026
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `ponto_de_escuta`
--
CREATE DATABASE IF NOT EXISTS `ponto_de_escuta` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `ponto_de_escuta`;

-- --------------------------------------------------------

--
-- Estrutura para tabela `aluno`
--

CREATE TABLE `aluno` (
  `id_aluno` INT(11) NOT NULL AUTO_INCREMENT,
  `nome_aluno` VARCHAR(100) NOT NULL,
  `email_aluno` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_aluno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `psicologa`
--

CREATE TABLE `psicologa` (
  `id_psicologa` INT(11) NOT NULL AUTO_INCREMENT,
  `nome_psicologa` VARCHAR(100) NOT NULL,
  `crp` VARCHAR(20) NOT NULL,
  `email_psicologa` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`id_psicologa`),
  UNIQUE KEY `crp` (`crp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura para tabela `agendamento`
--

CREATE TABLE `agendamento` (
  `id_agendamento` INT(11) NOT NULL AUTO_INCREMENT,
  `data_agendada` DATE NOT NULL,
  `hora_agendada` TIME NOT NULL,
  `status` VARCHAR(20) DEFAULT 'Pendente',
  `fk_ALUNO_id_aluno` INT(11) NOT NULL,
  `fk_PSICOLOGA_id_psicologa` INT(11) NOT NULL,
  PRIMARY KEY (`id_agendamento`),
  KEY `fk_ALUNO_id_aluno` (`fk_ALUNO_id_aluno`),
  KEY `fk_PSICOLOGA_id_psicologa` (`fk_PSICOLOGA_id_psicologa`),
  CONSTRAINT `fk_agendamento_aluno` FOREIGN KEY (`fk_ALUNO_id_aluno`) REFERENCES `aluno` (`id_aluno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_agendamento_psicologa` FOREIGN KEY (`fk_PSICOLOGA_id_psicologa`) REFERENCES `psicologa` (`id_psicologa`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;