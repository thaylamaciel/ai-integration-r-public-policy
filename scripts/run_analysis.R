#!/usr/bin/env Rscript
# Reproduces the OECD average spending structure used by the app and draws the
# Brazil vs OECD comparison. Run from the repository root:
#   Rscript scripts/run_analysis.R
source("R/oecd_comparison.R")

year <- 2024
raw  <- download_oecd_table11(year, "data/raw/oecd_table11_2024.csv")
oecd <- oecd_function_shares(raw)
dir.create("data/processed", showWarnings = FALSE, recursive = TRUE)
utils::write.csv(oecd, "data/processed/oecd_cofog_2024_shares.csv", row.names = FALSE)
print(oecd[order(-oecd$oecd_mean_share_pct), ], row.names = FALSE)

# Brazil (Tesouro Nacional, COFOG 2024) vs OECD average.
cmp <- compare_brazil_oecd("data/processed/brazil_cofog_2024.csv", oecd)
cmp <- cmp[order(cmp$brazil_share_pct), ]
print(cmp[c("label_pt", "brazil_share_pct", "oecd_mean_share_pct", "gap_pp")], row.names = FALSE)

dir.create("outputs/figures", showWarnings = FALSE, recursive = TRUE)
png("outputs/figures/brazil_vs_oecd_function_2024.png", width = 1400, height = 900, res = 150)
par(mar = c(4, 14, 3, 1))
barplot(rbind(cmp$brazil_share_pct, cmp$oecd_mean_share_pct), beside = TRUE, horiz = TRUE,
        names.arg = cmp$label_pt, las = 1, col = c("#4F6F52", "#C99A3E"), border = NA,
        xlab = "% of total general-government expenditure, 2024",
        main = "Brazil vs OECD average: spending by function (COFOG)")
legend("bottomright", c("Brazil (Tesouro Nacional)", "OECD average (National Accounts)"),
       fill = c("#4F6F52", "#C99A3E"), bty = "n")
dev.off()
utils::write.csv(cmp[c("label_pt", "cofog", "brazil_share_pct", "oecd_mean_share_pct", "gap_pp")],
                 "outputs/brazil_vs_oecd_function_2024.csv", row.names = FALSE)
cat("done\n")
