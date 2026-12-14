"""Gera a ilustração de Brasília (SVG) usada no topo da página e no app Shiny."""
import math, random

random.seed(7)
W, H = 1600, 900
VERDE, OCRE, AZUL, TERRA, CREME, ARDOSIA = "#6E8B63", "#D4A548", "#5F7F9C", "#C27758", "#E8DDC6", "#A9B7BE"
o = []
a = o.append

a(f'<svg class="scene-svg" viewBox="0 0 {W} {H}" preserveAspectRatio="xMidYMax slice" xmlns="http://www.w3.org/2000/svg" aria-hidden="true">')
a('<defs>'
  '<linearGradient id="ceu" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#B9C6C8"/><stop offset=".62" stop-color="#E4DAC5"/><stop offset="1" stop-color="#E9DFCB"/></linearGradient>'
  '<pattern id="pontos" width="7" height="7" patternUnits="userSpaceOnUse"><circle cx="2" cy="2" r="1.1" fill="#2A2620" fill-opacity=".22"/></pattern>'
  '<filter id="grao"><feTurbulence type="fractalNoise" baseFrequency=".85" numOctaves="2" stitchTiles="stitch"/>'
  '<feColorMatrix values="0 0 0 0 .16  0 0 0 0 .14  0 0 0 0 .11  0 0 0 .09 0"/></filter>'
  '</defs>')
a(f'<rect width="{W}" height="{H}" fill="url(#ceu)"/>')
a(f'<circle cx="1270" cy="290" r="150" fill="{OCRE}" fill-opacity=".35"/>')

# Painel geométrico (quartos de círculo, meias-luas), lado direito
cores = [VERDE, OCRE, AZUL, TERRA, CREME, ARDOSIA]
S = 110
for col in range(4):
    for row in range(6):
        x, y = 1170 + col * S, 250 + row * S
        if (col == 0 and row < 2) or (col == 1 and row == 0):
            continue
        bg, fg = random.sample(cores, 2)
        a(f'<rect x="{x}" y="{y}" width="{S}" height="{S}" fill="{bg}" fill-opacity=".9"/>')
        k = random.randint(0, 4)
        if k == 0:
            a(f'<path d="M{x} {y+S} A{S} {S} 0 0 1 {x+S} {y} L{x+S} {y+S} Z" fill="{fg}" fill-opacity=".92"/>')
        elif k == 1:
            a(f'<path d="M{x} {y+S} A{S/2} {S/2} 0 0 1 {x+S} {y+S} Z" fill="{fg}" fill-opacity=".92"/>')
        elif k == 2:
            a(f'<path d="M{x} {y} A{S} {S} 0 0 0 {x+S} {y+S} L{x} {y+S} Z" fill="{fg}" fill-opacity=".92"/>')
        elif k == 3:
            a(f'<circle cx="{x+S/2}" cy="{y+S/2}" r="{S/2-4}" fill="{fg}" fill-opacity=".92"/>')
a('<rect x="1170" y="250" width="440" height="660" fill="url(#pontos)" opacity=".55"/>')

# Cidade distante
x = 0
while x < 1160:
    w = random.randint(14, 40); h = random.randint(8, 34)
    a(f'<rect x="{x}" y="{596-h}" width="{w}" height="{h}" fill="#A7B0AE"/>')
    x += w + random.randint(2, 14)

# Lago Paranoá e Ponte JK
a('<rect x="0" y="588" width="760" height="22" fill="#9DB2B5"/>')
a('<line x1="90" y1="596" x2="600" y2="596" stroke="#EFEAE0" stroke-width="4"/>')
for cx in (180, 330, 480):
    a(f'<path d="M{cx-80} 596 Q{cx} 500 {cx+80} 596" fill="none" stroke="#F1ECE2" stroke-width="5"/>')

# Chão e Esplanada
a(f'<rect x="0" y="606" width="{W}" height="{H-606}" fill="#97A274"/>')
a('<polygon points="610,618 1080,618 1380,900 300,900" fill="#A9B283"/>')
a('<polygon points="0,900 0,780 420,640 470,650 120,900" fill="#CFC8B8"/>')
a('<polygon points="1600,900 1600,790 1150,640 1110,650 1470,900" fill="#CFC8B8"/>')

# Ministérios
for i in range(6):
    t = i / 6
    for side in (-1, 1):
        bx = 845 + side * (250 + t * 330)
        by = 630 + t * 210
        bw, bh = 130 + t * 160, 12 + t * 18
        a(f'<rect x="{bx-bw/2:.0f}" y="{by:.0f}" width="{bw:.0f}" height="{bh:.0f}" fill="#E4DCCB"/>')
        a(f'<rect x="{bx-bw/2:.0f}" y="{by+bh:.0f}" width="{bw:.0f}" height="{bh*.45:.0f}" fill="#7E8964"/>')

# Congresso Nacional
a('<rect x="560" y="598" width="570" height="16" fill="#ECE5D6"/><rect x="560" y="614" width="570" height="6" fill="#77815E"/>')
a('<path d="M640 598 A62 42 0 0 1 764 598 Z" fill="#EFE9DC"/><path d="M702 557 A62 42 0 0 1 764 598 L702 598 Z" fill="#DAD2C2"/>')
a('<path d="M900 572 Q990 628 1080 572 Z" fill="#DCD3C2"/><ellipse cx="990" cy="572" rx="90" ry="8" fill="#EEE8DB"/>')
for tx in (800, 852):
    a(f'<rect x="{tx}" y="300" width="36" height="298" fill="#DED6C6"/><rect x="{tx+36}" y="300" width="10" height="298" fill="#B8AE9B"/>')
    for yy in range(306, 596, 9):
        a(f'<line x1="{tx}" y1="{yy}" x2="{tx+36}" y2="{yy}" stroke="#CBC1AE" stroke-width="1"/>')
a('<rect x="846" y="372" width="6" height="14" fill="#C9BFAC"/>')
# Bandeira discreta
a('<line x1="590" y1="598" x2="590" y2="520" stroke="#5B574E" stroke-width="2"/>')
a('<rect x="591" y="521" width="34" height="23" fill="#5E7F59"/><polygon points="608,524 622,532.5 608,541 594,532.5" fill="#D4A548"/><circle cx="608" cy="532.5" r="5" fill="#4E6A87"/>')

# Catedral
cx = 1250
a(f'<ellipse cx="{cx}" cy="642" rx="66" ry="10" fill="#B9BCA6"/>')
for k in range(18):
    t = math.pi * k / 17
    c = math.cos(t)
    bx, wx, tx = cx + 60 * c, cx + 22 * c, cx + 46 * c
    shade = "#EFEAE0" if abs(c) < .75 else "#D8D2C4"
    a(f'<path d="M{bx:.1f} 642 Q{wx:.1f} 596 {tx:.1f} 528" fill="none" stroke="{shade}" stroke-width="5" stroke-linecap="round"/>')
a(f'<line x1="{cx}" y1="532" x2="{cx}" y2="496" stroke="#EFEAE0" stroke-width="3"/><line x1="{cx-9}" y1="506" x2="{cx+9}" y2="506" stroke="#EFEAE0" stroke-width="3"/>')

# Árvores e ipês
for _ in range(70):
    tx = random.choice([random.randint(0, 520), random.randint(1150, 1600)])
    ty = random.randint(650, 890)
    r = 8 + (ty - 640) / 18 + random.random() * 6
    c = random.choice(["#56704D", "#64805A", "#56704D", "#4C6545", "#C98E86", "#D4A548"])
    a(f'<circle cx="{tx}" cy="{ty}" r="{r:.1f}" fill="{c}"/>')
a(f'<rect width="{W}" height="{H}" filter="url(#grao)"/>')
a('</svg>')

open(__import__("sys").argv[1], "w", encoding="utf-8").write("".join(o))
