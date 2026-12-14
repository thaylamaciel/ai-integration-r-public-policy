# Tests for the tax simulator in app/app.R. Run from the repository root:
#   Rscript tests/test_calculations.R
# Loads the functions from app.R without starting the Shiny server.
src <- readLines("app/app.R", warn = FALSE)
src <- src[!grepl("^shinyApp\\(", src)]
suppressMessages(library(shiny))
eval(parse(text = src))

ok <- function(cond, msg) { if (!isTRUE(cond)) stop("FAIL: ", msg, call. = FALSE); cat("ok  ", msg, "\n") }
near <- function(a, b, tol = 0.01) abs(a - b) <= tol

# 1. INSS 2026 (Portaria Interministerial MPS/MF nº 13/2026): progressive, capped at the ceiling.
ok(near(calc_inss(1621), 121.575), "INSS on first bracket edge = 7.5% of 1621")
ok(near(calc_inss(8475.55), calc_inss(20000)), "INSS is capped at the contribution ceiling")

# 2. Lei 15.270/2025 reduction: example published by the Receita Federal (salary R$ 6,000).
r <- calcular(6000, 3000, "DF")
ok(near(r$red, 978.62 - 0.133145 * 6000, 0.005), "IRRF reduction for R$ 6,000 matches the Receita example (179.75)")
ok(near(r$red, 179.75, 0.01), "reduction rounds to R$ 179.75")

# 3. Salary up to R$ 5,000 with no net income tax after the reduction.
ok(calcular(3000, 1000, "SP")$ir == 0 || near(calcular(3000, 1000, "SP")$irt - calcular(3000, 1000, "SP")$red, 0),
   "income tax is zero for R$ 3,000")

# 4. Above R$ 7,350 there is no reduction.
ok(calcular(8000, 2000, "SP")$red == 0, "no reduction above R$ 7,350")

# 5. Consistency: monthly total is the sum of its parts.
r <- calcular(6000, 3000, "DF")
ok(near(r$mes, r$inss + (r$irt - r$red) + r$icms + r$pis), "monthly total = INSS + IR + ICMS + PIS/Cofins")
cat("all tests passed\n")
