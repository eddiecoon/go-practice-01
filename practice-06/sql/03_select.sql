SELECT *
FROM projects
ORDER BY id;

SELECT *
FROM tasks
ORDER BY id;

SELECT id, title, priority
FROM tasks
WHERE priority >= 2 AND status = 'new'
ORDER BY priority DESC, id;

SELECT t.id, t.title, p.name AS project_name, t.status, t.priority
FROM tasks t
INNER JOIN projects p ON t.project_id = p.id
ORDER BY p.name, t.id;

SELECT p.name, COUNT(t.id) AS tasks_total
FROM projects p
LEFT JOIN tasks t ON p.id = t.project_id
GROUP BY p.id, p.name
ORDER BY p.name;