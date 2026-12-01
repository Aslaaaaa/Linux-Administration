# Linux Administration

## Week 5 - Local LLM Chat Application

### Deployment
- Application: Flask + Gunicorn
- Web server: Nginx
- Database: MariaDB
- Local LLM: Ollama (`qwen2.5:0.5b`)
- Deployment: GitHub Actions to cPouta
- Health endpoint: `/viikko5/health`
- Two successful deployments: `66a9b48` and `89d3a21`.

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

A reboot test was completed successfully. All four services were active after reboot.

### Testing
- CI linting passed.
- The application tests passed in the successful deployment workflow.
- An intentional failing test was used to test the CI pipeline. Ruff passed, pytest failed, and deployment was skipped.
- [Failed CI workflow - intentional test failure](https://github.com/Aslaaaaa/Linux-Administration/actions/runs/46687711391/job/142786184666)
- Chat responses were tested.
- Conversation history stayed after refreshing the page.
- A new incognito session started with empty history.
- After reboot, the health endpoint returned the deployed commit SHA `89d3a21d6ff5a3c85324c3c4c5284e46a89b3195`.
- The main page, `/viikko2/` and `/viikko5/` returned HTTP 200 after reboot.

