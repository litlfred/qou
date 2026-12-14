# Heavy-Quark Yukawa & Georgi–Jarlskog RG Audit (`qou-w6s4`, 85 dps, Zero Fitting)

- **Lean Stage-`T2` module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean`
- **Symbolic Stage-`T2` defects:** `0`
- **Anchor:** `proton` (`q_0 = 1.109978582751380807591669095610...`)
- **Derived scales:** `v_EW(q_0) = 246.2196435617 GeV`, `M_Z(q_0) = 91.0565417531 GeV`, `M_4C(k=7) = sqrt(M_Z M_R) = 2513089.706312 GeV`, `M_R(k=14) = 69359320597.657 GeV`, `Lambda_EWB(q_0) = 2143912666026783. GeV`
- **Self-consistent QOU strong coupling (`0` PDG inputs):** Type-B midpoint `alpha_s(M_Z(q_0)) = 0.11770211` (2L `0.11700726`, 4L `0.11839697`); bare midpoint `0.11627404`
- **Anti-fit policy:** `NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"` across all boundary arms.

## 1. Top Quark (`m_t^(pole)`, Pendleton–Ross / Hill Bernoulli Hypergeometric Focusing)

- Bernoulli contraction residual `|F (u_IR^(1) - u_IR^(2)) - (u_0^(1) - u_0^(2))|`: `3.7453410837537586617e-96`
- UV-to-IR fractional spread compression across `[g_U, 2 g_U]` at `Lambda_EWB`: `4.8082661810651813112x`

| UV Boundary Arm (`selected = none`) | `y_t(UV)` | `m_t(m_t)` 1L Yuk (GeV) | `m_t^(pole)` 1L Yuk (GeV) | Rel. vs PDG `172.57(29)` | Pull (`sigma`) |
|---|---:|---:|---:|---:|---:|
| `y_t(M_R) = g_U(q_0)` | `0.53867319` | `163.412537` | `172.513538` | `-0.03271%` | `-0.194` |
| `y_t(M_R) = g_1(M_R)` | `0.52489352` | `161.122757` | `170.116784` | `-1.42157%` | `-8.459` |
| `y_t(M_R) = g_2(M_R)` | `0.56426650` | `167.469297` | `176.759343` | `2.427619%` | `14.446` |
| `y_t(Lambda_EWB) = g_U(q_0)` (desert) | `0.53867319` | `175.530989` | `185.194954` | `7.315845%` | `43.534` |

## 2. Bottom, Charm, Strange, & Down Across Color–Lepton Thresholds (`selected = none`)

| Unification Threshold | `m_b(m_b)` (GeV) | vs PDG `4.183(7)` | `m_c(m_c)` `[3]_q^2` (GeV) | vs PDG `1.2730(46)` | `m_s(2 GeV)` (MeV) | `m_d(2 GeV)` (MeV) |
|---|---:|---:|---:|---:|---:|---:|
| `M_4C` (`k = 6`, 3-hop) | `3.9465305` | `-5.65310%` | `1.2690154` | `-0.31300%` | `91.471585` | `3.9036261` |
| `M_4C = sqrt(M_Z M_R)` (`k = 7`) | `4.0965614` | `-2.06642%` | `1.2757093` | `0.212835%` | `95.840569` | `4.0900761` |
| `M_4C` (`k = 8`, 4-hop) | `4.2378355` | `1.310914%` | `1.2819463` | `0.702780%` | `99.988240` | `4.2670814` |
| `M_R` (`k = 14` desert) | `4.9430679` | `18.17040%` | `1.3123211` | `3.088854%` | `121.16201` | `5.1706899` |
| `Lambda_EWB` (full desert) | `5.5478700` | `32.62897%` | `1.3380641` | `5.111084%` | `139.93068` | `5.9716584` |
