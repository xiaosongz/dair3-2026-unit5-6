## Archival reproducibility image. Build only when freezing a release —
## day-to-day work should use renv + a local Python venv.
##
## PRECONDITION: this Dockerfile assumes renv has been initialized in
## the repo, i.e. `renv.lock`, `renv/activate.R`, and `renv/settings.json`
## all exist. On a fresh clone of the template, run `renv::init()` first.
##
##   docker build -t dair3-2026-unit5-6 -f docker/Dockerfile .
##   docker run -it --rm -v "$PWD":/home/rep dair3-2026-unit5-6 make

FROM rocker/verse:4.4.1

ENV RENV_PATHS_LIBRARY=/renv-lib \
    RENV_CONFIG_AUTO_SNAPSHOT=FALSE

RUN apt-get update && apt-get install -y --no-install-recommends \
        python3 python3-pip python3-venv \
        libxml2-dev libgit2-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /home/rep
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json

RUN R -e "install.packages('renv', repos = 'https://cloud.r-project.org')" \
    && R -e "renv::restore(prompt = FALSE)"

COPY . .

CMD ["make"]
