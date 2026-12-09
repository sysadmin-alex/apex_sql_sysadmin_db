-- ============================================================
-- Procedure 5: salary_report
-- Prints total, average, highest and lowest salary, the names
-- of the admins with the highest/lowest salary, and a ranking.
-- Concepts: aggregate functions (COUNT/SUM/AVG/MAX/MIN),
--           SELECT INTO, FETCH FIRST 1 ROW ONLY, FOR loop
-- ============================================================
CREATE OR REPLACE PROCEDURE salary_report AS
    v_salary_sum   NUMBER(8,2);
    v_salary_avg   NUMBER(8,2);
    v_salary_max   NUMBER(8,2);
    v_salary_min   NUMBER(8,2);
    v_salary_count NUMBER(8,2);
    v_max_name     admins.first_name%TYPE;
    v_min_name     admins.first_name%TYPE;
BEGIN
    SELECT COUNT(*), SUM(salary), AVG(salary), MAX(salary), MIN(salary)
    INTO v_salary_count, v_salary_sum, v_salary_avg, v_salary_max, v_salary_min
    FROM admins;

    IF v_salary_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE('No Admins in database');
        RETURN;
    END IF;

    -- FETCH FIRST 1 ROW ONLY avoids TOO_MANY_ROWS when two admins share a salary
    SELECT first_name INTO v_max_name FROM admins
    WHERE salary = v_salary_max
    ORDER BY admin_id
    FETCH FIRST 1 ROW ONLY;

    SELECT first_name INTO v_min_name FROM admins
    WHERE salary = v_salary_min
    ORDER BY admin_id
    FETCH FIRST 1 ROW ONLY;

    DBMS_OUTPUT.PUT_LINE('Sum of Salaries: ' || v_salary_sum);
    DBMS_OUTPUT.PUT_LINE('Average Salary: ' || v_salary_avg);
    DBMS_OUTPUT.PUT_LINE('Max Salary: ' || v_salary_max || ' (' || v_max_name || ')');
    DBMS_OUTPUT.PUT_LINE('Minimum Salary: ' || v_salary_min || ' (' || v_min_name || ')');

    FOR rank IN (SELECT first_name, salary FROM admins ORDER BY salary DESC) LOOP
        DBMS_OUTPUT.PUT_LINE(rank.first_name || ' --> ' || rank.salary);
    END LOOP;
END salary_report;
/

-- Example usage:
-- BEGIN
--     salary_report;
-- END;
-- /
