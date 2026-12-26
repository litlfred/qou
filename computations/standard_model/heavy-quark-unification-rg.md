# Heavy-Quark Yukawa & Georgi–Jarlskog RG Audit (`qou-w6s4`, 85 dps, Zero Fitting)

- **Lean Stage-`T2` module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean`
- **Symbolic Stage-`T2` defects:** `0`
- **Anchor:** `proton` (`q_0 = 1.109978582751380807591669095610...`)
- **Derived scales:** `v_EW(q_0) = 246.2196435986 GeV`, `M_Z(q_0) = 91.0565418184 GeV`, `M_4C(k=7) = sqrt(M_Z M_R) = 2513089.708114 GeV`, `M_R(k=14) = 69359320647.393 GeV`, `Lambda_EWB(q_0) = 2143912667635223. GeV`
- **Self-consistent QOU strong coupling (`0` PDG inputs):** Type-B midpoint `alpha_s(M_Z(q_0)) = 0.11770211` (2L `0.11700726`, 4L `0.11839697`); bare midpoint `0.11627404`
- **Anti-fit policy:** `NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"` across all boundary arms.

## 1. Top Quark (`m_t^(pole)`, Pendleton–Ross / Hill Bernoulli Hypergeometric Focusing)

- Bernoulli contraction residual `|F (u_IR^(1) - u_IR^(2)) - (u_0^(1) - u_0^(2))|`: `3.7453410837537586617e-96`
- UV-to-IR fractional spread compression across `[g_U, 2 g_U]` at `Lambda_EWB`: `4.8082661871092157718x`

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
| `M_R` (`k = 14` desert) | `4.9430679` | `18.17040%` | `1.3123211` | `3.088855%` | `121.16201` | `5.1706899` |
| `Lambda_EWB` (full desert) | `5.5478700` | `32.62897%` | `1.3380641` | `5.111084%` | `139.93068` | `5.9716584` |

The `M_4C`, `M_R` and `Lambda_EWB` rows above are legacy arms: SM-only running from the boundary, no left–right stage (`k in [6, 8]` is F19, `k_R = 14` is F2, both Fit/display).

## 3. Left–Right Stage: b–τ, GJ and the Premise-B Charm Lock at `M_U = Lambda_EWB` (`selected = none`)

Implements P2 as restated in PR #15476: `y_b = y_tau` at `M_U = Lambda_EWB(q_0)`; `G_3221` running `M_U -> M_R(k_R)` with `b = (7/5, -7/3, -7)`, `b_BL = 7`; SM (`N_H = 2`) below; P1 `y_t(M_R(k_R)) = g_U(k_R)`. `k_R` is a free named integer (F2); the bracket is `k_R in {12..16}`, the full admissible table is in the witness. The left–right Yukawa β-functions are not given by QOU: `Y_SM` and `Y_BD` are named conventions. No arm is selected.

### Yukawa convention `Y_SM` — convention (not derived in QOU): SM N_H = 2 Yukawa coefficients continued above M_R; this is what the legacy two-stage top arm does (c_self = 9/2)

| `k_R` | `m_b(m_b)` GeV | GJ arm | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_d(2 GeV)` MeV |
|---:|---:|---|---:|---:|---:|
| `12` | `5.60337` | `GJ_classical_3` | `1.28574` | `140.949` | `6.0151` |
| `12` | `5.60337` | `GJ_minus_q_plus4_qdim3` | `0.72215` | `91.5215` | `9.2637` |
| `12` | `5.60337` | `GJ_minus_q_minus4_qdim3` | `2.39402` | `210.882` | `4.0203` |
| `12` | `5.60337` | `GJ_norm_qdim3` | `1.25888` | `138.925` | `6.1027` |
| `13` | `5.58878` | `GJ_classical_3` | `1.31228` | `140.816` | `6.0094` |
| `13` | `5.58878` | `GJ_minus_q_plus4_qdim3` | `0.73414` | `91.4350` | `9.2549` |
| `13` | `5.58878` | `GJ_minus_q_minus4_qdim3` | `2.44841` | `210.683` | `4.0165` |
| `13` | `5.58878` | `GJ_norm_qdim3` | `1.28474` | `138.794` | `6.0969` |
| `14` (Fit/display, F2) | `5.57506` | `GJ_classical_3` | `1.33738` | `140.700` | `6.0044` |
| `14` (Fit/display, F2) | `5.57506` | `GJ_minus_q_plus4_qdim3` | `0.74549` | `91.3596` | `9.2473` |
| `14` (Fit/display, F2) | `5.57506` | `GJ_minus_q_minus4_qdim3` | `2.49984` | `210.509` | `4.0132` |
| `14` (Fit/display, F2) | `5.57506` | `GJ_norm_qdim3` | `1.30919` | `138.679` | `6.0919` |
| `15` | `5.56227` | `GJ_classical_3` | `1.36111` | `140.602` | `6.0003` |
| `15` | `5.56227` | `GJ_minus_q_plus4_qdim3` | `0.75624` | `91.2964` | `9.2409` |
| `15` | `5.56227` | `GJ_minus_q_minus4_qdim3` | `2.54847` | `210.363` | `4.0105` |
| `15` | `5.56227` | `GJ_norm_qdim3` | `1.33232` | `138.583` | `6.0877` |
| `16` | `5.55050` | `GJ_classical_3` | `1.38357` | `140.525` | `5.9970` |
| `16` | `5.55050` | `GJ_minus_q_plus4_qdim3` | `0.76643` | `91.2464` | `9.2358` |
| `16` | `5.55050` | `GJ_minus_q_minus4_qdim3` | `2.59449` | `210.248` | `4.0083` |
| `16` | `5.55050` | `GJ_norm_qdim3` | `1.35420` | `138.507` | `6.0844` |

### Yukawa convention `Y_BD` — convention (not derived in QOU): one-loop minimal-bidoublet estimate (gamma_QL = gamma_QR = y_t^2, gamma_Phi = 3 y_t^2 common to b, tau, c, SM-type vertex -2 y_t^2 on y_b; A3-rerun section 2, not checked against a reference): sensitivity arm

| `k_R` | `m_b(m_b)` GeV | GJ arm | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_d(2 GeV)` MeV |
|---:|---:|---|---:|---:|---:|
| `12` | `5.64728` | `GJ_classical_3` | `1.29481` | `140.961` | `6.0156` |
| `12` | `5.64728` | `GJ_minus_q_plus4_qdim3` | `0.72637` | `91.5294` | `9.2645` |
| `12` | `5.64728` | `GJ_minus_q_minus4_qdim3` | `2.41240` | `210.900` | `4.0207` |
| `12` | `5.64728` | `GJ_norm_qdim3` | `1.26772` | `138.937` | `6.1032` |
| `13` | `5.62963` | `GJ_classical_3` | `1.32093` | `140.827` | `6.0099` |
| `13` | `5.62963` | `GJ_minus_q_plus4_qdim3` | `0.73816` | `91.4423` | `9.2556` |
| `13` | `5.62963` | `GJ_minus_q_minus4_qdim3` | `2.46594` | `210.699` | `4.0169` |
| `13` | `5.62963` | `GJ_norm_qdim3` | `1.29317` | `138.805` | `6.0974` |
| `14` (Fit/display, F2) | `5.61238` | `GJ_classical_3` | `1.34545` | `140.710` | `6.0049` |
| `14` (Fit/display, F2) | `5.61238` | `GJ_minus_q_plus4_qdim3` | `0.74924` | `91.3663` | `9.2480` |
| `14` (Fit/display, F2) | `5.61238` | `GJ_minus_q_minus4_qdim3` | `2.51621` | `210.524` | `4.0135` |
| `14` (Fit/display, F2) | `5.61238` | `GJ_norm_qdim3` | `1.31707` | `138.689` | `6.0924` |
| `15` | `5.59562` | `GJ_classical_3` | `1.36847` | `140.611` | `6.0007` |
| `15` | `5.59562` | `GJ_minus_q_plus4_qdim3` | `0.75967` | `91.3023` | `9.2415` |
| `15` | `5.59562` | `GJ_minus_q_minus4_qdim3` | `2.56340` | `210.377` | `4.0107` |
| `15` | `5.59562` | `GJ_norm_qdim3` | `1.33950` | `138.592` | `6.0881` |
| `16` | `5.57943` | `GJ_classical_3` | `1.39007` | `140.533` | `5.9973` |
| `16` | `5.57943` | `GJ_minus_q_plus4_qdim3` | `0.76946` | `91.2516` | `9.2363` |
| `16` | `5.57943` | `GJ_minus_q_minus4_qdim3` | `2.60768` | `210.260` | `4.0085` |
| `16` | `5.57943` | `GJ_norm_qdim3` | `1.36054` | `138.515` | `6.0847` |

Comparison values (PDG 2024) are in `comparison_boundary_pdg2024` and the non-gating `comparison_checks_not_gating` block only; they select nothing.
