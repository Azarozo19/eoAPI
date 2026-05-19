# eoAPI Production Compose (Single Domain Paths)

This setup runs eoAPI behind a reverse proxy with path-based routing:

- Browser: `/browser/`
- STAC API: `/stac/`
- Raster API: `/raster/`
- Vector API: `/vector/`

## Files

- Compose stack: [`docker-compose.prod.yml`](./docker-compose.prod.yml)
- Proxy routes: [`dockerfiles/nginx/prod.conf`](./dockerfiles/nginx/prod.conf)
- Browser prod config: [`dockerfiles/browser_config.prod.js`](./dockerfiles/browser_config.prod.js)
- Browser prod Dockerfile: [`dockerfiles/Dockerfile.browser.prod`](./dockerfiles/Dockerfile.browser.prod)

## Start

```bash
docker compose -f docker-compose.prod.yml up -d --build
```

## Check

```bash
docker compose -f docker-compose.prod.yml ps
```

Open:

- `http://<vm-host>/browser/`
- `http://<vm-host>/stac/collections`
- `http://<vm-host>/raster/`
- `http://<vm-host>/vector/`

## Stop

```bash
docker compose -f docker-compose.prod.yml down
```

## Notes

- This file is a standalone stack (does not need `docker-compose.yml`).
- For TLS and real domains, terminate HTTPS at a front proxy/load balancer or extend the `reverse-proxy` service with certificates.
