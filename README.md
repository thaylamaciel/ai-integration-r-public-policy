# AI Integration with R for Public Policy Research: Observatório do Dinheiro Público

[![R](https://img.shields.io/badge/R-%E2%89%A5%204.1-276DC3?logo=r&logoColor=white)](https://www.r-project.org/)
[![Shiny](https://img.shields.io/badge/Shiny-app-3d6b50)](https://shiny.posit.co/)
[![HTML/CSS/JS](https://img.shields.io/badge/front--end-HTML%20%7C%20CSS%20%7C%20JS-E34F26?logo=html5&logoColor=white)](#technology-stack)
[![OECD SDMX API](https://img.shields.io/badge/data-OECD%20SDMX%20API-0b5c8e)](https://sdmx.oecd.org/)
[![License: MIT](https://img.shields.io/badge/license-MIT-lightgrey)](LICENSE)

> A citizen-facing observatory built in R: it computes how much tax a Brazilian wage earner
> pays under the 2026 rules, shows where public spending goes, and compares it with the OECD
> average, using only open official data.

![Simulator tab](images/results/tab_simulador.png)

## 1. Project Overview

Observatório do Dinheiro Público is a Shiny application with four tabs:

| Tab | What it shows |
|---|---|
| Simulador | Income and consumption taxes for a given salary, consumption and state, split across government functions |
| Cada R$ 100 | How each R$ 100 of Brazilian public spending divides by type, next to the OECD average |
| Para onde vai | Spending by function and sub-function, by level of government, and per inhabitant |
| Raio-X | What the spending delivers: PISA 2025, life expectancy, violence, spending per student |

The tax calculation runs on the server, in R. The page itself (illustration of Brasília,
typography, charts) is one HTML document embedded in `app/app.R`, so the whole project can
be downloaded and run as a single R file.

## 2. Research Background

Brazil spends 45.8% of GDP through general government (Tesouro Nacional, COFOG 2024) and
collects 32.3% of GDP in taxes. Most citizens see only a payslip or a shop receipt, not the
destination of the money. The project was conceived as a transparency tool for an
independent civil-society organisation in the style of Transparência Internacional. See
[docs/project_background.md](docs/project_background.md).

## 3. About the Public Policy Observatory

> **To be completed by the author.** No institutional description or photographs of the
> Observatory were found in the project files, and none have been invented here.
> Please provide: the Observatory's name and institution, its mission, the role of this
> project in its research, and the people to credit. Photographs go in
> [`images/observatory/`](images/observatory/README.md), with permission of the people
> pictured.

## 4. Why This Project Matters

- It makes the link between a person's tax and public spending concrete in reais.
- It uses the same classification (COFOG) for Brazil and for the OECD, so the comparison is
  between like and like.
- It separates what the data show (for example, interest on public debt is 18.1% of
  Brazilian spending against 4.1% in the OECD average) from what is a policy judgement. The
  OECD defines no "ideal" spending: the comparison is with the average.

## 5. Research Objectives

1. Estimate the individual tax burden from official tables, with a test against a
   Receita Federal worked example.
2. Describe the structure of Brazilian public spending in 2024 by function and by type.
3. Compare that structure with the OECD average in 2024.
4. Relate spending to a few outcome indicators (PISA 2025, life expectancy, violent deaths).

## 6. Methodology

```mermaid
flowchart LR
  A[Receita Federal, MPS/MF<br/>tax tables 2026] --> C[calcular - R]
  B[Tesouro Nacional<br/>COFOG 2024] --> D[spending shares]
  E[OECD SDMX API<br/>Table 11, 2024] --> F[scripts/run_analysis.R]
  F --> G[OECD mean shares]
  C --> H[Shiny app]
  D --> H
  G --> H
  F --> I[Brazil vs OECD figure and CSV]
```

Details, formulas and assumptions: [docs/methodology.md](docs/methodology.md).

## 7. AI and R Integration

**What is implemented.** The application has **no AI or LLM calls at run time**, and there
are no API keys. AI was used **during development**: an AI assistant (Claude, by Anthropic)
helped write and review the R and front-end code, locate official sources, and cross-check
figures. Every number in the app comes from an official table or a script in this
repository, and the tests in `tests/` check the tax code against a published example.

**What is proposed (not implemented).**

- An optional R module that sends the computed result to a language model through an R
  client package and returns a plain-language explanation of a person's statement. It
  would need guard rails: the model must only restate numbers the app computed.
- Automatic extraction of new COFOG editions from the Tesouro publication.

These are listed so a reader can tell the difference between the two. They are not in the
code.

## 8. Technology Stack

- **R** (≥ 4.1) with **shiny**; base R (`utils`, `stats`, `graphics`) for the analysis.
- **HTML / CSS / JavaScript** and inline SVG for the page; the charts are drawn in SVG.
- **Python 3** only for the build step that embeds the page into `app.R` and for the SVG illustration.
- Open APIs: OECD SDMX.

## 9. Project Structure

```
app/app.R               Shiny app (single file, page embedded)
R/oecd_comparison.R     Functions: OECD download, mean shares, Brazil vs OECD
scripts/run_analysis.R  Reproduces the OECD comparison and the figure
tests/                  Tests of the tax calculation
build/                  Page source, SVG illustration, template and build script
data/processed/         Brazil COFOG 2024 and OECD mean shares (CSV)
docs/                   Methodology, data dictionary, background
sources/bibliography.bib
images/results/         Screenshots of the four tabs
images/observatory/     Placeholder for institutional photographs
outputs/                Figure and CSV from the analysis; standalone HTML page
```

## 10. Data Sources

| Data | Source | Year |
|---|---|---|
| Spending by function, Brazil | Tesouro Nacional, COFOG | 2024 |
| Spending by function, OECD | OECD National Accounts, Table 11 | 2024 |
| INSS table | Portaria Interministerial MPS/MF nº 13/2026 | 2026 |
| Income tax table and reduction | Receita Federal; Lei 15.270/2025 | 2026 |
| ICMS standard rates | State legislation | 2026 |
| PISA | OECD, PISA 2025 | 2025 |
| Population | IBGE | 2024 |

Links in [sources/bibliography.bib](sources/bibliography.bib). The COFOG for 2025 was not
yet published at the time of writing, so spending is 2024 while tax rules are 2026.

## 11. Key Findings and Outputs

Brazil vs OECD average, share of total spending, 2024 (from `scripts/run_analysis.R`):

| Function | Brazil | OECD mean | Gap (pp) |
|---|---:|---:|---:|
| Social protection | 36.11 | 35.39 | +0.72 |
| General public services (incl. interest) | 24.20 | 12.42 | +11.78 |
| Education | 11.14 | 11.68 | -0.54 |
| Health | 10.99 | 15.89 | -4.90 |
| Public order and safety | 6.45 | 3.86 | +2.59 |
| Economic affairs | 4.94 | 10.84 | -5.90 |
| Housing and community | 2.97 | 1.45 | +1.52 |
| Environmental protection | 1.21 | 1.63 | -0.42 |
| Defence | 1.10 | 4.21 | -3.11 |
| Culture, sport and recreation | 0.88 | 2.64 | -1.76 |

![Brazil vs OECD](outputs/figures/brazil_vs_oecd_function_2024.png)

For a salary of R$ 6,000 and consumption of R$ 3,000 in the Federal District, the app
reports R$ 23,210 in taxes a year (about 109 days of work).

| Spending | Outcomes |
|---|---|
| ![Numbers](images/results/tab_numeros.png) | ![Where it goes](images/results/tab_gasto.png) |

## 12. Installation and Reproducibility

```bash
git clone https://github.com/<your-user>/ai-integration-r-public-policy.git
cd ai-integration-r-public-policy
Rscript -e 'install.packages("shiny")'
```

Run the app:

```bash
Rscript -e 'shiny::runApp("app/app.R")'
```

Run the tests and the analysis (needs internet for the OECD download, about 6 MB):

```bash
Rscript tests/test_calculations.R
Rscript scripts/run_analysis.R
```

Rebuild the app after editing the page:

```bash
python3 build/build_app.py
```

## 13. Limitations

- Spending is 2024; the 2025 COFOG was not yet published.
- The simulator uses general rules: no dependants, deductions, essential-goods rates or
  other income. It is not tax advice.
- The "greater of INSS and the simplified discount" rule for the income-tax base is an
  assumption of this project.
- The OECD split by type of spending (second donut) and the outcome indicators are typed
  into the page source; only the split by function is reproduced by the scripts.
- The Brazil COFOG table was transcribed into the page source; its function totals sum to
  R$ 2 million less than the published total (rounding).
- Rio de Janeiro's ICMS rate (22%) includes the poverty fund and should be checked.

## 14. References

See [sources/bibliography.bib](sources/bibliography.bib): Tesouro Nacional (COFOG 2024);
OECD National Accounts Table 11; Receita Federal (income tax tables 2026); Lei 15.270/2025;
Portaria Interministerial MPS/MF nº 13/2026; OECD PISA 2025; IBGE.

## 15. Acknowledgements

> To be completed by the author: institution, Observatory, supervisors and collaborators.

Data are published by Tesouro Nacional, the OECD, Receita Federal, IBGE and the Ministry of
Social Security. AI assistance during development: Claude (Anthropic).

## License

Code under the [MIT License](LICENSE). Third-party data stay under their publishers' terms.
