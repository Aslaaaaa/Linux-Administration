# Week 4: server cloning, backups and replication

- `backup/`: hourly backup script (runs on B, pulls /var/www/html from A over SSH) and its cron line
- `replication/`: sanitised MariaDB replication configuration for A (primary) and B (replica)
- `viikko4/`: B's read-only counter page (Flask, SELECT only) and its systemd service

No passwords, keys, SQL dumps or backup archives are stored here.
