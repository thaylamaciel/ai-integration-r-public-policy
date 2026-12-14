# Functions to compute the OECD average spending structure (COFOG, share of total
# general-government expenditure) from the OECD National Accounts SDMX API.

OECD_MEMBERS_IN_TABLE11 <- c(
  "AUS", "AUT", "BEL", "CHE", "CHL", "COL", "CZE", "DEU", "DNK", "ESP", "EST", "FIN",
  "FRA", "GBR", "GRC", "HUN", "IRL", "ISL", "ISR", "ITA", "JPN", "KOR", "LTU", "LUX",
  "LVA", "NLD", "NOR", "POL", "PRT", "SVK", "SVN", "SWE", "USA"
)

COFOG_LABELS <- c(
  GF01 = "Administração geral", GF02 = "Defesa", GF03 = "Ordem pública e segurança",
  GF04 = "Assuntos econômicos", GF05 = "Proteção ambiental", GF06 = "Habitação e urbanismo",
  GF07 = "Saúde", GF08 = "Cultura, esporte e lazer", GF09 = "Educação", GF10 = "Proteção social"
)

oecd_table11_url <- function(year) {
  sprintf(paste0(
    "https://sdmx.oecd.org/public/rest/data/",
    "OECD.SDD.NAD,DSD_NASEC10@DF_TABLE11,/A..S13...........",
    "?startPeriod=%d&endPeriod=%d&format=csvfile"), year, year)
}

download_oecd_table11 <- function(year, dest) {
  if (!file.exists(dest)) {
    dir.create(dirname(dest), showWarnings = FALSE, recursive = TRUE)
    old <- options(timeout = 600); on.exit(options(old))
    utils::download.file(oecd_table11_url(year), dest, mode = "wb", quiet = TRUE)
  }
  dest
}

# Average, across OECD members, of each function's share of total expenditure.
# Uses the transaction "OTE" (total expenditure) at the 2-digit COFOG level.
oecd_function_shares <- function(csv_path) {
  d <- utils::read.csv(csv_path, stringsAsFactors = FALSE)
  d <- d[d$TRANSACTION == "OTE" & d$REF_AREA %in% OECD_MEMBERS_IN_TABLE11 &
           !is.na(d$OBS_VALUE), ]
  # one row per country and function: take the first available consolidation (C, P, N)
  d$cons_rank <- match(d$CONSOLIDATION, c("C", "P", "N"))
  d <- d[order(d$REF_AREA, d$EXPENDITURE, d$cons_rank), ]
  d <- d[!duplicated(d[c("REF_AREA", "EXPENDITURE")]), ]
  tot <- d[d$EXPENDITURE == "_T", c("REF_AREA", "OBS_VALUE")]
  names(tot)[2] <- "total"
  fun <- d[grepl("^GF(0[1-9]|10)$", d$EXPENDITURE), ]
  fun <- merge(fun, tot, by = "REF_AREA")
  fun$share <- fun$OBS_VALUE / fun$total * 100
  out <- stats::aggregate(share ~ EXPENDITURE, fun, mean)
  out$countries <- as.integer(table(fun$EXPENDITURE)[out$EXPENDITURE])
  out$label_pt <- COFOG_LABELS[out$EXPENDITURE]
  names(out) <- c("cofog", "oecd_mean_share_pct", "n_countries", "label_pt")
  out$oecd_mean_share_pct <- round(out$oecd_mean_share_pct, 2)
  out
}

# Brazil vs OECD, both as share of total expenditure, at COFOG level.
# In COFOG, interest on public debt belongs to GF01 (general public services).
# The app shows it on its own, so here it is added back to "Administração geral".
BRAZIL_TO_COFOG <- c(
  "Proteção social" = "GF10", "Juros da dívida" = "GF01", "Educação" = "GF09",
  "Saúde" = "GF07", "Ordem pública e segurança" = "GF03", "Assuntos econômicos" = "GF04",
  "Administração geral" = "GF01", "Habitação e urbanismo" = "GF06",
  "Proteção ambiental" = "GF05", "Defesa" = "GF02", "Cultura, esporte e lazer" = "GF08"
)

compare_brazil_oecd <- function(brazil_csv, oecd_shares, brazil_total = 5377521) {
  b <- unique(utils::read.csv(brazil_csv, stringsAsFactors = FALSE)[1:2])
  b$cofog <- BRAZIL_TO_COFOG[b$function_name]
  br <- stats::aggregate(function_total_brl_million ~ cofog, b, sum)
  br$brazil_share_pct <- round(br$function_total_brl_million / brazil_total * 100, 2)
  out <- merge(br, oecd_shares[c("cofog", "label_pt", "oecd_mean_share_pct")], by = "cofog")
  out$gap_pp <- round(out$brazil_share_pct - out$oecd_mean_share_pct, 2)
  out
}
