-- ============================================================
-- Procedure 8: delete_server
-- Deletes a server by ID. Reports if the server does not exist
-- or if it still has related rows (services, backups).
-- Concepts: DELETE, SQL%ROWCOUNT, SQLCODE, RAISE,
--           ORA-02292 (child record found)
-- ============================================================
CREATE OR REPLACE PROCEDURE delete_server (
    p_server_id IN NUMBER
) IS
BEGIN
    DELETE FROM servers
    WHERE server_id = p_server_id;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Server not found');
    ELSE
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Server Deleted..');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2292 THEN
            DBMS_OUTPUT.PUT_LINE('Cannot delete this server. It has foreign keys..');
        ELSE
            RAISE;
        END IF;
END delete_server;
/

-- Example usage (this really deletes the row!):
-- BEGIN
--     delete_server(7);
-- END;
-- /
