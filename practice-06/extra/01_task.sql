SELECT t.id, t.title, t.priority
FROM tasks t
JOIN projects p ON t.project_id = p.id
WHERE p.name = 'Учебный бэкенд'
    AND t.status = 'new'
ORDER BY t.priority DESC, t.id ASC;