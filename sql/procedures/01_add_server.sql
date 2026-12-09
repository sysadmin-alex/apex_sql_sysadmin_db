-- ============================================================
-- Procedure 1: add_server
-- Validates the IP (regex) and hostname (regex), then inserts
-- a new row into SERVERS.
-- Concepts: REGEXP_LIKE, IF/ELSE, INSERT, COMMIT,
--           DUP_VAL_ON_INDEX exception
-- ============================================================
CREATE OR REPLACE PROCEDURE add_server (
    p_server_id IN NUMBER,
    p_hostname  IN VARCHAR2,
    p_ip        IN VARCHAR2,
    p_os        IN VARCHAR2
) IS
BEGIN
    IF REGEXP_LIKE(p_ip, '^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$')
       AND REGEXP_LIKE(p_hostname, '^node[0-9]+\.lan\.com$') THEN
        INSERT INTO servers (server_id, hostname, ip, os)
        VALUES (p_server_id, p_hostname, p_ip, p_os);
        COMMIT;
        DBMS_OUTPUT.PUT_LINE(p_ip);
        DBMS_OUTPUT.PUT_LINE('Inserted into servers!');
    ELSE
        DBMS_OUTPUT.PUT_LINE('<Invalid IP or Hostname>');
    END IF;
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Server Already Exists');
END add_server;
/

-- Example usage:
-- BEGIN
--     add_server(7, 'node7.lan.com', '192.168.66.136', 'Ubuntu');
-- END;
-- /
