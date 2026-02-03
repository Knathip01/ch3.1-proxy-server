# Deployment Testing Checklist

Before considering the deployment complete, verify the following:

## 1. Connectivity
- [ ] `http://localhost` loads the frontend.
- [ ] `http://localhost/health` returns `{"status":"UP",...}`.
- [ ] `http://localhost/api/tasks` (or equivalent) returns data from the backend.

## 2. Nginx Optimizations
- [ ] Check Response Headers: `Content-Encoding: gzip` is present for JS/CSS.
- [ ] Check Response Headers: `Cache-Control: max-age=31536000` for assets.
- [ ] Check Response Headers: Security headers (X-Frame-Options, etc.) are present.

## 3. Logs
- [ ] `docker-compose logs nginx` shows access logs.
- [ ] No `[error]` messages in Nginx logs.

## 4. Production Readiness
- [ ] Resource limits are applied (`docker stats`).
- [ ] `nginx -t` passes inside the container.
