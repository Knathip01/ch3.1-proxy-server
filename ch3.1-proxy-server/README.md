# Nginx Proxy Application

This project uses Nginx as a reverse proxy to serve the frontend and proxy API requests to the backend.

## Quick Start

### Windows
```batch
deploy.bat
```

### Linux/Mac
```bash
./deploy.sh
```

## Architecture

- **Frontend**: Served as static files by Nginx.
- **Backend**: Express API proxied via Nginx at `/api`.
- **Proxy**: Nginx on port 80 (HTTP) and 443 (HTTPS Ready).

## Common Commands

- `build.bat`: Build frontend and Docker images.
- `deploy.bat`: Full deployment (stop, build, start).
- `status.bat`: Check container and health status.
- `deploy-prod.bat`: Deployment with production resource limits.

## Documentation

- [NGINX-SETUP.md](file:///c:/ch3.1-proxy-server/ch3.1-proxy-server/NGINX-SETUP.md): Detailed Nginx configuration and troubleshooting.
- [TESTING-CHECKLIST.md](file:///c:/ch3.1-proxy-server/ch3.1-proxy-server/TESTING-CHECKLIST.md): Steps to verify the deployment.
