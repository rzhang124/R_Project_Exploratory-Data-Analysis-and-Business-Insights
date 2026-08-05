# Pokémon Base Stats Exploration

This open-source project is a beginner-friendly demonstration of reproducible
data analysis and reporting with R Markdown. It turns a single source document
into a self-contained HTML report, so the narrative, visible R code, computed
results, tables, and figures can be reviewed and reproduced together.

Using a dataset of 949 Pokémon observations and 22 attributes, the analysis:

- loads an `.RData` file and validates the expected data frame;
- examines the dataset's dimensions, column names, and structure;
- visualizes the relationship between base attack and base defense;
- calculates and presents summary statistics in a table;
- demonstrates extraction and vectorized transformation of numeric columns;
- identifies observations with the highest base attack; and
- records the R session information needed for reproducibility.

The analysis relies on base R for data manipulation and plotting. `rmarkdown`
and `knitr` are used only to build the report. This small dependency footprint
makes the repository suitable as a learning example, a reproducibility demo,
or a starting point for further exploratory analysis.

## Project structure

```text
.
├── analysis/
│   └── pokemon-analysis.Rmd  # Reproducible report source
├── data/
│   ├── README.md             # Data notes and provenance status
│   └── pokemon.RData         # Input data
├── docs/                     # Rendered GitHub Pages report
├── scripts/
│   └── render.R              # One-command report build
├── .gitignore
├── CONTRIBUTING.md
├── LICENSE
└── pokemon-stats.Rproj
```

## Quick start

Install [R](https://cran.r-project.org/) and the two report dependencies:

```r
install.packages(c("rmarkdown", "knitr"))
```

From the project root, render the report with:

```sh
Rscript scripts/render.R
```

Open `docs/index.html` in a browser to view the result. The analysis itself uses
base R, keeping the project lightweight and easy to reproduce.

## GitHub Pages

After pushing the repository to GitHub, open **Settings → Pages**, choose
**Deploy from a branch**, and select the `main` branch with the `/docs` folder.

## Data status

The included dataset contains 949 observations and 22 variables. Its original
source and redistribution license were not included with the available data
file. See [data/README.md](data/README.md) before redistributing it publicly.

## License

The project code and original documentation are available under the
[Mozilla Public License 2.0](LICENSE) (`MPL-2.0`). The dataset is not covered
by that license.
