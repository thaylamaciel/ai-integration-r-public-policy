# Methodology

## 1. Tax simulator (`app/app.R`, function `calcular()`)

Inputs: gross monthly salary `s`, monthly consumption `c` (up to the salary) and state.
All values are per month unless stated.

1. **INSS (2026).** Progressive over 1,621.00 / 2,902.84 / 4,354.27 / 8,475.55 at
   7.5 / 9 / 12 / 14%. Salaries above the ceiling pay the same as the ceiling.
2. **IRRF base.** `s` minus the greater of INSS and the simplified discount (R$ 607.20). The "greater of the two" rule is an assumption of this project, not checked against the legal text.
3. **IRRF table (2026).** Brackets up to 2,428.80 (0), 2,826.65 (7.5%, deduct 182.16),
   3,751.05 (15%, deduct 394.16), 4,664.68 (22.5%, deduct 675.49), above (27.5%, deduct 908.73).
4. **Reduction, Lei 15.270/2025.** Gross salary up to R$ 5,000: reduction up to R$ 312.89;
   from R$ 5,000.01 to R$ 7,350: `978.62 - 0.133145 * s`; above R$ 7,350: none. The
   reduction cannot exceed the table tax. The R$ 6,000 example in the Receita Federal
   guidance (R$ 179.75) is a test case.
5. **ICMS and PIS/Cofins** on consumption: state standard rate plus 9.25% PIS/Cofins,
   applied to the price (consumption is treated as the price paid). Essential goods can
   have lower rates; the simulator uses general rules only.
6. **Annual totals.** Income taxes × 13 (13th salary); consumption taxes × 12.
7. **Days worked for taxes** = annual taxes ÷ annual gross × 365.

The citizen's tax is then split across functions using the COFOG shares of the same year.

IRPFM (minimum tax) applies above R$ 600,000 a year and is outside the simulator range.

## 2. Spending structure

Brazil: Tesouro Nacional COFOG 2024 (general government: União, states and
municipalities), R$ million. In COFOG, interest belongs to "general public services"; the
app shows it separately because it is the item with the largest gap to the OECD.

OECD: National Accounts Table 11, 2024, share of each function in total expenditure,
simple mean across 33 members with data (`scripts/run_analysis.R`).

## 3. Outcomes (third and fourth tabs)

PISA 2025 (share of students at level 2 or above), life expectancy, violent deaths and
spending per student are taken from OECD publications listed in `sources/bibliography.bib`
and typed into the page source. They are not computed by the R scripts.

## 4. Tests

`tests/test_calculations.R` loads the functions from `app/app.R` and checks INSS bracket
and ceiling, the reduction against the Receita Federal example, absence of reduction above
R$ 7,350 and the consistency of the monthly total.
