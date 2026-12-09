-- ============================================================
-- Procedure 7: server_per_os
-- Prints how many servers run each operating system.
-- Concepts: cursor, GROUP BY, COUNT
-- ============================================================
CREATE OR REPLACE PROCEDURE server_per_os IS
    CURSOR os_count IS
        SELECT os, COUNT(*) AS total_servers
        FROM servers
        GROUP BY os;
BEGIN
    FOR r IN os_count LOOP
        DBMS_OUTPUT.PUT_LINE(r.os || ': ' || r.total_servers);
    END LOOP;
END server_per_os;
/

-- Example usage:
-- BEGIN
--     server_per_os;
-- END;
-- /
