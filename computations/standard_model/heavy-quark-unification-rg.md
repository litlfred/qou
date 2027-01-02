# Heavy-Quark Yukawa & Georgi–Jarlskog RG Audit (`qou-w6s4`, 85 dps, Zero Fitting)

- **Lean Stage-`T2` module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/HeavyQuarkGeorgiJarlskogClebsch.lean`
- **Symbolic Stage-`T2` defects:** `0`
- **Anchor:** `proton` (`q_0 = 1.109978582751380807591669095610...`)
- **Derived scales:** `v_EW(q_0) = 246.2196435986 GeV`, `M_Z(q_0) = 91.0565418017 GeV`, `M_4C(k=7) = sqrt(M_Z M_R) = 2513089.707653 GeV`, `M_R(k=14) = 69359320634.679 GeV`, `Lambda_EWB(q_0) = 2143912667635223. GeV`
- **Self-consistent QOU strong coupling (`0` PDG inputs):** Type-B midpoint `alpha_s(M_Z(q_0)) = 0.11770211` (2L `0.11700726`, 4L `0.11839697`); bare midpoint `0.11627404`
- **Anti-fit policy:** `NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"` across all boundary arms.

## 1. Top Quark (`m_t^(pole)`, Pendleton–Ross / Hill Bernoulli Hypergeometric Focusing)

- Bernoulli contraction residual `|F (u_IR^(1) - u_IR^(2)) - (u_0^(1) - u_0^(2))|`: `7.4906821675075173234e-96`
- UV-to-IR fractional spread compression across `[g_U, 2 g_U]` at `Lambda_EWB`: `4.8082661851855660675x`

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

The five rows above are every computed boundary rung, with SM-only running from the boundary and no left–right stage. The `Lambda_EWB` row is the rung premise P2 gives (`y_b = y_tau` at `M_U`) and is the value point; the other four are listed only. The former window `k in [6, 8]` (F19) was a selection by miss among these rungs and is no longer used (`CharmBottomWindowOverSMModel.window_free_over_model`); `k_R = 14` is F2. Sections 1–2 are a display at the retired `alpha_s` threshold seeds `(3/4, 12/5) m_tau(q_0)`, kept for downstream consumers of this witness.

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

Implements P2 as restated in PR #15476: `y_b = y_tau` at `M_U = Lambda_EWB(q_0)`; `G_3221` running `M_U -> M_R(k_R)`; P1 `y_t(M_R(k_R)) = g_U(k_R)`. Left–right Yukawa betas derived from QOU content (complex bidoublet, chi doublets, `s = 0`, `y_nu = 0`): `(c_self, c_btau, c_ct) = (5, 4, 2)` plus the strange mixing term `6 X y_t^2`. The conventions `Y_SM`, `Y_BD` are dropped. Matching below `M_R`: BD-1 (one doublet light, `N_H = 1`) and BD-III (both light, type III; **excluded** by the N12 one-electroweak-doublet count, owner decision `cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA`, shown only as a display arm and left out of every bracket); the three-stage arm BD-3stage is in section 3b. Gauge content: chi doublets `(1,1,0)` and Delta triplets `(1,0,1)` at `f = 0`. Every row is at its own `alpha_s` threshold fixed point. `m_d` is incomplete (omits the `y_u` term). Open choices are listed in the witness. No arm is selected.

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

### `BD3_both_doublets_light__chi_doublets_1_1_0` — EXCLUDED (display only)

BD-III: both bidoublet doublets light; type-III two-doublet model below M_R with the same Yukawa part (5, 4, 2) and strange term, gauge b = (21/5, -3, -7); gauge content (N_Phi, N_chi, N_Delta) = (1, 1, 0): chi_L + chi_R doublets, the content the bidoublet betas assume (folio F6 reading; Lean F6MinimalFundamentalBreakingPremise is a named premise; F6 open).

Excluded: N12 one-electroweak-doublet count (the N12 carrier reading allows exactly one electroweak Higgs doublet (F18 audit, Lean no_fourth_carrier; PR #20158, docs/audits/2026-12-26-h2-second-doublet.md); BD-III keeps two doublets light down to M_Z. Structural reason; no comparison with data enters); owner 2026-12-26 21:41Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA, option 'Exclude it, add scanned 3-stage arm'. Not in any bracket.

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

### `BD3_both_doublets_light__delta_triplets_1_0_1_f_zero` — EXCLUDED (display only)

BD-III: both bidoublet doublets light; type-III two-doublet model below M_R with the same Yukawa part (5, 4, 2) and strange term, gauge b = (21/5, -3, -7); gauge content (1, 0, 1): Delta_L + Delta_R triplets (the earlier producer slopes) with Majorana couplings f_L = f_R = 0 named; general f is open.

Excluded: N12 one-electroweak-doublet count (the N12 carrier reading allows exactly one electroweak Higgs doublet (F18 audit, Lean no_fourth_carrier; PR #20158, docs/audits/2026-12-26-h2-second-doublet.md); BD-III keeps two doublets light down to M_Z. Structural reason; no comparison with data enters); owner 2026-12-26 21:41Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA, option 'Exclude it, add scanned 3-stage arm'. Not in any bracket.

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

## 3b. Three-Stage Bidoublet Arm BD-3stage: `k_H` Scanned (`selected = none`)

Owner decision `cmsg_01CLiYvjTLE97k3bqmy2GDQM9sFztGq9RpQAVv5dY4x8YA` (2026-12-26, "Exclude it, add scanned 3-stage arm"). `G_3221` above `M_R(k_R)` with the bidoublet betas; both bidoublet doublets light on `M_H2 -> M_R` (BD-III running); one light doublet below `M_H2` (BD-1 running, SM `N_H = 1`). `M_H2^(k_H) = M_Z(q_0) (q_0^2 - 1)^(-k_H)`; `k_H = 0` (two doublets at `M_Z`) is excluded with BD-III; every rung `1 <= k_H <= k_R` (`M_H2 <= M_R`) is computed, each row at its own `alpha_s` fixed point. `k_H = k_R` empties the two-doublet stage and reproduces BD-1. No rung is picked.

Bracket over `k_H` and `k_R in {12..16}`, per gauge content and GJ arm:

| arm | GJ arm | fixed points | `alpha_s(M_Z)*` | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV | `m_t^pole` GeV |
|---|---|---:|---|---|---|---|---|
| `BD3stage__chi_doublets_1_1_0` | `GJ_classical_3` | 70/70 | `[0.11692, 0.11770]` | `[4.456, 6.010]` | `[1.265, 1.375]` | `[128.9, 137.5]` | `[160.94, 175.70]` |
| `BD3stage__chi_doublets_1_1_0` | `GJ_minus_q_plus4_qdim3` | 70/70 | `[0.11967, 0.12043]` | `[4.552, 6.136]` | `[0.752, 0.801]` | `[89.64, 93.47]` | `[162.19, 177.09]` |
| `BD3stage__chi_doublets_1_1_0` | `GJ_minus_q_minus4_qdim3` | 70/70 | `[0.11483, 0.11552]` | `[4.384, 5.916]` | `[2.309, 2.538]` | `[179.8, 198.4]` | `[159.94, 174.64]` |
| `BD3stage__chi_doublets_1_1_0` | `GJ_norm_qdim3` | 70/70 | `[0.11700, 0.11779]` | `[4.459, 6.014]` | `[1.240, 1.347]` | `[127.4, 135.8]` | `[160.98, 175.74]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `GJ_classical_3` | 70/70 | `[0.11688, 0.11764]` | `[4.431, 6.017]` | `[1.284, 1.387]` | `[128.7, 137.4]` | `[163.36, 177.06]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `GJ_minus_q_plus4_qdim3` | 70/70 | `[0.11964, 0.12040]` | `[4.528, 6.143]` | `[0.760, 0.806]` | `[89.56, 93.44]` | `[164.62, 178.46]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `GJ_minus_q_minus4_qdim3` | 70/70 | `[0.11481, 0.11549]` | `[4.361, 5.923]` | `[2.349, 2.562]` | `[179.4, 198.4]` | `[162.36, 176.00]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `GJ_norm_qdim3` | 70/70 | `[0.11697, 0.11773]` | `[4.434, 6.021]` | `[1.259, 1.359]` | `[127.2, 135.6]` | `[163.40, 177.11]` |

Per `k_R`, range over the scanned `k_H` rungs:

| arm | `k_R` | `k_H` | GJ arm | `m_b(m_b)` GeV | `m_c(m_c)` GeV | `m_s(2 GeV)` MeV |
|---|---:|---|---|---|---|---|
| `BD3stage__chi_doublets_1_1_0` | `12` | `1..12` | `GJ_classical_3` | `[4.711, 5.756]` | `[1.265, 1.273]` | `[131.8, 137.5]` |
| `BD3stage__chi_doublets_1_1_0` | `12` | `1..12` | `GJ_minus_q_plus4_qdim3` | `[4.811, 5.875]` | `[0.752, 0.756]` | `[91.07, 93.47]` |
| `BD3stage__chi_doublets_1_1_0` | `12` | `1..12` | `GJ_minus_q_minus4_qdim3` | `[4.633, 5.662]` | `[2.309, 2.325]` | `[185.2, 197.9]` |
| `BD3stage__chi_doublets_1_1_0` | `12` | `1..12` | `GJ_norm_qdim3` | `[4.714, 5.760]` | `[1.240, 1.248]` | `[130.2, 135.8]` |
| `BD3stage__chi_doublets_1_1_0` | `13` | `1..13` | `GJ_classical_3` | `[4.643, 5.810]` | `[1.291, 1.300]` | `[131.0, 137.4]` |
| `BD3stage__chi_doublets_1_1_0` | `13` | `1..13` | `GJ_minus_q_plus4_qdim3` | `[4.742, 5.931]` | `[0.763, 0.768]` | `[90.68, 93.36]` |
| `BD3stage__chi_doublets_1_1_0` | `13` | `1..13` | `GJ_minus_q_minus4_qdim3` | `[4.566, 5.716]` | `[2.364, 2.382]` | `[183.8, 197.9]` |
| `BD3stage__chi_doublets_1_1_0` | `13` | `1..13` | `GJ_norm_qdim3` | `[4.646, 5.814]` | `[1.265, 1.274]` | `[129.4, 135.6]` |
| `BD3stage__chi_doublets_1_1_0` | `14` | `1..14` | `GJ_classical_3` | `[4.577, 5.870]` | `[1.316, 1.327]` | `[130.3, 137.3]` |
| `BD3stage__chi_doublets_1_1_0` | `14` | `1..14` | `GJ_minus_q_plus4_qdim3` | `[4.676, 5.993]` | `[0.774, 0.779]` | `[90.31, 93.27]` |
| `BD3stage__chi_doublets_1_1_0` | `14` | `1..14` | `GJ_minus_q_minus4_qdim3` | `[4.503, 5.776]` | `[2.415, 2.437]` | `[182.4, 197.9]` |
| `BD3stage__chi_doublets_1_1_0` | `14` | `1..14` | `GJ_norm_qdim3` | `[4.580, 5.874]` | `[1.290, 1.300]` | `[128.7, 135.5]` |
| `BD3stage__chi_doublets_1_1_0` | `15` | `1..15` | `GJ_classical_3` | `[4.515, 5.937]` | `[1.339, 1.351]` | `[129.6, 137.3]` |
| `BD3stage__chi_doublets_1_1_0` | `15` | `1..15` | `GJ_minus_q_plus4_qdim3` | `[4.612, 6.061]` | `[0.784, 0.790]` | `[89.96, 93.21]` |
| `BD3stage__chi_doublets_1_1_0` | `15` | `1..15` | `GJ_minus_q_minus4_qdim3` | `[4.442, 5.843]` | `[2.464, 2.488]` | `[181.1, 198.1]` |
| `BD3stage__chi_doublets_1_1_0` | `15` | `1..15` | `GJ_norm_qdim3` | `[4.518, 5.941]` | `[1.312, 1.324]` | `[128.0, 135.5]` |
| `BD3stage__chi_doublets_1_1_0` | `16` | `1..16` | `GJ_classical_3` | `[4.456, 6.010]` | `[1.361, 1.375]` | `[128.9, 137.3]` |
| `BD3stage__chi_doublets_1_1_0` | `16` | `1..16` | `GJ_minus_q_plus4_qdim3` | `[4.552, 6.136]` | `[0.794, 0.801]` | `[89.64, 93.18]` |
| `BD3stage__chi_doublets_1_1_0` | `16` | `1..16` | `GJ_minus_q_minus4_qdim3` | `[4.384, 5.916]` | `[2.509, 2.538]` | `[179.8, 198.4]` |
| `BD3stage__chi_doublets_1_1_0` | `16` | `1..16` | `GJ_norm_qdim3` | `[4.459, 6.014]` | `[1.334, 1.347]` | `[127.4, 135.5]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `12` | `1..12` | `GJ_classical_3` | `[4.672, 5.755]` | `[1.284, 1.292]` | `[131.5, 137.4]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `12` | `1..12` | `GJ_minus_q_plus4_qdim3` | `[4.772, 5.875]` | `[0.760, 0.764]` | `[90.94, 93.44]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `12` | `1..12` | `GJ_minus_q_minus4_qdim3` | `[4.595, 5.662]` | `[2.349, 2.366]` | `[184.5, 197.7]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `12` | `1..12` | `GJ_norm_qdim3` | `[4.675, 5.759]` | `[1.259, 1.267]` | `[129.9, 135.6]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `13` | `1..13` | `GJ_classical_3` | `[4.607, 5.811]` | `[1.308, 1.318]` | `[130.7, 137.3]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `13` | `1..13` | `GJ_minus_q_plus4_qdim3` | `[4.706, 5.933]` | `[0.771, 0.775]` | `[90.56, 93.33]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `13` | `1..13` | `GJ_minus_q_minus4_qdim3` | `[4.531, 5.718]` | `[2.399, 2.419]` | `[183.1, 197.7]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `13` | `1..13` | `GJ_norm_qdim3` | `[4.610, 5.815]` | `[1.282, 1.292]` | `[129.1, 135.5]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `14` | `1..14` | `GJ_classical_3` | `[4.545, 5.874]` | `[1.331, 1.342]` | `[130.0, 137.2]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `14` | `1..14` | `GJ_minus_q_plus4_qdim3` | `[4.643, 5.997]` | `[0.781, 0.786]` | `[90.20, 93.25]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `14` | `1..14` | `GJ_minus_q_minus4_qdim3` | `[4.471, 5.780]` | `[2.447, 2.469]` | `[181.8, 197.8]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `14` | `1..14` | `GJ_norm_qdim3` | `[4.548, 5.878]` | `[1.304, 1.315]` | `[128.4, 135.5]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `15` | `1..15` | `GJ_classical_3` | `[4.486, 5.942]` | `[1.352, 1.365]` | `[129.4, 137.2]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `15` | `1..15` | `GJ_minus_q_plus4_qdim3` | `[4.584, 6.067]` | `[0.790, 0.796]` | `[89.87, 93.19]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `15` | `1..15` | `GJ_minus_q_minus4_qdim3` | `[4.414, 5.849]` | `[2.491, 2.517]` | `[180.6, 198.0]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `15` | `1..15` | `GJ_norm_qdim3` | `[4.489, 5.946]` | `[1.325, 1.338]` | `[127.8, 135.5]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `16` | `1..16` | `GJ_classical_3` | `[4.431, 6.017]` | `[1.372, 1.387]` | `[128.7, 137.3]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `16` | `1..16` | `GJ_minus_q_plus4_qdim3` | `[4.528, 6.143]` | `[0.799, 0.806]` | `[89.56, 93.17]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `16` | `1..16` | `GJ_minus_q_minus4_qdim3` | `[4.361, 5.923]` | `[2.533, 2.562]` | `[179.4, 198.4]` |
| `BD3stage__delta_triplets_1_0_1_f_zero` | `16` | `1..16` | `GJ_norm_qdim3` | `[4.434, 6.021]` | `[1.345, 1.359]` | `[127.2, 135.5]` |

Comparison values (PDG 2024) are in `comparison_boundary_pdg2024` and the non-gating `comparison_checks_not_gating` block only; they select nothing.
