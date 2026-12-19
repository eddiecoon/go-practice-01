DO $$
DECLARE
    project_count INTEGER;
    task_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO project_count FROM projects;
    SELECT COUNT(*) INTO task_count FROM tasks;

    IF project_count <> 2 OR task_count <> 4 THEN
        RAISE EXCEPTION 'Неверное количество проектов или задач';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM tasks
        WHERE title = 'Изучить Go' AND status = 'done'
    ) THEN
        RAISE EXCEPTION 'Статус задачи не обновлён';
    END IF;

    IF NOT EXISTS (
        SELECT 1 FROM tasks
        WHERE title = 'Написать API' AND priority = 2
    ) THEN
        RAISE EXCEPTION 'Приоритет задачи не обновлён';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM tasks t
        JOIN projects p ON t.project_id = p.id
        WHERE t.title = 'Протестировать API'
            AND p.name = 'Мобильный клиент'
            AND t.status = 'new'
    ) THEN
        RAISE EXCEPTION 'Новая задача не добавлена корректно';
    END IF;

    IF EXISTS (
        SELECT 1 FROM tasks
        WHERE title = 'Временная задача'
    ) THEN
        RAISE EXCEPTION 'Временная задача не удалена';
    END IF;

    IF EXISTS (
        SELECT 1
        FROM tasks t
        LEFT JOIN projects p ON t.project_id = p.id
        WHERE p.id IS NULL
    ) THEN
        RAISE EXCEPTION 'Найдена задача без проекта';
    END IF;

    RAISE NOTICE 'OK: 2 проекта, 4 задачи, JOIN, INSERT, UPDATE, DELETE';
END;
$$;