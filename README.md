## Local Run
1. Copy `.env.example` to `.env` and fill in values.
2. Start app and Nginx: `docker compose up -d --build`
3. Verify health: `curl http://localhost/api/ready`

## Rollback Approach
1. Revert to previous commit: `git checkout <previous-commit-hash>`
2. Rebuild and restart: `docker compose up -d --build`
3. Verify `/api/health` and `/api/ready` return OK.
