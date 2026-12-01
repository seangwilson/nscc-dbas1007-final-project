-- Students by Level
SELECT
    level.level_id,
    series.series_name,
    category.category_name,
    level.level_name,
    students.student_first_name,
    students.student_last_name,
    students.student_age,
    students.phone_number,
    students.email
FROM ((series
INNER JOIN category ON series.series_id = category.series_id)
INNER JOIN [level] ON category.category_id = [level].category_id)
INNER JOIN students ON [level].level_id = students.level_id
ORDER BY [level].level_id, students.student_last_name, students.student_first_name;

-- Students by Series
SELECT
    series.series_name,
    category.category_name,
    [level].level_name,
    students.student_first_name,
    students.student_last_name,
    students.student_age
FROM ((series
INNER JOIN category ON series.series_id = category.series_id)
INNER JOIN [level] ON category.category_id = [level].category_id)
INNER JOIN students ON [level].level_id = students.level_id
ORDER BY series.series_name, category.category_name, [level].level_id, students.student_last_name;

-- Student count by Level
SELECT
    [level].level_id,
    series.series_name,
    category.category_name,
    [level].level_name,
    Count(students.student_id) AS StudentCount
FROM ((series
INNER JOIN category ON series.series_id = category.series_id)
INNER JOIN [level] ON category.category_id = [level].category_id)
LEFT JOIN students ON [level].level_id = students.level_id
GROUP BY [level].level_id, series.series_name, category.category_name, [level].level_name
ORDER BY [level].level_id;

-- Songs by Skill
SELECT
    skills.skill_name,
    [level].level_name,
    songs.song_name,
    songs.composer_name,
    songs.arranger_name,
    songs.book_name
FROM ([level]
INNER JOIN skills ON [level].level_id = skills.level_id)
INNER JOIN (songs
INNER JOIN song_skills ON songs.song_id = song_skills.song_id)
ON skills.skill_id = song_skills.skill_id
ORDER BY skills.skill_name, songs.song_name;