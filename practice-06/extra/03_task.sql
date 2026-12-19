INSERT INTO projects (name)
VALUES ('Аналитика')
RETURNING *;

SELECT p.name, COUNT(t.id) AS tasks_total
FROM projects p
LEFT JOIN tasks t ON t.project_id = p.id
GROUP BY p.id, p.name
ORDER BY p.name;