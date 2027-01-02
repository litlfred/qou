# Kaon Semileptonic Decays ($K_{\ell 3}$), Ademollo–Gatto Theorem, Callan–Treiman Low-Energy Theorem, & First-Row CKM Unitarity (Cabibbo-Angle Anomaly) Audit

- **Date:** 2026-12-30
- **Branch:** `antigravity/w5-kaon-kl3-ademollo-gatto-unitarity-2026-12-30`
- **Lean File (Stage `T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/KaonKl3AdemolloGattoAndFirstRowUnitarityBridge.lean`
- **Dual-Engine Probe:** `computations/standard_model/kaon_kl3_ademollo_gatto_and_first_row_unitarity_probe.py`
- **Certified 85-dps Witness:** `computations/standard_model/kaon-kl3-ademollo-gatto-and-first-row-unitarity.witness.json`
- **Anti-Fit Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `allPassed = true` (`5/5` mathematical/numerical assertions; zero empirical pass/fail gates)
- **Dual-Engine Certification:** `20` certified quantities across independent FLINT `arb` (`135` dps) and `mpmath` (`130` dps), max relative discrepancy `3.05e-128`, max FLINT ball radius `2.33e-132`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha == da6eff394de210c1352efd843798fcc131018487`.

---

## 1. Executive Summary

Connecting QOU's unimodular-cup CKM closure (`#21750`), Bring `(V→W)` sector chart-transition `arm6` (`#21851`), proton-anchored decay constants (`#21819`), superallowed $0^+\to 0^+$ Gorchtein $Q_1$ $\delta_{\mathrm{NS}}$ audit (`#21826`), and exclusive $\tau \to K\nu/\pi\nu$ bridge (`#21946`), this audit formalizes in pure Stage-`T2` Lean and dual-engine certifies three pillars:

1. **Ademollo–Gatto Theorem & Closed-Form 1-Loop ChPT $f_2$ (Zero Free Parameters, Zero LECs, Zero Quadrature):**
   - Exact cleared Stage-`T2` Lean theorems prove the vanishing of linear $SU(3)$-breaking in $f_+(0) = 1 - c_2 (m_K^2 - m_\pi^2)^2$ (`ademollo_gatto_quadratic_protection_even_symmetry`), strict suppression $f_+(0) < 1$ (`ademollo_gatto_strict_suppression_below_unity`), exact cancellation of both $O(\delta)$ and $O(\delta^2)$ in the 1-loop ChPT loop function $(r - 1) B(r) = (r^2 - 1) - 2 r \ln r$ (`leutwyler_roos_chiral_loop_quadratic_cancellation`, verified numerically to `1.67e-31` at $\delta = 10^{-30}$), and the Gell-Mann–Okubo $1/9$ suppression of the $K\text{–}\eta$ loop (`gmo_eta_mass_squared_su3_breaking_identity`).
   - Evaluating the exact closed-form 1-loop ChPT expression $f_2 = \frac{3}{2}(H_{K\pi} + H_{K\eta})$ with QOU's `#21819` $f_\pi = 92.9656\;\mathrm{MeV}$ gives **$f_2 = -0.022855$**, **$f_+^{(1\text{-loop})}(0) = 1 + f_2 = 0.977145$** (GMO $\eta$; `0.977613` with PDG $\eta$), transparently isolating the known $O(p^6)$ NNLO remainder $f_4 = f_+(0)_{\mathrm{FLAG24}} - (1 + f_2) = -0.007345 \pm 0.001700$ relative to FLAG 2024 (`0.9698 ± 0.0017`).

2. **Callan–Treiman Low-Energy Theorem at $t_{\mathrm{CT}} = m_K^2 - m_\pi^2 = 0.228137\;\mathrm{GeV}^2$:**
   - Exact cleared Lean proofs establish $f_\pi f_+(0) C_{\mathrm{CT}} = f_K + f_\pi \Delta_{\mathrm{CT}}$ (`callan_treiman_cleared_identity`), strict chiral-limit positivity $C_{\mathrm{LO}} > 1$ (`callan_treiman_slope_strict_lower_bound`), and strict downward monotonicity under $\Delta_{\mathrm{CT}} < 0$ (`callan_treiman_negative_dCT_strict_bound`).
   - With Tier-2 FLAG 2024 ($f_K/f_\pi = 1.1934$, $f_+(0) = 0.9698$) and 1-loop $\Delta_{\mathrm{CT}} = -0.0035$: $C_{\mathrm{CT}} = 1.22695$, **$\ln C_{\mathrm{CT}} = 0.20453$** (**`+0.86 σ`** vs dispersive $K_{\mu 3}$ experimental average `0.1985 ± 0.0070`). Pure Tier-1 QOU (`#21819` 1-loop GL85 $f_K/f_\pi = 1.16634$ + QOU 1-loop $f_+(0) = 0.97715$) gives $C_{\mathrm{CT}} = 1.19004$, $\ln C_{\mathrm{CT}} = 0.17399$ (`-3.50 σ`), cleanly reflecting the `-2.27%` 1-loop GL85 $f_K/f_\pi$ and `-0.76%` NNLO $f_4$ remainders.

3. **First-Row CKM Unitarity & Cabibbo-Angle Anomaly (CAA) Audit (`fake_retirements = 0`):**
   - Exact unitary QOU CKM rows (`#21851` Bring `(V→W)` `arm6` and `#21750` Stage 4A, both with $\Delta_{\mathrm{CKM}} = 0$ to `0e-135`) agree cleanly with **$K_{\ell 2}$** (`-0.86 σ` and `-0.37 σ`) and **`#21826`-shifted superallowed $0^+\to 0^+$** (`+1.12 σ` and `+0.95 σ`).
   - Across experimental routes:
     - `R1` ($0^+\to 0^+$ HT2020 + Seng $\Delta_R^V$ + $K_{\ell 3}$ FLAG24): $\Delta_{\mathrm{CKM}} = -0.001980 \pm 0.000656$ (**`-3.02 σ`** CAA),
     - `R2` ($0^+\to 0^+$ HT2020 + $K_{\ell 2}$ FLAG24): $\Delta_{\mathrm{CKM}} = -0.001122 \pm 0.000640$ (`-1.75 σ`),
     - `R3` ($0^+\to 0^+$ `#21826` Gorchtein $Q_1$ $\delta_{\mathrm{NS}}$ + $K_{\ell 3}$ FLAG24): $\Delta_{\mathrm{CKM}} = -0.001349 \pm 0.000656$ (`-2.06 σ`),
     - `R4` ($0^+\to 0^+$ `#21826` Gorchtein $Q_1$ $\delta_{\mathrm{NS}}$ + $K_{\ell 2}$ FLAG24): $\Delta_{\mathrm{CKM}} = -0.000458 \pm 0.000641$ (**`-0.71 σ`**),
     - `R5` ($0^+\to 0^+$ HT2020 + exclusive $\tau \to K\nu/\pi\nu$ `#21946` + FLAG24): $\Delta_{\mathrm{CKM}} = -0.001841 \pm 0.000938$ (`-1.96 σ`).
   - The nuclear-independent internal kaon discrepancy $|V_{us}|_{K_{\ell 2}} - |V_{us}|_{K_{\ell 3}} = +0.001913 \pm 0.000746$ (**`+2.56 σ`**) isolates the remaining tension cleanly in the $K_{\ell 3}$ sector (`|V_us| f_+(0) = 0.21654 ± 0.00041` vs FLAG24 `f_+(0) = 0.9698 ± 0.0017`).

---

## 2. Stage-`T2` Lean Formalization & Tier-2 Quarantine Summary

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/KaonKl3AdemolloGattoAndFirstRowUnitarityBridge.lean` (imported in `folio/quantum-observable-universe/lean/QOU.lean`).

- Pure `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`.
- Verified with Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`; `lean-best-practices-lint --fail-on minor`: `critical=0, major=0, minor=0`; `0` forbidden tokens; `nonexact-compute-audit`: `scan_lean = {}`.
- All `13` cleared polynomial identities independently certified to `0` symbolic defect via SymPy.
- **Zero-Global-Instance Tier-2 Quarantine (§4):** `structure Kl3Tier2QuarantinePremises (R : Type*)` explicitly encapsulates `fp0_FLAG24`, `I_K_ell_FlaviaNet`, and `Delta_R_V_Seng` as local data arguments to `kl3_tier2_quarantine_conditional_unitarity_bridge` (`fake_retirements = 0`).

| Section / Theorem | Algebraic Class | Content Certified |
|---|---|---|
| `ademollo_gatto_quadratic_protection_even_symmetry` | `[CommRing R]` | Evenness $f_+(-\Delta M^2) = f_+(\Delta M^2)$, $SU(3)$ limit $f_+(0)=1$, biquadratic factorization |
| `leutwyler_roos_chiral_loop_quadratic_cancellation` | `[CommRing R]` | Exact $O(\delta)$ and $O(\delta^2)$ cancellation in $12((1+\delta)^2-1) - 2(1+\delta)(12\delta - 6\delta^2 + 4\delta^3 - 3\delta^4) = \delta^3(4 - 2\delta + 6\delta^2)$ |
| `gmo_eta_mass_squared_su3_breaking_identity` | `[CommRing R]` | GMO $3 m_\eta^2 = 4 m_K^2 - m_\pi^2 \implies 9(m_\eta^2 - m_K^2)^2 = (m_K^2 - m_\pi^2)^2$ |
| `callan_treiman_cleared_identity` & `shift_propagation` | `[CommRing R]` | Cleared $f_\pi f_+(0) C_{\mathrm{CT}} = f_K + f_\pi \Delta_{\mathrm{CT}}$ and finite $\Delta_{\mathrm{CT}}$ shift |
| `callan_treiman_scalar_slope_cleared_relation` | `[CommRing R]` | Cleared scalar slope $\lambda_0$ relation at $t_{\mathrm{CT}} = m_K^2 - m_\pi^2$ |
| `first_row_unitarity_defect_exact_propagation` | `[CommRing R]` | Exact shift of $\Delta_{\mathrm{CKM}}$ under $(V_{ud}+\delta V_{ud}, V_{us}+\delta V_{us})$ |
| `kl2_over_kl3_ratio_isolating_fK_over_fPi_fp0` | `[CommRing R]` | Eliminates $|V_{us}|$ identically between $K_{\ell 2}$ and $K_{\ell 3}$, linking directly to $C_{\mathrm{LO}}$ |
| `kl3_fp0_shift_exact_unitarity_propagation` | `[CommRing R]` | Exact linear and squared propagation of $|V_{us}|$ under $f_+(0)$ shifts at fixed $|V_{us}| f_+(0)$ |
| `unitary_qou_vs_experimental_defect_identity` | `[CommRing R]` | Exact difference between unitary QOU ($\Delta_{\mathrm{CKM}} = 0$) and experimental rows |
| `kl3_tier2_quarantine_conditional_unitarity_bridge` | `[CommRing R]` | Conditional unitarity bridge parameterized explicitly by `Kl3Tier2QuarantinePremises` |
| Strict orderings (§5: 5 theorems) | `[IsStrictOrderedRing R]` | $f_+(0) < 1$, $f_\pi f_+(0) < f_K$, $\Delta_{\mathrm{CT}} < 0$ bound, $\delta V_{ud} > 0$ CAA alleviation, smaller $f_+(0) \implies$ larger $|V_{us}|$ |
| `kaon_kl3_ademollo_gatto_master_capstone` & `nonvacuity_int_witness` | `[CommRing R]` / `Int` | Master capstone + explicit `Int` non-vacuity witness |

---

## 3. Pillar 1: Ademollo–Gatto Theorem & Closed-Form 1-Loop ChPT $f_2$

Exact 1-loop ChPT expression (Gasser–Leutwyler 1985; zero LECs, UV-finite):
$$f_2 = \frac{3}{2}\left(H_{K\pi} + H_{K\eta}\right), \qquad H_{PQ} = -\frac{1}{128\pi^2 f_\pi^2}\left[m_P^2 + m_Q^2 + \frac{2 m_P^2 m_Q^2}{m_P^2 - m_Q^2}\ln\!\left(\frac{m_Q^2}{m_P^2}\right)\right].$$
Ademollo–Gatto limit check at $\delta = 10^{-30}$: $|B(1+\delta)/\delta^2 - 1/3| = 1.67 \times 10^{-31}$ (matching exact $\delta/6$).

| Arm (`selected = "none"`) | $H_{K\pi}$ | $H_{K\eta}$ | $f_2$ | $f_+^{(1\text{-loop})}(0) = 1 + f_2$ | Implied NNLO $f_4$ vs FLAG24 (`0.9698 ± 0.0017`) |
|---|---:|---:|---:|---:|---:|
| `AG1_QOU_fpi_K0pip_GMOeta` | `-0.0146164` | `-0.0006200` | **`-0.0228547`** | **`0.977145`** | `-0.007345` |
| `AG2_QOU_fpi_K0pip_PDGeta` | `-0.0146164` | `-0.0003080` | `-0.0223866` | `0.977613` | `-0.007813` |
| `AG3_QOU_fpi_Kppi0_PDGeta` | `-0.0146364` | `-0.0003577` | `-0.0224912` | `0.977509` | `-0.007709` |
| `AG4_Tier2_GL85_PDGfpi_GMOeta` | `-0.0149022` | `-0.0006322` | `-0.0233015` | `0.976699` | `-0.006899` |

---

## 4. Pillar 2: Callan–Treiman Low-Energy Theorem at $t_{\mathrm{CT}} = m_{K^0}^2 - m_{\pi^+}^2 = 0.228137\;\mathrm{GeV}^2$

Benchmark: Bernard–Oertel–Passemar–Stern (2009) / NA48 / KLOE / KTeV dispersive $K_{\mu 3}$ average $\ln C_{\mathrm{exp}} = 0.1985 \pm 0.0070$; 1-loop $\Delta_{\mathrm{CT}} = -0.0035$.

| Arm (`selected = "none"`) | $f_K/f_\pi$ | $f_+(0)$ | $C_{\mathrm{LO}}$ | $C_{\mathrm{CT}}$ | $\ln C_{\mathrm{CT}}$ | Pull vs Exp (`0.1985 ± 0.0070`) | Effective $\lambda_0$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| `CT1_PureQOU_GL85_1L` | `1.16634` | `0.97715` | `1.19362` | `1.19004` | `0.17399` | `-3.50 σ` | `0.01623` |
| `CT2_QOU_GL85_plus_FLAG24_fp0` | `1.16634` | `0.96980` | `1.20266` | `1.19905` | `0.18153` | `-2.42 σ` | `0.01700` |
| `CT3_Tier2_FLAG24_full` | `1.19340` | `0.96980` | `1.23056` | `1.22695` | **`0.20453`** | **`+0.86 σ`** | `0.01938` |

---

## 5. Pillar 3: First-Row CKM Unitarity & Cabibbo-Angle Anomaly (CAA) Audit

### 5.1 Experimental Routes to $\Delta_{\mathrm{CKM}} \equiv |V_{ud}|^2 + |V_{us}|^2 + |V_{ub}|^2 - 1$

Individual $|V_{us}|$ determinations:
- $K_{\ell 3}$ (FlaviaNet `0.21654(41)` / FLAG24 `0.9698(17)`): **`0.22328 ± 0.00058`** (with QOU 1-loop $f_+(0)$: `0.22160`),
- $K_{\ell 2}$ (PDG24 `0.27600(37)` / FLAG24 `1.1934(19)` × HT2020 $|V_{ud}|$): **`0.22520 ± 0.00047`**,
- Exclusive $\tau \to K\nu/\pi\nu$ (`#21946` + PDG24 `0.0643(9)` + FLAG24): **`0.22359 ± 0.00161`**,
- **Internal $K_{\ell 2}$ vs $K_{\ell 3}$ tension (independent of nuclear $\delta_{\mathrm{NS}}$):** $+0.001913 \pm 0.000746$ (**`+2.56 σ`**).

| Experimental Route | $|V_{ud}|$ | $|V_{us}|$ | $\Delta_{\mathrm{CKM}}$ | Uncertainty | Pull vs Unitarity |
|---|---:|---:|---:|---:|---:|
| `R1`: $0^+\to 0^+$ (HT2020 + Seng $\Delta_R^V$) + $K_{\ell 3}$ (FLAG24) | `0.97373` | `0.22328` | **`-0.001980`** | `0.000656` | **`-3.02 σ`** |
| `R2`: $0^+\to 0^+$ (HT2020 + Seng $\Delta_R^V$) + $K_{\ell 2}$ (FLAG24) | `0.97373` | `0.22520` | `-0.001122` | `0.000640` | `-1.75 σ` |
| `R3`: $0^+\to 0^+$ (`#21826` Gorchtein $Q_1$ $\delta_{\mathrm{NS}}$) + $K_{\ell 3}$ (FLAG24) | `0.97405` | `0.22328` | `-0.001349` | `0.000656` | `-2.06 σ` |
| `R4`: $0^+\to 0^+$ (`#21826` Gorchtein $Q_1$ $\delta_{\mathrm{NS}}$) + $K_{\ell 2}$ (FLAG24) | `0.97405` | `0.22527` | **`-0.000458`** | `0.000641` | **`-0.71 σ`** |
| `R5`: $0^+\to 0^+$ (HT2020) + Exclusive $\tau \to K\nu/\pi\nu$ (`#21946`) | `0.97373` | `0.22359` | `-0.001841` | `0.000938` | `-1.96 σ` |

### 5.2 Exact Unitary QOU CKM Rows ($\Delta_{\mathrm{CKM}} = 0$ to `0e-135`)

| QOU Exact Unitary Arm | $|V_{ud}|$ | $|V_{us}|$ | $|V_{ub}|$ | vs $K_{\ell 2}$ $|V_{us}|$ | vs $K_{\ell 3}$ $|V_{us}|$ | vs `#21826` $0^+\to 0^+$ $|V_{ud}|$ | Implied $f_+(0)$ for FlaviaNet |
|---|---:|---:|---:|---:|---:|---:|---:|
| `#21851` Bring `(V→W)` `arm6` | `0.974401` | `0.224787` | `0.003769` | **`-0.86 σ`** | `+2.61 σ` | **`+1.12 σ`** | `0.96331` (`-3.82 σ` FLAG24) |
| `#21750` Unimodular-Cup Stage 4A | `0.974347` | `0.225020` | `0.003763` | **`-0.37 σ`** | `+3.01 σ` | **`+0.95 σ`** | `0.96231` (`-4.40 σ` FLAG24) |

### Tier-1 vs Tier-2 Boundary (`fake_retirements = 0`)
- **Tier-1 (zero-fit QOU):** $q_0$ (proton anchor), `#21819` $f_\pi$ & 1-loop GL85 $f_K/f_\pi$, exact 1-loop ChPT $f_2 = \frac{3}{2}(H_{K\pi} + H_{K\eta})$, exact unitary CKM rows (`#21851` `arm6`, `#21750` Stage 4A), `#21826` Gorchtein $Q_1$ $\delta_{\mathrm{NS}}$ shift, and Stage-`T2` Lean proofs.
- **Tier-2 (explicitly quarantined in `Kl3Tier2QuarantinePremises`, never retired):** FLAG 2024 lattice $f_+(0) = 0.9698(17)$ and $f_K/f_\pi = 1.1934(19)$, FlaviaNet phase-space integrals $I_K^\ell$ and $|V_{us}| f_+(0) = 0.21654(41)$, Seng et al. $\Delta_R^V = 0.02467(22)$, 1-loop $\Delta_{\mathrm{CT}} = -0.0035$, and PDG 2024 experimental benchmarks.

---

## Literature

Prior art and corpus/external sources consulted before deriving and formalizing this audit:

1. **Ademollo, M., & Gatto, R. (1964).** *Nonrenormalization Theorem for the Strangeness-Violating Vector Currents*, Phys. Rev. Lett. **13**, 264–266. (Foundational quadratic $SU(3)$-breaking protection of $f_+(0) = 1 + O((m_s - m_u)^2)$.)
2. **Callan, C. G., & Treiman, S. B. (1966).** *Equal-Time Commutators and $K$-Meson Decays*, Phys. Rev. Lett. **16**, 153–157. (Low-energy theorem $f_0(m_K^2 - m_\pi^2) = f_K / f_\pi + O(m_\pi^2)$.)
3. **Leutwyler, H., & Roos, M. (1984).** *Determination of the elements $V_{us}$ and $V_{ud}$ of the Kobayashi–Maskawa matrix*, Z. Phys. C **25**, 91–101. (Exact 1-loop $f_2$ chiral loop, quark-model NNLO $f_4$ estimate, and $K_{\ell 3}$ extraction of $|V_{us}|$.)
4. **Gasser, J., & Leutwyler, H. (1985).** *Low-energy expansion of meson form factors*, Nucl. Phys. B **250**, 517–538. (Exact UV-finite 1-loop ChPT $f_2 = \frac{3}{2}(H_{K\pi} + H_{K\eta})$ and Callan–Treiman $\Delta_{\mathrm{CT}}$.)
5. **Bernard, V., Oertel, M., Passemar, E., & Stern, J. (2009).** *Dispersive representation and shape of the $K_{\ell 3}$ form factors: robustness*, Phys. Rev. D **80**, 034034 [arXiv:0903.1654]. (Dispersive $\ln C$ representation and experimental $K_{\mu 3}$ extraction $\ln C = 0.1985 \pm 0.0070$.)
6. **Antonelli, M. et al. [FlaviaNet Working Group on Kaon Decays] (2010).** *An evaluation of $|V_{us}|$ and precise tests of the Standard Model from world data on leptonic and semileptonic kaon decays*, Eur. Phys. J. C **69**, 399–424 [arXiv:1005.2323]. (FlaviaNet $K_{\ell 3}$ phase-space integrals $I_K^\ell$ and $|V_{us}| f_+(0)$ global average.)
7. **Seng, C.-Y., Gorchtein, M., Patel, H. H., & Ramsey-Musolf, M. J. (2018).** *Reduced Hadronic Uncertainty in the Determination of $V_{ud}$*, Phys. Rev. Lett. **121**, 241804 [arXiv:1807.10197]; **Seng, C.-Y., Galviz, D., Gorchtein, M., & Meißner, U.-G. (2021).** *High-precision determination of the $K_{e3}$ radiative corrections*, Phys. Lett. B **820**, 136522 [arXiv:2103.00975]. (Dispersive $\Delta_R^V$ and updated $K_{\ell 3}$ radiative corrections.)
8. **Cirigliano, V., Crivellin, A., Hoferichter, M., & Moulson, M. (2023).** *Scrutinizing CKM unitarity with a new measurement of the $K_{\mu 3}/K_{\mu 2}$ branching fraction*, Phys. Lett. B **838**, 137748 [arXiv:2208.11707]. (Modern Cabibbo-Angle Anomaly synthesis across $0^+\to 0^+$, $K_{\ell 3}$, $K_{\ell 2}$, and $\tau$ decays.)
9. **FLAG Collaboration — Aoki, Y. et al. (2024).** *FLAG Review 2024*, [arXiv:2411.04268]. ($N_f = 2+1+1$ lattice averages $f_+(0) = 0.9698(17)$ and $f_K/f_\pi = 1.1934(19)$.)
10. **Particle Data Group — Navas, S. et al. (2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001. (First-row CKM averages, $K_{\ell 2}$, $K_{\ell 3}$, and superallowed $0^+\to 0^+$ world data.)
11. **QOU Internal Corpus & Upstream Bridges Checked:** PRs `#21750` (unimodular-cup CKM Stage 4A), `#21819` ($f_\pi = 92.966\;\mathrm{MeV}$ & 1-loop GL85 $f_K/f_\pi = 1.16634$), `#21826` (superallowed $0^+\to 0^+$ Gorchtein $Q_1$ $\delta_{\mathrm{NS}}$ CAA audit), `#21851` (Bring `(V→W)` `arm6` CKM closure), and `#21946` (exclusive hadronic $\tau$ decays & CVC IB HVP audit).
