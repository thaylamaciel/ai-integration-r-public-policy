# Data

| File | Content | Source | Year |
|---|---|---|---|
| `processed/brazil_cofog_2024.csv` | General-government spending by COFOG function and sub-function, R$ million | Tesouro Nacional, *Despesas por Função do Governo Geral (COFOG)* | 2024 |
| `processed/oecd_cofog_2024_shares.csv` | Simple mean, across 33 OECD members, of each function's share of total spending | OECD National Accounts, Table 11 (SDMX API) | 2024 |
| `raw/oecd_table11_2024.csv` | Raw OECD download (about 6 MB; not versioned) | same | 2024 |

`raw/` is created by `scripts/run_analysis.R`, which downloads the file from the
OECD API. It is listed in `.gitignore`.

## Known gaps

- `brazil_cofog_2024.csv` was transcribed from the Tesouro publication into the page
  source (`build/page.html`, constant `FUNCOES`). The 11 function totals sum to
  R$ 5,377,519 million against the published total of R$ 5,377,521 million (rounding).
- The OECD split by type of spending (benefits, wages, interest, goods, subsidies,
  investment) used in the app's second donut was computed in an earlier step and is
  **not yet reproduced** by the scripts in this repository. Only the split by function
  is reproducible here.
- Spending data are for 2024. The 2025 COFOG edition had not been published at the time
  of writing; tax rules are those of 2026.
