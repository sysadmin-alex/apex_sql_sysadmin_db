-- ============================================================
-- Procedure 4: escalate_old_incidents
-- Raises the severity by 1 for incidents that are older than
-- 5 days and have severity below 10.
-- Concepts: SELECT COUNT INTO, IF/ELSE, UPDATE, SQL%ROWCOUNT
-- ============================================================
CREATE OR REPLACE PROCEDURE escalate_old_incidents AS
    v_old_incidents NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_old_incidents
    FROM incidents
    WHERE severity < 10
      AND opened_at < SYSDATE - 5;

    IF v_old_incidents = 0 THEN
        DBMS_OUTPUT.PUT_LINE('There are no old incidents to upgrade');
        RETURN;
    ELSE
        UPDATE incidents
        SET severity = severity + 1
        WHERE severity < 10
          AND opened_at < SYSDATE - 5;

        DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' incidents were escalated..');
        COMMIT;   -- use ROLLBACK instead while testing
    END IF;
END escalate_old_incidents;
/

-- Example usage:
-- BEGIN
--     escalate_old_incidents;
-- END;
-- /
