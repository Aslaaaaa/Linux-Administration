-- On A (replace CHANGE_ME with a generated password; never commit it)
CREATE USER 'replicator'@'192.168.1.113' IDENTIFIED BY 'CHANGE_ME';
GRANT REPLICATION SLAVE ON *.* TO 'replicator'@'192.168.1.113';

-- On B (file and position come from the initial dump)
CHANGE MASTER TO MASTER_HOST='192.168.1.154', MASTER_USER='replicator',
  MASTER_PASSWORD='CHANGE_ME', MASTER_LOG_FILE='primary-bin.000001',
  MASTER_LOG_POS=330, MASTER_USE_GTID=no;
START REPLICA;

-- Read-only application user on B
GRANT SELECT ON viikko2.counter TO 'ubuntu'@'localhost';
