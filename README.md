# Linux Administration

## Week 5 – Local LLM Chat Application

### Deployment
- Application: Flask + Gunicorn
- Web server: Nginx
- Database: MariaDB
- Local LLM: Ollama (`qwen2.5:0.5b`)
- Deployment: GitHub Actions to cPouta
- Health endpoint: `/viikko5/health`

### Security
- Application runs as the dedicated `chatapp` user and group.
- Gunicorn uses a Unix socket.
- Ollama listens on `127.0.0.1:11434`.
- Database credentials are stored in `/etc/chatapp/chatapp.env`.
- The environment file is owned by root and readable by the `chatapp` group.
- The database user has only SELECT, INSERT, UPDATE and DELETE privileges.

### Resources
- RAM: 7.6 GiB
- Available RAM at inspection: 6.7 GiB
- Disk: 77 GB
- Available disk: 71 GB
- Swap: not configured

### Database replication
- MariaDB replication between server A and server B is operational.
- The existing replication configuration includes `viikko2`.
- The Week 5 `chatapp` database is not currently included in replication.

### Automatic startup
The following services are enabled at boot:
- Ollama
- chatapp
- MariaDB
- Nginx

A reboot test is still pending.

### Testing
- CI linting and tests passed.
- GitHub Actions deployment succeeded for commit `66a9b48`.
- Chat responses were tested.
- Conversation history persisted after refreshing the page.
- A new incognito session started with empty history.
- Health endpoint returned the deployed commit SHA.

Further assignment verification is ongoing.
