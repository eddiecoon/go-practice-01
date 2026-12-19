DO $$
BEGIN
    BEGIN
        INSERT INTO tasks (project_id, title, priority)
        VALUES (999999, 'Тестовая задача', 2);

        RAISE EXCEPTION 'FOREIGN KEY не сработал';
    EXCEPTION
        WHEN foreign_key_violation THEN
            RAISE NOTICE 'PASS: FOREIGN KEY';
    END;

    BEGIN
        INSERT INTO tasks (project_id, title, priority)
        VALUES (1, 'Тест приоритета', 9);

        RAISE EXCEPTION 'CHECK приоритета не сработал';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'PASS: CHECK priority';
    END;

    BEGIN
        INSERT INTO projects (name)
        VALUES ('   ');

        RAISE EXCEPTION 'CHECK названия не сработал';
    EXCEPTION
        WHEN check_violation THEN
            RAISE NOTICE 'PASS: CHECK name';
    END;

    BEGIN
        DELETE FROM projects
        WHERE name = 'Учебный бэкенд';

        RAISE EXCEPTION 'RESTRICT не сработал';
    EXCEPTION
        WHEN restrict_violation OR foreign_key_violation THEN
            RAISE NOTICE 'PASS: ON DELETE RESTRICT';
    END;

    BEGIN
        INSERT INTO projects (name)
        VALUES ('Учебный бэкенд');

        RAISE EXCEPTION 'UNIQUE не сработал';
    EXCEPTION
        WHEN unique_violation THEN
            RAISE NOTICE 'PASS: UNIQUE';
    END;
    
    IF (SELECT COUNT(*) FROM projects) <> 2
        OR (SELECT COUNT(*) FROM tasks) <> 4 THEN
        RAISE EXCEPTION 'Количество записей изменилось';
    END IF;

    RAISE NOTICE 'OK: все 5 ограничений работают';
END;
$$;