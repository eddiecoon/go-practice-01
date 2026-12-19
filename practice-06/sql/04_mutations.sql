BEGIN;

INSERT INTO tasks (project_id, title, priority)
VALUES ((SELECT id FROM projects WHERE name = 'Мобильный клиент'), 'Протестировать API', 1)
RETURNING *;

UPDATE tasks
SET status = 'done'
WHERE title = 'Изучить Go'
RETURNING id, title, status;

UPDATE tasks
SET priority = 2
WHERE title = 'Написать API'
RETURNING id, title, priority;

DELETE FROM tasks
WHERE title = 'Временная задача'
RETURNING id, title;

COMMIT;

SELECT t.id, t.title, p.name AS project_name, t.status, t.priority
FROM tasks t
JOIN projects p ON t.project_id = p.id
ORDER BY t.id;