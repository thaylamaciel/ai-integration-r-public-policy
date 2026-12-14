# Data dictionary

## data/processed/brazil_cofog_2024.csv
| Column | Meaning |
|---|---|
| `function_name` | COFOG function, Portuguese label (interest on public debt shown separately) |
| `function_total_brl_million` | Function total, R$ million, 2024 |
| `subfunction` | Sub-function or group inside the function |
| `subfunction_brl_million` | Sub-function value, R$ million, 2024 |

## data/processed/oecd_cofog_2024_shares.csv
| Column | Meaning |
|---|---|
| `cofog` | COFOG 2-digit code (GF01 to GF10) |
| `oecd_mean_share_pct` | Mean share of total general-government expenditure, % |
| `n_countries` | Number of OECD members in the mean |
| `label_pt` | Portuguese label |

## outputs/brazil_vs_oecd_function_2024.csv
| Column | Meaning |
|---|---|
| `label_pt`, `cofog` | Function |
| `brazil_share_pct` | Brazil's share of total spending, % (interest added to GF01) |
| `oecd_mean_share_pct` | OECD mean share, % |
| `gap_pp` | Brazil minus OECD, percentage points |
