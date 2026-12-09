-- ============================================================
-- Procedure 3: incidents_per_admin
-- Lists admins who handle MORE than p_min incidents, sorted
-- from most to least incidents.
-- Concepts: cursor, JOIN, GROUP BY, HAVING, COUNT
-- Note: Oracle does not allow a column alias in HAVING,
--       so HAVING uses COUNT(*) directly.
-- ============================================================
CREATE OR REPLACE PROCEDURE incidents_per_admin (
    p_min IN NUMBER
) IS
    CURSOR incid_per_admin IS
        SELECT a.first_name, COUNT(*) AS total_incidents
        FROM admins a
        JOIN incidents i ON i.admin_id = a.admin_id
        GROUP BY a.admin_id, a.first_name
        HAVING COUNT(*) > p_min
        ORDER BY total_incidents DESC;
BEGIN
    FOR incident IN incid_per_admin LOOP
        DBMS_OUTPUT.PUT_LINE('Admin Name: ' || incident.first_name ||
                             ' Total Incidents: ' || incident.total_incidents);
    END LOOP;
END incidents_per_admin;
/

-- Example usage:
-- BEGIN
--     incidents_per_admin(0);
-- END;
-- /
