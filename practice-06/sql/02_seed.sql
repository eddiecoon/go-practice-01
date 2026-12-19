BEGIN;

TRUNCATE TABLE tasks, projects RESTART IDENTITY;

INSERT INTO projects (name)
VALUES
    ('Учебный бэкенд'),
    ('Мобильный клиент');

INSERT INTO tasks (project_id, title, status, priority)
VALUES
    ((SELECT id FROM projects WHERE name = 'Учебный бэкенд'),
     'Изучить Go', 'new', 2),

    ((SELECT id FROM projects WHERE name = 'Учебный бэкенд'),
     'Написать API', 'new', 3),

    ((SELECT id FROM projects WHERE name = 'Учебный бэкенд'),
     'Временная задача', 'new', 1),

    ((SELECT id FROM projects WHERE name = 'Мобильный клиент'),
     'Настроить Flutter', 'done', 2);

COMMIT;