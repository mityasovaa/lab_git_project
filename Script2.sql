-- MySQL Workbench Forward Engineering
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema VideoRental_DV
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `VideoRental_DV` DEFAULT CHARACTER SET utf8;
USE `VideoRental_DV`;

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`HUB_MOVIE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`HUB_MOVIE` (
  `movie_hk` VARCHAR(64) NOT NULL COMMENT 'Хэш-ключ фильма',
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`movie_hk`))
ENGINE = InnoDB
COMMENT = 'Хаб фильмов';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`HUB_CUSTOMER`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`HUB_CUSTOMER` (
  `customer_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`customer_hk`))
ENGINE = InnoDB
COMMENT = 'Хаб клиентов';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`HUB_EMPLOYEE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`HUB_EMPLOYEE` (
  `employee_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`employee_hk`))
ENGINE = InnoDB
COMMENT = 'Хаб сотрудников';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`HUB_GENRE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`HUB_GENRE` (
  `genre_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`genre_hk`))
ENGINE = InnoDB
COMMENT = 'Хаб жанров';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`LINK_RENTAL`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`LINK_RENTAL` (
  `rental_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `record_source` VARCHAR(50) NOT NULL,
  `customer_hk` VARCHAR(64) NOT NULL,
  `employee_hk` VARCHAR(64) NOT NULL,
  `movie_hk` VARCHAR(64) NOT NULL,
  PRIMARY KEY (`rental_hk`),
  INDEX `customer_idx` (`customer_hk` ASC) VISIBLE,
  INDEX `employee_idx` (`employee_hk` ASC) VISIBLE,
  INDEX `movie_idx` (`movie_hk` ASC) VISIBLE,
  CONSTRAINT `link_rental_customer`
    FOREIGN KEY (`customer_hk`)
    REFERENCES `VideoRental_DV`.`HUB_CUSTOMER` (`customer_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `link_rental_employee`
    FOREIGN KEY (`employee_hk`)
    REFERENCES `VideoRental_DV`.`HUB_EMPLOYEE` (`employee_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `link_rental_movie`
    FOREIGN KEY (`movie_hk`)
    REFERENCES `VideoRental_DV`.`HUB_MOVIE` (`movie_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = 'Линк прокатов';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`SAT_MOVIE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`SAT_MOVIE` (
  `movie_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `title` VARCHAR(100) NULL,
  `release_year` INT NULL,
  `duration` INT NULL,
  `rating` DECIMAL(3,1) NULL,
  `rental_price` DECIMAL(10,2) NULL,
  `copies_available` INT NULL,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`movie_hk`, `load_dts`),
  CONSTRAINT `sat_movie_hub`
    FOREIGN KEY (`movie_hk`)
    REFERENCES `VideoRental_DV`.`HUB_MOVIE` (`movie_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = 'Сателлит фильмов';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`SAT_CUSTOMER`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`SAT_CUSTOMER` (
  `customer_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `first_name` VARCHAR(45) NULL,
  `last_name` VARCHAR(45) NULL,
  `phone` VARCHAR(20) NULL,
  `email` VARCHAR(100) NULL,
  `registration_date` DATE NULL,
  `status` VARCHAR(20) NULL,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`customer_hk`, `load_dts`),
  CONSTRAINT `sat_customer_hub`
    FOREIGN KEY (`customer_hk`)
    REFERENCES `VideoRental_DV`.`HUB_CUSTOMER` (`customer_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = 'Сателлит клиентов';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`SAT_EMPLOYEE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`SAT_EMPLOYEE` (
  `employee_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `first_name` VARCHAR(45) NULL,
  `last_name` VARCHAR(45) NULL,
  `position` VARCHAR(45) NULL,
  `hire_date` DATE NULL,
  `phone` VARCHAR(20) NULL,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`employee_hk`, `load_dts`),
  CONSTRAINT `sat_employee_hub`
    FOREIGN KEY (`employee_hk`)
    REFERENCES `VideoRental_DV`.`HUB_EMPLOYEE` (`employee_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = 'Сателлит сотрудников';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`SAT_GENRE`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`SAT_GENRE` (
  `genre_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `genre_name` VARCHAR(45) NULL,
  `description` TEXT NULL,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`genre_hk`, `load_dts`),
  CONSTRAINT `sat_genre_hub`
    FOREIGN KEY (`genre_hk`)
    REFERENCES `VideoRental_DV`.`HUB_GENRE` (`genre_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = 'Сателлит жанров';

-- -----------------------------------------------------
-- Table `VideoRental_DV`.`SAT_RENTAL`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `VideoRental_DV`.`SAT_RENTAL` (
  `rental_hk` VARCHAR(64) NOT NULL,
  `load_dts` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `rental_date` DATETIME NULL,
  `due_date` DATETIME NULL,
  `return_date` DATETIME NULL,
  `status` VARCHAR(20) NULL,
  `payment_amount` DECIMAL(10,2) NULL,
  `payment_method` VARCHAR(20) NULL,
  `record_source` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`rental_hk`, `load_dts`),
  CONSTRAINT `sat_rental_link`
    FOREIGN KEY (`rental_hk`)
    REFERENCES `VideoRental_DV`.`LINK_RENTAL` (`rental_hk`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB
COMMENT = 'Сателлит прокатов';

SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;