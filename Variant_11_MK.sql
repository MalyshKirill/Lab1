-- Создаем таблицу "Группы"
CREATE TABLE groups (
    group_number SERIAL PRIMARY KEY,
    max_students INT NOT NULL,
    faculty_code INT NOT NULL,
    curator VARCHAR(100) NOT NULL
);

-- Создаем таблицу "Преподаватели" и сразу связываем её с группами
CREATE TABLE teachers (
    teacher_id SERIAL PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    middle_name VARCHAR(50),
    education VARCHAR(100) NOT NULL,
    experience INT NOT NULL,
    group_number INT,
    phone VARCHAR(20),
    CONSTRAINT fk_teachers_groups FOREIGN KEY (group_number)
        REFERENCES groups(group_number)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);