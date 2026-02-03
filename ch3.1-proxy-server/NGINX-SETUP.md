# Nginx Setup & Troubleshooting

## Directory Structure
```
nginx/
├── nginx.conf         # Main configuration
├── conf.d/
│   ├── app.conf      # Application routing
│   └── ssl.conf.template # SSL/TLS template
└── ssl/              # Certificate storage
```

## Performance Optimizations
- **Gzip**: Enabled for HTML, JS, CSS, and JSON.
- **Caching**: Static assets (images, fonts, etc.) are cached for 1 year.
- **Keepalive**: Connection pooling for backend communication.

## Troubleshooting

### Check Configuration
```batch
docker-compose exec nginx-proxy nginx -t
```

### View Logs
```batch
docker-compose logs -f nginx
```

### Common Issues
1. **Frontend Not Loading**: Ensure `frontend/dist/spa` exists before starting Docker.
2. **API 502 Bad Gateway**: Check if the backend container is running (`status.bat`).
3. **Permission Denied**: On Linux, ensure the Nginx user has read access to the mounted volumes.
