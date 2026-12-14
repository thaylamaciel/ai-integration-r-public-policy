# =============================================================================
# Observatório do Dinheiro Público — app Shiny
#
# Rodar:  install.packages("shiny")   (só uma vez)
#         shiny::runApp("app.R")
#
# A página (arte de Brasília, fontes, cores, abas e gráficos) é a mesma do
# artefato publicado e está guardada em PAGINA, no fim deste arquivo.
# O cálculo do simulador é feito aqui no R: a página envia salário, consumo
# e estado (input$sim) e o R devolve o extrato (mensagem "sim").
#
# Fontes oficiais:
# - Tesouro Nacional, Boletim COFOG 2024 (dez/2025) e Carga Tributária Bruta 2024
# - INSS 2026 (Portaria Interministerial MPS/MF nº 13/2026) e IRRF 2026 com a redução da Lei 15.270/2025 (Receita Federal)
# - ICMS: alíquota padrão (modal) da legislação de cada estado, vigente em 2026
# - CBS e IBS (reforma do consumo) são só teste em 2026 e compensam o PIS/Cofins: não mudam o cálculo
# - Gastos: último COFOG oficial do Tesouro (2024, publicado em dez/2025)
# - PIS/Cofins não cumulativo 9,25% (Leis 10.637/2002 e 10.833/2003), base sem ICMS (STF, Tema 69)
# - Comparações: OCDE (National Accounts Table 11, PISA 2025, Education e Health at a Glance 2025)
# =============================================================================

library(shiny)

ICMS <- c(AC = 19, AL = 20.5, AP = 18, AM = 20, BA = 20.5, CE = 20, DF = 20, ES = 17,
          GO = 19, MA = 23, MT = 17, MS = 17, MG = 18, PA = 19, PB = 20, PR = 19.5,
          PE = 20.5, PI = 22.5, RJ = 22, RN = 20, RS = 17, RO = 19.5, RR = 20, SC = 17,
          SP = 18, SE = 19, TO = 20)  # alíquota padrão em 2026
PISCOFINS <- 9.25

calc_inss <- function(s) {  # tabela 2026, progressiva
  lim <- c(1621.00, 2902.84, 4354.27, 8475.55)
  aliq <- c(0.075, 0.09, 0.12, 0.14)
  sum(pmax(0, pmin(s, lim) - c(0, head(lim, -1))) * aliq)
}

calc_irrf <- function(s, inss) {  # tabela 2026 e redução da Lei 15.270/2025
  base <- max(0, s - max(inss, 607.20))  # deduções ou desconto simplificado
  lim <- c(2428.80, 2826.65, 3751.05, 4664.68, Inf)
  aliq <- c(0, 0.075, 0.15, 0.225, 0.275)
  ded <- c(0, 182.16, 394.16, 675.49, 908.73)
  i <- which(base <= lim)[1]
  imposto <- max(0, base * aliq[i] - ded[i])
  # a redução usa o rendimento bruto e nunca passa do imposto da tabela
  red <- if (s <= 5000) min(imposto, 312.89)
         else if (s <= 7350) min(imposto, max(0, 978.62 - 0.133145 * s))
         else 0
  list(tabela = imposto, redutor = red)
}

calcular <- function(s, c, uf) {
  s <- min(30000, max(0, as.numeric(s)))
  c <- min(s, max(0, as.numeric(c)))           # consumo não passa do salário
  uf <- if (uf %in% names(ICMS)) uf else "DF"
  inss <- calc_inss(s)
  ir <- calc_irrf(s, inss)
  ir_final <- ir$tabela - ir$redutor
  icms_r <- ICMS[[uf]] / 100
  icms <- c * icms_r
  pis <- c * (1 - icms_r) * PISCOFINS / 100
  renda <- (inss + ir_final) * 13              # inclui 13º salário
  cons <- (icms + pis) * 12
  list(inss = inss, irt = ir$tabela, red = ir$redutor, icms = icms, pis = pis,
       mes = inss + ir_final + icms + pis,
       renda = renda, cons = cons, ano = renda + cons,
       bruto = s * 13, liquido = s - inss - ir_final,
       icmsR = ICMS[[uf]],
       carga = if (c > 0) (icms + pis) / c * 100 else (icms_r + (1 - icms_r) * PISCOFINS / 100) * 100)
}

server <- function(input, output, session) {
  observeEvent(input$sim, {
    p <- input$sim
    session$sendCustomMessage("sim", calcular(p$s, p$c, p$uf))
  })
}

ui <- function(req) {
  tagList(
    tags$head(tags$meta(name = "viewport", content = "width=device-width, initial-scale=1, viewport-fit=cover")),
    HTML(PAGINA)
  )
}

# ---------------------------------------------------------------------------
# Página (HTML, CSS, arte de Brasília e gráficos)
# ---------------------------------------------------------------------------
PAGINA <- paste(c(
{{LINES}}
), collapse = "\n")

shinyApp(ui = ui, server = server)
