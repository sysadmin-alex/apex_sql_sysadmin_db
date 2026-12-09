-- ============================================================
-- Procedure 2: give_raise
-- Gives a percentage raise to every admin whose salary is
-- below the given limit.
-- Concepts: explicit cursor, FOR loop, %TYPE, ROUND, UPDATE
-- ============================================================
CREATE OR REPLACE PROCEDURE give_raise (
    p_limit   IN NUMBER,
    p_percent IN NUMBER
) IS
    v_new_salary admins.salary%TYPE;
    CURSOR sal_admin IS
        SELECT admin_id, first_name, salary
        FROM admins
        ORDER BY admin_id;
BEGIN
    FOR sal IN sal_admin LOOP
        IF sal.salary < p_limit THEN
            v_new_salary := ROUND(sal.salary * (1 + p_percent / 100));

            UPDATE admins
            SET salary = v_new_salary
            WHERE admin_id = sal.admin_id;

            DBMS_OUTPUT.PUT_LINE(sal.first_name || ': ' || sal.salary || ' -> ' || v_new_salary);
        END IF;
    END LOOP;
    COMMIT;
END give_raise;
/

-- Example usage (10% raise for admins earning less than 999):
-- BEGIN
--     give_raise(999, 10);
-- END;
-- /
