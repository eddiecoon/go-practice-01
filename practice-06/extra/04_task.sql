UPDATE tasks
SET priority = 3
WHERE id = 2
RETURNING id, title, priority;

SELECT COUNT(*) FROM tasks;

BEGIN;

INSERT INTO tasks (project_id, title, priority)
SELECT id, 'Тестовая задача', 1
FROM projects
WHERE name = 'Аналитика';

SELECT COUNT(*) FROM tasks;

ROLLBACK;

SELECT COUNT(*) FROM tasks;