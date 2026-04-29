CREATE DATABASE note;

use note;

CREATE TABLE `etudiant` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`)
);

CREATE TABLE `option` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(255) NOT NULL,
    `responsable` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`)
);

CREATE TABLE `sous_option` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_option` INT UNSIGNED NOT NULL,
    `nom` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`),
    CONSTRAINT `sous_option_id_option_foreign`
        FOREIGN KEY (`id_option`)
        REFERENCES `option`(`id`)
);

CREATE TABLE `matiere` (
    `id` VARCHAR(255) NOT NULL,
    `nom` VARCHAR(255) NOT NULL,
    `id_sous_opt` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id`),
    CONSTRAINT `matiere_id_sous_opt_foreign`
        FOREIGN KEY (`id_sous_opt`)
        REFERENCES `sous_option`(`id`)
);

CREATE TABLE `semestre` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_option` INT UNSIGNED NOT NULL,
    `nom` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`),
    CONSTRAINT `semestre_id_option_foreign`
        FOREIGN KEY (`id_option`)
        REFERENCES `option`(`id`)
);

CREATE TABLE `note` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_etudiant` INT UNSIGNED NOT NULL,
    `note` DOUBLE NOT NULL,
    `id_matiere` VARCHAR(255) NOT NULL,
    `semestre` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id`),

    CONSTRAINT `note_id_etudiant_foreign`
        FOREIGN KEY (`id_etudiant`)
        REFERENCES `etudiant`(`id`),

    CONSTRAINT `note_id_matiere_foreign`
        FOREIGN KEY (`id_matiere`)
        REFERENCES `matiere`(`id`),

    CONSTRAINT `note_semestre_foreign`
        FOREIGN KEY (`semestre`)
        REFERENCES `semestre`(`id`)
);

CREATE TABLE `user` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nom` VARCHAR(255) NOT NULL,
    `mdp` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id`)
);