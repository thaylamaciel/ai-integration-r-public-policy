# Project background

**Observatório do Dinheiro Público** started as an assignment to design a transparency
tool for an independent organisation in the style of Transparência Internacional: a page
that lets any citizen see how much tax they pay and where public spending goes.

It answers three plain questions with open official data:

1. How much tax does a wage earner pay in a year, in income tax and in consumption tax?
2. Where does the government spend, split the same way as the citizen's tax?
3. How does that spending compare with the OECD average, and what does it deliver
   (PISA 2025, life expectancy, violent deaths)?

The application is written in R (Shiny). The simulator runs on the server in R; the page
(Brasília illustration, typography, four tabs, charts) is a single HTML document embedded
in `app/app.R`.

## Versions of the tax rules

The first versions used 2024 rules. The current version uses 2026 rules: INSS table of
Portaria Interministerial MPS/MF nº 13/2026, IRRF table of 2026 with the reduction of
Lei 15.270/2025, and state ICMS standard rates for 2026. The consumption-tax reform
(CBS 0.9% and IBS 0.1%) is in a test phase in 2026 and is offset against PIS/Cofins, so
it does not change the calculation.
