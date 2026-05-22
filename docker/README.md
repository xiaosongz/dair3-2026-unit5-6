# docker/

Archival image for the project. Use only when freezing a release —
day-to-day work runs locally with renv + a Python venv.

**Precondition:** `renv.lock`, `renv/activate.R`, and `renv/settings.json`
must exist before building. From a fresh template clone, run
`R -e 'renv::init()'` first, then `renv::snapshot()` to write `renv.lock`.

```bash
# Build (from repo root, not from this directory)
docker build -t dair3-2026-unit5-6 -f docker/Dockerfile .

# Run the full pipeline inside the container
docker run -it --rm -v "$PWD":/home/rep dair3-2026-unit5-6 make

# Open an interactive R session inside the container
docker run -it --rm -v "$PWD":/home/rep dair3-2026-unit5-6 R
```

Note: the Dockerfile copies `renv.lock` and runs `renv::restore()` at
build time, so the image is only as reproducible as the lockfile.
Always `renv::snapshot()` and commit `renv.lock` before tagging a
release that you want to archive.
