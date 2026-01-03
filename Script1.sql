-- MySQL Workbench Forward Engineering
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema VideoRental_3NF
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `VideoRental_3NF` DEFAULT CHARACTER SET utf8;
USE `VideoRental_3NF`;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Genre`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Genre` (
  `idGenre` INT NOT NULL AUTO_INCREMENT,
  `GenreName` VARCHAR(45) NOT NULL,
  `Description` TEXT NULL,
  PRIMARY KEY (`idGenre`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Director`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Director` (
  `idDirector` INT NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(45) NOT NULL,
  `LastName` VARCHAR(45) NOT NULL,
  `BirthDate` DATE NULL,
  `Nationality` VARCHAR(45) NULL,
  PRIMARY KEY (`idDirector`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Movie`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Movie` (
  `idMovie` INT NOT NULL AUTO_INCREMENT,
  `Title` VARCHAR(100) NOT NULL,
  `ReleaseYear` INT NOT NULL,
  `Duration` INT NULL COMMENT 'Длительность в минутах',
  `Rating` DECIMAL(3,1) NULL,
  `RentalPrice` DECIMAL(10,2) NOT NULL DEFAULT 50.00,
  `CopiesAvailable` INT NOT NULL DEFAULT 1,
  `idDirector` INT NULL,
  PRIMARY KEY (`idMovie`),
  INDEX `director_idx` (`idDirector` ASC) VISIBLE,
  CONSTRAINT `director`
    FOREIGN KEY (`idDirector`)
    REFERENCES `VideoRental_3NF`.`Director` (`idDirector`)
    ON DELETE SET NULL
    ON UPDATE CASCADE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Movie_Genre`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Movie_Genre` (
  `idMovie_Genre` INT NOT NULL AUTO_INCREMENT,
  `idMovie` INT NOT NULL,
  `idGenre` INT NOT NULL,
  PRIMARY KEY (`idMovie_Genre`),
  INDEX `movie_idx` (`idMovie` ASC) VISIBLE,
  INDEX `genre_idx` (`idGenre` ASC) VISIBLE,
  CONSTRAINT `movie_genre_movie`
    FOREIGN KEY (`idMovie`)
    REFERENCES `VideoRental_3NF`.`Movie` (`idMovie`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `movie_genre_genre`
    FOREIGN KEY (`idGenre`)
    REFERENCES `VideoRental_3NF`.`Genre` (`idGenre`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Actor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Actor` (
  `idActor` INT NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(45) NOT NULL,
  `LastName` VARCHAR(45) NOT NULL,
  `BirthDate` DATE NULL,
  PRIMARY KEY (`idActor`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Movie_Actor`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Movie_Actor` (
  `idMovie_Actor` INT NOT NULL AUTO_INCREMENT,
  `idMovie` INT NOT NULL,
  `idActor` INT NOT NULL,
  `RoleName` VARCHAR(100) NULL,
  PRIMARY KEY (`idMovie_Actor`),
  INDEX `movie_idx` (`idMovie` ASC) VISIBLE,
  INDEX `actor_idx` (`idActor` ASC) VISIBLE,
  CONSTRAINT `movie_actor_movie`
    FOREIGN KEY (`idMovie`)
    REFERENCES `VideoRental_3NF`.`Movie` (`idMovie`)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT `movie_actor_actor`
    FOREIGN KEY (`idActor`)
    REFERENCES `VideoRental_3NF`.`Actor` (`idActor`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Customer` (
  `idCustomer` INT NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(45) NOT NULL,
  `LastName` VARCHAR(45) NOT NULL,
  `Phone` VARCHAR(20) NOT NULL,
  `Email` VARCHAR(100) NULL,
  `RegistrationDate` DATE NOT NULL,
  `Status` ENUM('active', 'suspended', 'deleted') NOT NULL DEFAULT 'active',
  PRIMARY KEY (`idCustomer`),
  UNIQUE INDEX `Phone_UNIQUE` (`Phone` ASC) VISIBLE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Employee`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Employee` (
  `idEmployee` INT NOT NULL AUTO_INCREMENT,
  `FirstName` VARCHAR(45) NOT NULL,
  `LastName` VARCHAR(45) NOT NULL,
  `Position` VARCHAR(45) NOT NULL,
  `HireDate` DATE NOT NULL,
  `Phone` VARCHAR(20) NULL,
  PRIMARY KEY (`idEmployee`))
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Rental`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Rental` (
  `idRental` INT NOT NULL AUTO_INCREMENT,
  `idCustomer` INT NOT NULL,
  `idEmployee` INT NOT NULL,
  `idMovie` INT NOT NULL,
  `RentalDate` DATETIME NOT NULL,
  `DueDate` DATETIME NOT NULL,
  `ReturnDate` DATETIME NULL,
  `Status` ENUM('active', 'returned', 'overdue', 'lost') NOT NULL DEFAULT 'active',
  PRIMARY KEY (`idRental`),
  INDEX `customer_idx` (`idCustomer` ASC) VISIBLE,
  INDEX `employee_idx` (`idEmployee` ASC) VISIBLE,
  INDEX `movie_idx` (`idMovie` ASC) VISIBLE,
  CONSTRAINT `rental_customer`
    FOREIGN KEY (`idCustomer`)
    REFERENCES `VideoRental_3NF`.`Customer` (`idCustomer`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `rental_employee`
    FOREIGN KEY (`idEmployee`)
    REFERENCES `VideoRental_3NF`.`Employee` (`idEmployee`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `rental_movie`
    FOREIGN KEY (`idMovie`)
    REFERENCES `VideoRental_3NF`.`Movie` (`idMovie`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB;

-- -----------------------------------------------------
-- Table `VideoRental_3NF`.`Payment`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_3NF`.`Payment` (
  `idPayment` INT NOT NULL AUTO_INCREMENT,
  `idRental` INT NOT NULL,
  `Amount` DECIMAL(10,2) NOT NULL,
  `PaymentDate` DATETIME NOT NULL,
  `PaymentMethod` ENUM('cash', 'card', 'online') NOT NULL,
  `Status` ENUM('pending', 'completed', 'refunded') NOT NULL DEFAULT 'completed',
  PRIMARY KEY (`idPayment`),
  INDEX `rental_idx` (`idRental` ASC) VISIBLE,
  CONSTRAINT `payment_rental`
    FOREIGN KEY (`idRental`)
    REFERENCES `VideoRental_3NF`.`Rental` (`idRental`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;