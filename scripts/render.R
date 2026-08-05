# This Source Code Form is subject to the terms of the Mozilla Public
# License, v. 2.0. If a copy of the MPL was not distributed with this
# file, You can obtain one at https://mozilla.org/MPL/2.0/.

args <- commandArgs(trailingOnly = FALSE)
file_arg <- "--file="
script_path <- sub(file_arg, "", args[grep(file_arg, args)])

if (length(script_path) != 1L) {
  stop("Run this script with Rscript.")
}

project_root <- normalizePath(file.path(dirname(script_path), ".."))
source_file <- file.path(project_root, "analysis", "pokemon-analysis.Rmd")
output_dir <- file.path(project_root, "docs")

dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

if (!requireNamespace("rmarkdown", quietly = TRUE)) {
  stop("Package 'rmarkdown' is required. Run install.packages('rmarkdown').")
}

rmarkdown::render(
  input = source_file,
  output_file = "index.html",
  output_dir = output_dir,
  envir = new.env(parent = globalenv()),
  quiet = FALSE
)
