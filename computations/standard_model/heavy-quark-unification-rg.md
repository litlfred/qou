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

The `M_4C`, `M_R` and `Lambda_EWB` rows above are legacy arms: SM-only running from the boundary, no left–right stage (`k in [6, 8]` is F19, `k_R = 14` is F2, both Fit/display). Sections 1–2 are a legacy display at the retired `alpha_s` threshold seeds `(3/4, 12/5) m_tau(q_0)`, kept for downstream consumers of this witness.

## 2b. Self-Consistent `alpha_s` Thresholds (owner card 2026-12-26, `selected = none`)

Each arm's `alpha_s(M_Z(q_0))` uses that arm's own `m_c(m_c)`, `m_b(m_b)` as heavy-flavour thresholds: the fixed point of `G(alpha) = alpha_up(m_c(alpha), m_b(alpha))`, residual `<= 1e-12`, sampled `|G'|` recorded per arm. Legacy arms, bracket over the five boundary scales:

| sector | `c_10` | fixed points | `alpha_s(M_Z)*` | max `abs(G')` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV |
|---|---|---:|---|---:|---|---|---|
| `type_b_alpha_s_mid__type_b_leptons__NH2` | `c10_eq_qDim3_sq` | 5/5 | `[0.11718, 0.11805]` | `0.0749` | `[3.956, 5.526]` | `[1.274, 1.329]` | `[91.87, 138.9]` |
| `type_b_alpha_s_mid__type_b_leptons__NH2` | `c10_eq_classical_9` | 5/5 | `[0.11727, 0.11814]` | `0.0768` | `[3.959, 5.530]` | `[1.249, 1.302]` | `[91.98, 139.1]` |
| `type_b_alpha_s_mid__type_b_leptons__NH2` | `c10_eq_qOctet_qDim3_sq_minus_1` | 5/5 | `[0.11754, 0.11842]` | `0.0829` | `[3.967, 5.541]` | `[1.179, 1.228]` | `[92.30, 139.6]` |
| `type_b_alpha_s_mid__type_b_leptons__NH2` | `c10_eq_bare_qDim3_single` | 0/5 | no admissible fixed point | – | – | – | – |
| `bare_alpha_s_mid__bare_leptons__NH2` | `c10_eq_qDim3_sq` | 5/5 | `[0.11586, 0.11670]` | `0.0706` | `[3.918, 5.472]` | `[1.252, 1.307]` | `[90.35, 136.4]` |
| `bare_alpha_s_mid__bare_leptons__NH2` | `c10_eq_classical_9` | 5/5 | `[0.11594, 0.11679]` | `0.0724` | `[3.920, 5.475]` | `[1.227, 1.280]` | `[90.44, 136.5]` |
| `bare_alpha_s_mid__bare_leptons__NH2` | `c10_eq_qOctet_qDim3_sq_minus_1` | 5/5 | `[0.11620, 0.11705]` | `0.0780` | `[3.928, 5.486]` | `[1.157, 1.206]` | `[90.74, 137.0]` |
| `bare_alpha_s_mid__bare_leptons__NH2` | `c10_eq_bare_qDim3_single` | 0/5 | no admissible fixed point | – | – | – | – |
| `type_b_alpha_s_mid__type_b_leptons__NH1` | `c10_eq_qDim3_sq` | 5/5 | `[0.11693, 0.11794]` | `0.0747` | `[4.179, 6.298]` | `[1.274, 1.328]` | `[91.79, 138.7]` |
| `type_b_alpha_s_mid__type_b_leptons__NH1` | `c10_eq_classical_9` | 5/5 | `[0.11702, 0.11803]` | `0.0766` | `[4.182, 6.302]` | `[1.249, 1.302]` | `[91.90, 138.8]` |
| `type_b_alpha_s_mid__type_b_leptons__NH1` | `c10_eq_qOctet_qDim3_sq_minus_1` | 5/5 | `[0.11728, 0.11830]` | `0.0827` | `[4.190, 6.314]` | `[1.179, 1.227]` | `[92.21, 139.4]` |
| `type_b_alpha_s_mid__type_b_leptons__NH1` | `c10_eq_bare_qDim3_single` | 0/5 | no admissible fixed point | – | – | – | – |

## 3. Left–Right Bidoublet Stage: b–τ, GJ and the Premise-B Charm Lock at `M_U = Lambda_EWB` (`selected = none`)

Implements P2 as restated in PR #15476: `y_b = y_tau` at `M_U = Lambda_EWB(q_0)`; `G_3221` running `M_U -> M_R(k_R)`; P1 `y_t(M_R(k_R)) = g_U(k_R)`. Left–right Yukawa betas derived from QOU content (complex bidoublet, chi doublets, `s = 0`, `y_nu = 0`): `(c_self, c_btau, c_ct) = (5, 4, 2)` plus the strange mixing term `6 X y_t^2`. The conventions `Y_SM`, `Y_BD` are dropped. Matching below `M_R`: BD-1 (one doublet light, `N_H = 1`) and BD-III (both light, type III). Gauge content: chi doublets `(1,1,0)` and Delta triplets `(1,0,1)` at `f = 0`. Every row is at its own `alpha_s` threshold fixed point. `m_d` is incomplete (omits the `y_u` term). Open choices are listed in the witness. No arm is selected.

### `BD1_one_doublet_light__chi_doublets_1_1_0`

BD-1: one bidoublet doublet light (D_2 heavy at M_R); SM N_H = 1 below M_R, Yukawa (9/2, -3/2, 3/2), gauge b = (41/10, -19/6, -7); no strange mixing term below M_R; gauge content (N_Phi, N_chi, N_Delta) = (1, 1, 0): chi_L + chi_R doublets, the content the bidoublet betas assume (folio F6 reading; Lean F6MinimalFundamentalBreakingPremise is a named premise; F6 open).

| `k_R` | GJ arm | `alpha_s(M_Z)*` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_t^pole` GeV |
|---:|---|---:|---:|---:|---:|---:|
| `12` | `GJ_classical_3` | `0.11732` | `5.7565` | `1.2655` | `137.59` | `162.955` |
| `12` | `GJ_minus_q_plus4_qdim3` | `0.12003` | `5.8758` | `0.7524` (edge) | `93.477` | `164.215` |
| `12` | `GJ_minus_q_minus4_qdim3` | `0.11516` | `5.6622` | `2.3097` | `197.92` | `161.938` |
| `12` | `GJ_norm_qdim3` | `0.11741` | `5.7604` | `1.2405` | `135.82` | `162.997` |
| `13` | `GJ_classical_3` | `0.11721` | `5.8102` | `1.2916` | `137.44` | `166.489` |
| `13` | `GJ_minus_q_plus4_qdim3` | `0.11994` | `5.9313` | `0.7639` (edge) | `93.363` | `167.792` |
| `13` | `GJ_minus_q_minus4_qdim3` | `0.11507` | `5.7162` | `2.3640` | `197.91` | `165.457` |
| `13` | `GJ_norm_qdim3` | `0.11730` | `5.8141` | `1.2659` | `135.67` | `166.532` |
| `14` (Fit/display, F2) | `GJ_classical_3` | `0.11711` | `5.8704` | `1.3163` | `137.36` | `169.779` |
| `14` (Fit/display, F2) | `GJ_minus_q_plus4_qdim3` | `0.11985` | `5.9932` | `0.7747` (edge) | `93.275` | `171.117` |
| `14` (Fit/display, F2) | `GJ_minus_q_minus4_qdim3` | `0.11499` | `5.7766` | `2.4154` | `197.99` | `168.734` |
| `14` (Fit/display, F2) | `GJ_norm_qdim3` | `0.11720` | `5.8743` | `1.2900` | `135.58` | `169.822` |
| `15` | `GJ_classical_3` | `0.11701` | `5.9372` | `1.3397` | `137.34` | `172.845` |
| `15` | `GJ_minus_q_plus4_qdim3` | `0.11976` | `6.0616` | `0.7849` (edge) | `93.213` | `174.212` |
| `15` | `GJ_minus_q_minus4_qdim3` | `0.11491` | `5.8434` | `2.4640` | `198.18` | `171.790` |
| `15` | `GJ_norm_qdim3` | `0.11710` | `5.9411` | `1.3127` | `135.56` | `172.888` |
| `16` | `GJ_classical_3` | `0.11692` | `6.0108` | `1.3618` | `137.37` | `175.704` |
| `16` | `GJ_minus_q_plus4_qdim3` | `0.11967` | `6.1367` | `0.7946` (edge) | `93.181` | `177.096` |
| `16` | `GJ_minus_q_minus4_qdim3` | `0.11483` | `5.9169` | `2.5099` | `198.47` | `174.641` |
| `16` | `GJ_norm_qdim3` | `0.11700` | `6.0148` | `1.3343` | `135.59` | `175.748` |

### `BD1_one_doublet_light__delta_triplets_1_0_1_f_zero`

BD-1: one bidoublet doublet light (D_2 heavy at M_R); SM N_H = 1 below M_R, Yukawa (9/2, -3/2, 3/2), gauge b = (41/10, -19/6, -7); no strange mixing term below M_R; gauge content (1, 0, 1): Delta_L + Delta_R triplets (the earlier producer slopes) with Majorana couplings f_L = f_R = 0 named; general f is open.

| `k_R` | GJ arm | `alpha_s(M_Z)*` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_t^pole` GeV |
|---:|---|---:|---:|---:|---:|---:|
| `12` | `GJ_classical_3` | `0.11726` | `5.7555` | `1.2844` | `137.46` | `165.475` |
| `12` | `GJ_minus_q_plus4_qdim3` | `0.11998` | `5.8757` | `0.7607` (edge) | `93.440` | `166.752` |
| `12` | `GJ_minus_q_minus4_qdim3` | `0.11511` | `5.6620` | `2.3494` | `197.70` | `164.459` |
| `12` | `GJ_norm_qdim3` | `0.11735` | `5.7595` | `1.2590` | `135.69` | `165.517` |
| `13` | `GJ_classical_3` | `0.11715` | `5.8118` | `1.3087` | `137.34` | `168.719` |
| `13` | `GJ_minus_q_plus4_qdim3` | `0.11989` | `5.9336` | `0.7713` (edge) | `93.333` | `170.035` |
| `13` | `GJ_minus_q_minus4_qdim3` | `0.11503` | `5.7184` | `2.3998` | `197.73` | `167.688` |
| `13` | `GJ_norm_qdim3` | `0.11724` | `5.8157` | `1.2826` | `135.57` | `168.762` |
| `14` (Fit/display, F2) | `GJ_classical_3` | `0.11706` | `5.8741` | `1.3315` | `137.28` | `171.719` |
| `14` (Fit/display, F2) | `GJ_minus_q_plus4_qdim3` | `0.11981` | `5.9974` | `0.7813` (edge) | `93.252` | `173.066` |
| `14` (Fit/display, F2) | `GJ_minus_q_minus4_qdim3` | `0.11495` | `5.7808` | `2.4471` | `197.86` | `170.675` |
| `14` (Fit/display, F2) | `GJ_norm_qdim3` | `0.11715` | `5.8780` | `1.3047` | `135.51` | `171.762` |
| `15` | `GJ_classical_3` | `0.11697` | `5.9426` | `1.3528` | `137.28` | `174.495` |
| `15` | `GJ_minus_q_plus4_qdim3` | `0.11972` | `6.0673` | `0.7906` (edge) | `93.197` | `175.869` |
| `15` | `GJ_minus_q_minus4_qdim3` | `0.11488` | `5.8492` | `2.4914` | `198.09` | `173.441` |
| `15` | `GJ_norm_qdim3` | `0.11705` | `5.9465` | `1.3255` | `135.51` | `174.538` |
| `16` | `GJ_classical_3` | `0.11688` | `6.0174` | `1.3728` | `137.34` | `177.068` |
| `16` | `GJ_minus_q_plus4_qdim3` | `0.11964` | `6.1435` | `0.7994` (edge) | `93.172` | `178.464` |
| `16` | `GJ_minus_q_minus4_qdim3` | `0.11481` | `5.9237` | `2.5330` | `198.41` | `176.006` |
| `16` | `GJ_norm_qdim3` | `0.11697` | `6.0213` | `1.3450` | `135.56` | `177.112` |

### `BD3_both_doublets_light__chi_doublets_1_1_0`

BD-III: both bidoublet doublets light; type-III two-doublet model below M_R with the same Yukawa part (5, 4, 2) and strange term, gauge b = (21/5, -3, -7); gauge content (N_Phi, N_chi, N_Delta) = (1, 1, 0): chi_L + chi_R doublets, the content the bidoublet betas assume (folio F6 reading; Lean F6MinimalFundamentalBreakingPremise is a named premise; F6 open).

| `k_R` | GJ arm | `alpha_s(M_Z)*` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_t^pole` GeV |
|---:|---|---:|---:|---:|---:|---:|
| `12` | `GJ_classical_3` | `0.11773` | `4.6310` | `1.2739` | `131.39` | `160.727` |
| `12` | `GJ_minus_q_plus4_qdim3` | `0.12047` | `4.7291` | `0.7564` (edge) | `90.871` | `161.971` |
| `12` | `GJ_minus_q_minus4_qdim3` | `0.11555` | `4.5543` | `2.3268` | `184.22` | `159.728` |
| `12` | `GJ_norm_qdim3` | `0.11782` | `4.6342` | `1.2487` | `129.80` | `160.768` |
| `13` | `GJ_classical_3` | `0.11767` | `4.5602` | `1.3014` | `130.58` | `164.002` |
| `13` | `GJ_minus_q_plus4_qdim3` | `0.12043` | `4.6575` | `0.7685` (edge) | `90.475` | `165.287` |
| `13` | `GJ_minus_q_minus4_qdim3` | `0.11551` | `4.4855` | `2.3839` | `182.73` | `162.990` |
| `13` | `GJ_norm_qdim3` | `0.11775` | `4.5634` | `1.2755` | `129.01` | `164.044` |
| `14` (Fit/display, F2) | `GJ_classical_3` | `0.11761` | `4.4926` | `1.3276` | `129.83` | `167.034` |
| `14` (Fit/display, F2) | `GJ_minus_q_plus4_qdim3` | `0.12038` | `4.5890` | `0.7800` (edge) | `90.100` | `168.351` |
| `14` (Fit/display, F2) | `GJ_minus_q_minus4_qdim3` | `0.11547` | `4.4198` | `2.4382` | `181.31` | `166.011` |
| `14` (Fit/display, F2) | `GJ_norm_qdim3` | `0.11770` | `4.4957` | `1.3010` | `128.26` | `167.076` |
| `15` | `GJ_classical_3` | `0.11755` | `4.4284` | `1.3526` | `129.12` | `169.843` |
| `15` | `GJ_minus_q_plus4_qdim3` | `0.12034` | `4.5237` | `0.7909` (edge) | `89.747` | `171.188` |
| `15` | `GJ_minus_q_minus4_qdim3` | `0.11544` | `4.3572` | `2.4900` | `179.97` | `168.811` |
| `15` | `GJ_norm_qdim3` | `0.11764` | `4.4313` | `1.3253` | `127.57` | `169.885` |
| `16` | `GJ_classical_3` | `0.11751` | `4.3674` | `1.3764` | `128.46` | `172.449` |
| `16` | `GJ_minus_q_plus4_qdim3` | `0.12030` | `4.4616` | `0.8013` (edge) | `89.420` | `173.816` |
| `16` | `GJ_minus_q_minus4_qdim3` | `0.11541` | `4.2978` | `2.5394` | `178.71` | `171.411` |
| `16` | `GJ_norm_qdim3` | `0.11759` | `4.3703` | `1.3485` | `126.92` | `172.492` |

### `BD3_both_doublets_light__delta_triplets_1_0_1_f_zero`

BD-III: both bidoublet doublets light; type-III two-doublet model below M_R with the same Yukawa part (5, 4, 2) and strange term, gauge b = (21/5, -3, -7); gauge content (1, 0, 1): Delta_L + Delta_R triplets (the earlier producer slopes) with Majorana couplings f_L = f_R = 0 named; general f is open.

| `k_R` | GJ arm | `alpha_s(M_Z)*` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_t^pole` GeV |
|---:|---|---:|---:|---:|---:|---:|
| `12` | `GJ_classical_3` | `0.11768` | `4.5901` | `1.2935` | `131.04` | `163.139` |
| `12` | `GJ_minus_q_plus4_qdim3` | `0.12043` | `4.6880` | `0.7649` (edge) | `90.740` | `164.399` |
| `12` | `GJ_minus_q_minus4_qdim3` | `0.11552` | `4.5145` | `2.3676` | `183.50` | `162.142` |
| `12` | `GJ_norm_qdim3` | `0.11777` | `4.5932` | `1.2678` | `129.46` | `163.180` |
| `13` | `GJ_classical_3` | `0.11762` | `4.5226` | `1.3191` | `130.27` | `166.129` |
| `13` | `GJ_minus_q_plus4_qdim3` | `0.12039` | `4.6197` | `0.7762` (edge) | `90.353` | `167.425` |
| `13` | `GJ_minus_q_minus4_qdim3` | `0.11548` | `4.4489` | `2.4209` | `182.06` | `165.118` |
| `13` | `GJ_norm_qdim3` | `0.11771` | `4.5257` | `1.2928` | `128.70` | `166.170` |
| `14` (Fit/display, F2) | `GJ_classical_3` | `0.11757` | `4.4589` | `1.3434` | `129.55` | `168.876` |
| `14` (Fit/display, F2) | `GJ_minus_q_plus4_qdim3` | `0.12035` | `4.5549` | `0.7869` (edge) | `89.990` | `170.202` |
| `14` (Fit/display, F2) | `GJ_minus_q_minus4_qdim3` | `0.11545` | `4.3868` | `2.4712` | `180.72` | `167.855` |
| `14` (Fit/display, F2) | `GJ_norm_qdim3` | `0.11766` | `4.4619` | `1.3164` | `127.99` | `168.918` |
| `15` | `GJ_classical_3` | `0.11752` | `4.3987` | `1.3663` | `128.87` | `171.405` |
| `15` | `GJ_minus_q_plus4_qdim3` | `0.12031` | `4.4937` | `0.7969` (edge) | `89.651` | `172.756` |
| `15` | `GJ_minus_q_minus4_qdim3` | `0.11542` | `4.3283` | `2.5187` | `179.45` | `170.375` |
| `15` | `GJ_norm_qdim3` | `0.11761` | `4.4017` | `1.3387` | `127.33` | `171.448` |
| `16` | `GJ_classical_3` | `0.11748` | `4.3423` | `1.3880` | `128.25` | `173.736` |
| `16` | `GJ_minus_q_plus4_qdim3` | `0.12028` | `4.4361` | `0.8064` (edge) | `89.339` | `175.107` |
| `16` | `GJ_minus_q_minus4_qdim3` | `0.11539` | `4.2733` | `2.5636` | `178.27` | `172.700` |
| `16` | `GJ_norm_qdim3` | `0.11757` | `4.3451` | `1.3598` | `126.73` | `173.779` |

Comparison values (PDG 2024) are in `comparison_boundary_pdg2024` and the non-gating `comparison_checks_not_gating` block only; they select nothing.
