-- ============================================================
-- Procedure 6: server_lookup_by_hostname
-- Prints the IP address and OS of a server, found by hostname.
-- Concepts: SELECT INTO, %TYPE, NO_DATA_FOUND exception
-- ============================================================
CREATE OR REPLACE PROCEDURE server_lookup_by_hostname (
    p_hostname IN VARCHAR2
) IS
    v_ip servers.ip%TYPE;
    v_os servers.os%TYPE;
BEGIN
    SELECT ip, os
    INTO v_ip, v_os
    FROM servers
    WHERE hostname = p_hostname;

    DBMS_OUTPUT.PUT_LINE(p_hostname || ': ' || v_ip || ' && ' || v_os);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Server not found..');
END server_lookup_by_hostname;
/

-- Example usage:
-- BEGIN
--     server_lookup_by_hostname('node1.lan.com');
-- END;
-- /
