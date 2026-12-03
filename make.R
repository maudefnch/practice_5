# Research compendium
#
# Author: Jane Doe
# Date: 2026/11/30

# Setup project ----

## Install packages ----
pak::local_install_deps()
renv::install()

## Load packages & functions ----

# Run project ----

## Download raw data ----
#source(here::here("analyses", "download-data.R"))

## Render Quarto document ----
targets::tar_make()

## Pipeline
targets::tar_config_set(
  store = "outputs/pipeline/",
  script = "analyses/pipeline.R"
)

targets::tar_make()

targets::tar_visnetwork()


