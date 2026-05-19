# Trial Deployment Workflow (VM-ready)

This repo branch includes a small 6-product trial so you can validate:

- STAC API (`stac-fastapi`)
- Raster tiles (`titiler-pgstac`)
- Browser UI (`stac-browser`)

before deciding final storage architecture.

## 1) Bootstrap a fresh VM

```bash
cd /path/to/eoAPI
bash scripts/bootstrap-vm.sh
```

Log out/in once after bootstrap so your user can access Docker.

## 2) Start eoAPI services

```bash
bash scripts/start-services.sh
```

## 3) Serve trial raster assets from the host

In terminal A:

```bash
bash scripts/serve-trial-assets.sh
```

Assets are served on `http://host.docker.internal:8090/...` from the container point of view.

## 4) Load trial STAC metadata into pgSTAC

In terminal B:

```bash
bash scripts/load-trial-stac.sh
```

## 5) Validate

- Browser UI: `http://localhost:8085`
- Collection: `http://localhost:8081/collections/company-trial-6-products`
- Items: `http://localhost:8081/collections/company-trial-6-products/items`

## Notes

- Trial items are in [`trial/stac/trial_items.ndjson`](./stac/trial_items.ndjson)
- Trial collection is in [`trial/stac/trial_collection.json`](./stac/trial_collection.json)
- Trial assets are intentionally ignored from Git in `.gitignore` (`trial/assets/`)
