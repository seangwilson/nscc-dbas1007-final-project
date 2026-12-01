USE piano_students;

-- Students
INSERT INTO students (student_id, student_first_name, student_last_name, student_age, phone_number, email, level_id) VALUES
    (1, 'Natalie', 'Pianolady', 20, '902-555-5555', 'pianoqueen@gmail.com', 10),
    (2, 'Sean', 'Allthumbs', 45, NULL, 'nophone@hotmail.com', 1),
    (3, 'Didi', 'Musicgenius', 30, '902-556-5555', NULL, 13);

-- Songs
INSERT INTO songs (song_id, song_name, composer_name, arranger_name, book_name, level_id) VALUES
 (1, "My Daydream", "Crystal Bowman","Nancy Faber", NULL,  13 ),
 (2, "Pirate of the North Sea", "Nancy Faber", NULL, NULL, 13 ),
 (3, "Rockets", "Morton Manus", NULL, NULL, 30 ),
 (4, "Lone Star Waltz", "Amanda Lethco", NULL, NULL, 30 );

-- Skills
INSERT INTO skills (skill_id, skill_name, level_id) VALUES
(1, "Eighth Notes", 13 ),
(2, "A Major Hand Position", 13 ),
(3, "Sharps and Flats", 30 ),
(4, "C Major Triads", 30 );

-- Song_Skills
INSERT INTO song_skills (song_id, skill_id) VALUES
    (1,1),
    (1,2),
    (2,1),
    (2,4);