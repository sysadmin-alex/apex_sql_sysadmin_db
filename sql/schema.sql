-- ============================================================
-- Schema and sample data for the System Administration database
-- Run this file ONCE before creating the procedures.
-- ============================================================

CREATE TABLE servers(
    server_id NUMBER(8) PRIMARY KEY,
    hostname VARCHAR2(35) UNIQUE NOT NULL,
    ip VARCHAR2(15 CHAR) NOT NULL,
    os VARCHAR2(30)
);

CREATE TABLE admins(
    admin_id NUMBER(8) PRIMARY KEY,
    first_name VARCHAR2(15 CHAR) NOT NULL,
    salary NUMBER(8,2)
);

CREATE TABLE services(
    service_id NUMBER(8) PRIMARY KEY,
    service_name VARCHAR2(30 CHAR) NOT NULL,
    port NUMBER(5) NOT NULL,
    server_id NUMBER(8) NOT NULL,

    CONSTRAINT fk_services_serverid
        FOREIGN KEY(server_id)
        REFERENCES servers(server_id)
);

CREATE TABLE incidents(
    incident_id NUMBER(8) PRIMARY KEY,
    description VARCHAR2(200 CHAR) NOT NULL,
    severity NUMBER(4) NOT NULL,
    opened_at DATE NOT NULL,
    service_id NUMBER(8) NOT NULL,
    admin_id NUMBER(8) NOT NULL,

    CONSTRAINT fk_incidents_serviceid
        FOREIGN KEY (service_id)
        REFERENCES services(service_id),

    CONSTRAINT fk_incidents_adminid
        FOREIGN KEY (admin_id)
        REFERENCES admins(admin_id)
);

CREATE TABLE backups(
    backup_id NUMBER(8) PRIMARY KEY,
    directories VARCHAR2(150 CHAR) NOT NULL,
    backup_date DATE NOT NULL,
    server_id NUMBER(8) NOT NULL,

    CONSTRAINT fk_backups_serverid
        FOREIGN KEY(server_id)
        REFERENCES servers(server_id)
);

-- ------------------------------------------------------------
-- Sample data
-- ------------------------------------------------------------

INSERT INTO servers (server_id, hostname, ip, os) VALUES (1, 'node1.lan.com', '192.168.66.130', 'RHEL 10.3');
INSERT INTO servers (server_id, hostname, ip, os) VALUES (2, 'node2.lan.com', '192.168.66.131', 'Rocky Linux');
INSERT INTO servers (server_id, hostname, ip, os) VALUES (3, 'node3.lan.com', '192.168.66.132', 'ParrotOS');
INSERT INTO servers (server_id, hostname, ip, os) VALUES (4, 'node4.lan.com', '192.168.66.133', 'Kali Linux Beta 5.2');
INSERT INTO servers (server_id, hostname, ip, os) VALUES (5, 'node5.lan.com', '192.168.66.134', 'Debian Rolling');
INSERT INTO servers (server_id, hostname, ip, os) VALUES (6, 'node6.lan.com', '192.168.66.135', 'Alma Linux 6.7');

INSERT INTO admins (admin_id, first_name, salary) VALUES (1, 'alex', 842.60);
INSERT INTO admins (admin_id, first_name, salary) VALUES (2, 'joe', 979.30);
INSERT INTO admins (admin_id, first_name, salary) VALUES (3, 'bill', 770.64);
INSERT INTO admins (admin_id, first_name, salary) VALUES (4, 'bob', 1340.42);
INSERT INTO admins (admin_id, first_name, salary) VALUES (5, 'alice', 1340.42);
INSERT INTO admins (admin_id, first_name, salary) VALUES (6, 'george', 2500.76);

INSERT INTO services (service_id, service_name, port, server_id) VALUES (1, 'httpd', 80, 4);
INSERT INTO services (service_id, service_name, port, server_id) VALUES (2, 'sshd', 22, 5);
INSERT INTO services (service_id, service_name, port, server_id) VALUES (3, 'firewalld', 0, 2);
INSERT INTO services (service_id, service_name, port, server_id) VALUES (4, 'NetworkManager', 0, 6);
INSERT INTO services (service_id, service_name, port, server_id) VALUES (5, 'named', 53, 1);
INSERT INTO services (service_id, service_name, port, server_id) VALUES (6, 'chronyd', 0, 3);

INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (1, 'failed ssh login', 6, DATE '2026-12-08', 2, 6);
INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (2, 'brute force attempts on ssh', 8, DATE '2026-12-07', 2, 5);
INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (3, 'httpd returns 503 errors', 7, DATE '2026-12-06', 1, 4);
INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (4, 'firewalld blocked legitimate traffic', 4, DATE '2026-12-05', 3, 3);
INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (5, 'NetworkManager lost connection after reboot', 5, DATE '2026-12-04', 4, 2);
INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (6, 'named not resolving internal hostnames', 6, DATE '2026-12-03', 5, 1);
INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (7, 'chronyd time drift over 5 seconds', 3, DATE '2026-12-02', 6, 4);
INSERT INTO incidents (incident_id, description, severity, opened_at, service_id, admin_id)
VALUES (8, 'httpd high memory usage', 4, DATE '2026-12-01', 1, 6);

INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (1, '/etc,/opt,/home', DATE '2026-12-01', 1);
INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (2, '/etc,/var/www', DATE '2026-12-02', 4);
INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (3, '/etc,/home', DATE '2026-12-03', 2);
INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (4, '/etc,/var/log', DATE '2026-12-04', 5);
INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (5, '/etc,/home,/opt', DATE '2026-12-05', 3);
INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (6, '/etc,/var/named', DATE '2026-12-06', 1);
INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (7, '/etc,/var/log', DATE '2026-12-07', 5);
INSERT INTO backups (backup_id, directories, backup_date, server_id) VALUES (8, '/etc,/home', DATE '2026-12-08', 6);

COMMIT;
