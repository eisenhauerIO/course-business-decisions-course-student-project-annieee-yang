[![Run Notebook](https://github.com/eisenhauerIO/course-business-decisions-course-student-project-annieee-yang/actions/workflows/run-notebook.yml/badge.svg)](https://github.com/eisenhauerIO/course-business-decisions-course-student-project-annieee-yang/actions/workflows/run-notebook.yml)
[![Ruff](https://img.shields.io/endpoint?url=https://raw.githubusercontent.com/astral-sh/ruff/main/assets/badge/v2.json)](https://github.com/astral-sh/ruff)

## ECON 481 Replication Project

The notebook `project.ipynb` contains my replication project for ECON 481 at the University of Washington. It replicates selected results from the following paper:

* Carrera, M., Royer, H., Stehr, M., Sydnor, J., & Taubinsky, D. (2018). [The Limits of Simple Implementation Intentions: Evidence from a Field Experiment on Making Plans to Exercise](https://www.montana.edu/carrera/documents/JHE_Implementation_intentions.pdf). *Journal of Health Economics*, 62, 95–104.

Carrera et al. (2018) examine whether making specific exercise plans can increase gym attendance through a randomized field experiment. The authors find that planned gym visits are positively associated with actual attendance, but asking people to make plans does not significantly increase their total gym visits.

In this project, I use Python and the original replication data to reproduce Table 1a, Tables 2a and 2b, the first two columns of Table 3, and Figures 1 and 2. I also test different regression specifications and explore whether the treatment effect varies with previous gym attendance. My results are consistent with the main findings of the original paper.

## Data

The original data and Stata code are available on [Figshare](https://figshare.com/s/4ce64b8431efa53fe4fa).

The following datasets from the original replication package are used in this project:

- `person_level.dta`
- `panel_aggregate.dta`
- `panel_daily.dta`
- `panel_hourly.dta.gz`

The hourly dataset is compressed to reduce its file size. Python reads the compressed file directly, so there is no need to extract it before running the notebook.

The original data are provided by Carrera et al. (2018) under the [CC BY 4.0 license](https://creativecommons.org/licenses/by/4.0/).
## Reproducibility

The required datasets are included in the `data/` folder, and the Python dependencies are listed in `environment.yml`.

To reproduce the results, set up the environment and run all cells in `project.ipynb` from top to bottom.
