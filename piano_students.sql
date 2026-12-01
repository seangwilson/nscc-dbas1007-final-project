DROP DATABASE IF EXISTS piano_students;
CREATE DATABASE piano_students;
USE piano_students;

CREATE TABLE series (
    series_id INT AUTO_INCREMENT NOT NULL,
    series_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (series_id),
    UNIQUE (series_name)
);

CREATE TABLE category (
    category_id INT AUTO_INCREMENT NOT NULL,
    category_name VARCHAR(100) NOT NULL,
    series_id INT NOT NULL,
    PRIMARY KEY (category_id),
    FOREIGN KEY (series_id) REFERENCES series (series_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE level (
    level_id INT AUTO_INCREMENT NOT NULL,
    level_name VARCHAR(50) NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (level_id),
    FOREIGN KEY (category_id) REFERENCES category (category_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE students (
    student_id INT AUTO_INCREMENT NOT NULL,
    student_first_name VARCHAR(50) NOT NULL,
    student_last_name VARCHAR(50) NOT NULL,
    student_age INT NOT NULL,
    phone_number VARCHAR(20) NULL,
    email VARCHAR(100) NULL,
    level_id INT NOT NULL,
    PRIMARY KEY (student_id),
    UNIQUE (email),
    CHECK (
        (email IS NOT NULL AND TRIM(email) <> '')
        OR (phone_number IS NOT NULL AND TRIM(phone_number) <> '')
    ),
    FOREIGN KEY (level_id) REFERENCES level (level_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE songs (
    song_id INT AUTO_INCREMENT NOT NULL,
    song_name VARCHAR(150) NOT NULL,
    composer_name VARCHAR(100) NOT NULL,
    arranger_name VARCHAR(100) NULL,
    book_name VARCHAR(150) NULL,
    level_id INT NOT NULL,
    PRIMARY KEY (song_id),
    FOREIGN KEY (level_id) REFERENCES level (level_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE skills (
    skill_id INT AUTO_INCREMENT NOT NULL,
    skill_name VARCHAR(100) NOT NULL,
    level_id INT NOT NULL,
    PRIMARY KEY (skill_id),
    FOREIGN KEY (level_id) REFERENCES level (level_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE song_skills (
    song_id INT NOT NULL,
    skill_id INT NOT NULL,
    PRIMARY KEY (song_id, skill_id),
    FOREIGN KEY (song_id) REFERENCES songs (song_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills (skill_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
USE piano_students;

-- Series
INSERT INTO series (series_id, series_name) VALUES
    (1, 'Royal Conservatory of Music'),
    (2, 'Piano Adventures'),
    (3, 'Alfred Music');

-- Category
INSERT INTO category (category_id, category_name, series_id) VALUES
    (1, 'Basic Program', 1),
    (2, 'Basic Program', 2),
    (3, 'Older Beginner', 2),
    (4, 'Adult Program', 2),
    (5, 'Basic Program', 3),
    (6, 'Adult Program', 3);

-- Level
INSERT INTO level (level_id, level_name, category_id) VALUES
    (1, 'Prep A', 1),
    (2, 'Prep B', 1),
    (3, 'Level 1', 1),
    (4, 'Level 2', 1),
    (5, 'Level 3', 1),
    (6, 'Level 4', 1),
    (7, 'Level 5', 1),
    (8, 'Level 6', 1),
    (9, 'Level 7', 1),
    (10, 'Level 8', 1),
    (11, 'Primer', 2),
    (12, 'Level 1', 2),
    (13, 'Level 2A', 2),
    (14, 'Level 2B', 2),
    (15, 'Level 3A', 2),
    (16, 'Level 3B', 2),
    (17, 'Level 4', 2),
    (18, 'Level 5', 2),
    (19, 'Level 1', 3),
    (20, 'Level 2', 3),
    (21, 'Level 1', 4),
    (22, 'Level 2', 4),
    (23, 'Level 1A', 5),
    (24, 'Level 1B', 5),
    (25, 'Level 2', 5),
    (26, 'Level 3', 5),
    (27, 'Level 4', 5),
    (28, 'Level 5', 5),
    (29, 'Level 6', 5),
    (30, 'Level 1', 6),
    (31, 'Level 2', 6),
    (32, 'Level 3', 6);