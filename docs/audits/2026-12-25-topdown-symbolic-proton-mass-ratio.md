# Top-Down Closed Symbolic Replacement Formula for $m_p / m_e$ from Categorical Action, Non-Abelian Stokes, Frobenius Pairing, $R$-Matrix & Transfer Matrices

**Date:** 2026-12-25  
**Scope:** First-principles top-down symbolic derivation of replacement $m_p / m_e$ formula(s) from the four algebraic/topological pillars without inserting an ad-hoc `−12` constant, cross-evaluated across three independent $q_0$ anchors (`q_alpha`, `q_muon`, `q_proton`) at 115/85-dps dual-engine precision (`python-flint` Arb + `mpmath` + `SymPy`). Zero edits to `ACCURACY.md`, `intro-named-choices.md`, `external-formula-baseline.json`, or production `q_0` calibration files.  
**Companions:**
- Pure Stage-`T2` Lean 4 module: [`QOU.MassTheory.TopDownProtonMassRatioBridge`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/TopDownProtonMassRatioBridge.lean) (registered in `QOU.lean`; `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `[Field]`/`ℝ`/`ℂ`/`ℚ`/`Matrix`/`Classical`, `0/0/0` lint).
- Certified 115/85-dps dual-engine probe: [`computations/standard_model/topdown_symbolic_proton_mass_ratio_probe.py`](../../computations/standard_model/topdown_symbolic_proton_mass_ratio_probe.py) (`fitted_parameters = 0`, `selected = "none"`, max FLINT vs `mpmath` relative difference `1.32 × 10⁻¹⁰⁹`, `26/26` exact SymPy checks).
- Certified witness: [`computations/standard_model/topdown-symbolic-proton-mass-ratio.witness.json`](../../computations/standard_model/topdown-symbolic-proton-mass-ratio.witness.json) (`6/6` assertions passed, Gold-Standard `qou.comparison_boundary_experimental.v1` citing CODATA 2022 & PDG 2024 strictly as comparison targets).
- Related corpus context: `ProtonConstantNoGo.lean`, `ProtonSecondFunctional.lean`, `NonAbelianSquareHolonomy.lean` (`#18899`), `ProtonPlaquetteDecoupling.lean` (`#18881`), `ProtonSpectralActionBridge.lean` (`#18888`), `ProtonMassSpectralActionBridge.lean` (`#18904`), `docs/audits/proton-identity-integer-12.md`, `docs/audits/2026-12-15-proton-law-plan-of-attack.md`, `docs/audits/2026-12-23-mu-p-pin-premises.md`, and companion PRs `#19194`, `#19202`.

---

## 1. Executive Summary & Closed Symbolic Formulas

Connecting all four requested pillars over a generic commutative ring `[CommRing R]` yields **two unconditional algebraic derivations** (retiring Posit P2 and solving the muon-test selection obstruction of `proton-identity-integer-12.md` §3) and **two complementary closed-form symbolic replacement routes** (Route A on $H_3(q)$ and Route B via Stage-4 QCD dimensional transmutation), while keeping `fake_retirements = 0` by recording every remaining structural obstruction honestly.

### Unconditional Algebraic Derivations (Proved in Stage-`T2` Lean 4)

1. **Derivation of Posit P2 (`[3]_q!/q³`) from Canonical Frobenius Duality (`cFrob_schur_eigenvalues`):**
   On the 6-dimensional Iwahori–Hecke algebra $H_3(q)$ with canonical non-degenerate Frobenius form $\tau_{\mathrm{can}}(T_w) = \delta_{w,1}$ and pairing $\langle a, b \rangle_F = \tau_{\mathrm{can}}(ab)$ (unimodular Gram determinant $\det G_{\mathrm{can}} = -1$ over every `[CommRing R]`), the Frobenius handle / Casimir element is:
   $$C_{\mathrm{Frob}} \;=\; \sum_{w \in S_3} T_w T_{w^{-1}} \;=\; 6\cdot 1 + 3h(\sigma_0 + \sigma_1) + h^2(L_+ + L_-) + h[3]_q\, e^-.$$
   Its eigenvalue on the antisymmetric color-singlet sign block $\Lambda^3 = (1^3)$ ($\sigma_i \mapsto -q^{-1}$) is **identically** the Borromean normaliser:
   $$s_{(1^3)}(q) \;=\; \chi_{(1^3)}(C_{\mathrm{Frob}}) \;=\; \frac{[3]_q!}{q^3}, \qquad s_{(3)}(q) = q^3 [3]_q!, \qquad s_{(2,1)}(q) = [3]_q.$$
2. **Exact Non-Abelian Stokes Holonomy Defect Collapse & Frobenius–Markov Bridge (`borromean_chebyshev_and_stokes_defect`, `markov_minus_frob_cleared`):**
   On the 2D standard block $V_{(2,1)}$, the Borromean letter transfer matrix $V = \sigma_0 \sigma_1^{-1}$ ($\det V = 1$) obeys the exact Chebyshev–Lucas recurrence $V^{n+2} = (2 - [3]_q)V^{n+1} - V^n$, and the non-abelian Stokes holonomy defect $\mathcal{D}(M) = M + M^{-1} - 2 I$ collapses to exact scalar multiples of the quantum color dimension $[3]_q$:
   $$\mathcal{D}(V)\big|_{(2,1)} = -[3]_q I_2, \qquad \mathcal{D}(V^2)\big|_{(2,1)} = (h^2 - 1)[3]_q I_2, \qquad \mathcal{D}(V^3)\big|_{(2,1)} = -h^4 [3]_q I_2.$$
   Consequently, $\mathrm{tr}_M(V^3) = 1 + \frac{1}{2}\mathrm{tr}_M(\mathcal{D}(V^3)) = 1 - \frac{h^4 [3]_q}{[2]_q^2}$, while the canonical non-degenerate Frobenius trace is $\tau_{\mathrm{can}}(V^3) = 1 - h^4$, linked via $[2]_q^2 - [3]_q = 1$ by the exact bridge:
   $$\mathrm{tr}_M(V^3) - \tau_{\mathrm{can}}(V^3) \;=\; \frac{h^4}{[2]_q^2}.$$
3. **Uniform Pure-Braid Selection Rule Solving the Muon-Test Obstruction (`frobenius_invariants_borromean_muon_electron`):**
   Pairing $C_{\mathrm{Frob}}$ against any braid word $\beta \in H_3(q)$ gives its regular Frobenius character $\langle C_{\mathrm{Frob}}, \beta \rangle_F = \mathrm{tr}_{\mathrm{reg}}(\beta)$:
   $$\langle C_{\mathrm{Frob}}, V^3 \rangle_F = 6 - 2 h^4 [3]_q, \qquad \langle C_{\mathrm{Frob}}, V^2 \rangle_F = 2 h^2 (h^2 + 2), \qquad \langle C_{\mathrm{Frob}}, \beta_e \rangle_F = h [3]_q.$$
   Evaluating the weight-0 classical ($q \to 1, h \to 0$) Frobenius regular trace $2\langle C_{\mathrm{Frob}}, \pi(\beta)\rangle_F|_{h=0} = 2|S_3|\tau_{\mathrm{can}}(\pi(\beta))$ **uniformly across all 3-strand braids** yields:
   $$2\,\mathrm{tr}_{\mathrm{reg}}\bigl(\pi(\beta)\bigr) \;=\; \begin{cases} \mathbf{12} & \text{for } \beta_{\mathrm{Bor}} = V^3 \in P_3 \;(\pi(V^3) = 1 \in S_3,\text{ pure braid}), \\ \mathbf{0} & \text{for } \beta_\mu = V^2 = 4_1 \notin P_3 \;(\pi(V^2) = (132) \ne 1), \\ \mathbf{0} & \text{for } \beta_e = \sigma_0\sigma_1\sigma_0 \notin P_3 \;(\pi(\beta_e) = (13) \ne 1). \end{cases}$$
   Every previous reading of `12` in `docs/audits/proton-identity-integer-12.md` §3 failed the muon test (`−2`, `−4`, or `−1` on $4_1$); the canonical Frobenius regular trace resolves that selection obstruction with zero ad-hoc exceptions.

### Headline Closed Symbolic Replacement Formulas

- **Route A1 (Pure $q$-Deformed Frobenius Replacement — ZERO classical `12` inserted):**
  $$R_{\mathrm{A1}}(q) \;=\; \frac{2\,\mathrm{Vol}(4_1)}{\hbar_q^2} \cdot s_{(1^3)}(q) \cdot \mathrm{tr}_M(V^3) \;-\; 2\,\langle C_{\mathrm{Frob}}, V^3 \rangle_F \;=\; \frac{2\,\mathrm{Vol}(4_1)}{\hbar_q^2}\,\frac{[3]_q!}{q^3}\!\left(1 - \frac{h^4 [3]_q}{[2]_q^2}\right) \;-\; \bigl(12 - 4 h^4 [3]_q\bigr).$$
  Predicts $m_p/m_e = 1836.175482$ (**`+12.42 ppm`**) at the proton-free muon pin $q_\mu$, and $1836.175930$ (**`+12.67 ppm`**) at the proton-free Form-C pin $q_\alpha$ — a **$525\times$** gain over the zero-offset bulk term `A0` (`+6535 ppm`). However, because $R_{\mathrm{A1}} - R_{\mathrm{A5}} = +4 h^4 [3]_q \approx +0.02326\,m_e > 0$, inverting `A1` pulls $1/\alpha$ by `+26,900σ` and $m_\mu/m_e$ by `-484σ`: **`A1` is a genuine `12.4 ppm` physical scale derivation, NOT a sub-ppm $q_0$ calibration pin.**

- **Route A5 (Uniform Weight-0 Pure-Braid Frobenius Regular-Trace Formula — ZERO ad-hoc `12`, passes muon & electron tests):**
  $$R_{\mathrm{A5}}(\beta; q) \;=\; \frac{\mathrm{Vol}(M_\beta^{\mathrm{eff}})}{\hbar_q^2} \cdot s_{\beta}(q) \cdot \mathrm{tr}_M(\beta) \;-\; 2\,\langle C_{\mathrm{Frob}}, \pi(\beta) \rangle_F\big|_{h=0}.$$
  At the proton-free Form-C pin $q_\alpha$, `A5` predicts $m_p/m_e = \mathbf{1836.15267329}$ (**`-0.0741 ppb`**, **`-0.157σ`** vs CODATA 2022 `1836.152673426(32)`), matching the dual-anchor yardstick $c^*(\alpha) = 11.9999998640 \pm 8.65 \times 10^{-7}$ (`0.157σ` from `12`). At the muon pin $q_\mu$, it gives $1836.15222566$ (`-243.9 ppb`, `9.49σ` muon-proton tension, $c^*(\mu) = 11.9995522354 \pm 4.72 \times 10^{-5}$). Honoring `ProtonConstantNoGo`, the relative weight-0 boundary coefficient `-2` (`-dim V_(2,1)`) is packaged cleanly inside the `§3b-cond` structure `TopDownProtonMassRatioHypothesis` with zero global instances.

- **Route B (Stage-4 Spectral-Action / 2-Loop QCD RG Strong–Electroweak Hierarchy — ZERO `−12`, ZERO `m_p`, ZERO `Vol(4_1)`):**
  $$\frac{m_p}{M_Z} \;=\; C_Y(q) \cdot \left(\frac{\Lambda_{\mathrm{QCD}}^{(3)}}{M_Z}\right)_{\text{2L RG}\left(u_U(q),\; M_U/M_Z = (q^2-1)^{-20}\right)}.$$
  At $q_\alpha$ with $u_U = T_{\mathrm{EW}}(q)/(2\pi)$ and Sweedler–Bring `k = 20` ($\mathrm{lcm}(4,5)$) 2-loop QCD running ($N_f = 6 \to 5 \to 4 \to 3$), this yields $\alpha_s(M_Z) = 0.11412$ and $m_p/M_Z = \mathbf{0.010098}$ (**`-1.86%`**, Split-Levi Branch 2 $C_Y = 4[3]_q(1 - q^{-14/5}) = 3.0845$) and $\mathbf{0.009965}$ (**`-3.15%`**, bare cell $C_Y = [3]_q = 3.0437$) vs CODATA/PDG `0.0102895`. By contrast, the minimal 1-loop SM desert (`smTriangle = 0`, $\alpha_s^{\mathrm{1L-SM}}(M_Z) = 0.0715$) suppresses $m_p/M_Z$ by **`340.7×`** (1L) / **`33.6×`** (2L). Crucially, `scale_decoupling_three_factor_obstruction` proves that because QOU's electroweak closure `F1` gives $v_{\mathrm{weak}}/m_p = N_v(q)$ (not $v_{\mathrm{weak}}/m_e$; $y_e$ is open), Route B derives $m_p/M_Z$ cleanly without `−12`, whereas deriving $m_p/m_e$ from Route B requires an independent electron Yukawa $y_e(q)$.

---

## 2. Four-Pillar Derivation Chain & Certified Stage-`T2` Lean Theorems

All algebraic theorems live in `QOU.MassTheory.TopDownProtonMassRatioBridge` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`, zero `Matrix`, zero `ℝ`/`ℂ`/`ℚ`, zero `Classical`/`by_contra`, `0 sorry`, `0` custom axioms):

| Pillar | Lean Theorem / Definition | Exact Symbolic Statement Certified |
|---|---|---|
| **1. Categorical Action** | `lepton_color_decoupling`, `qDim_identities`, `yJunction_branch2_exceeds_branch1` | $E_{\mathrm{gluon}}(e^-) = 0$ (blocks $E_{\mathrm{gluon}}(p)/E_{\mathrm{gluon}}(e^-)$); $[2]_q^2 - [3]_q = 1$; Split-Levi Branch 2 $4[3]_q(1-q^{-14/5}) >$ Branch 1 $4[3]_q(1-q^{-8/3}) > 0$ (`+4.31%`). |
| **2. Non-Abelian Stokes** | `borromean_chebyshev_and_stokes_defect` | On $V_{(2,1)}$, $V^2 = (2-[3]_q)V - I$, $\det V = 1$, $\mathrm{tr}(V^3) = 2 - h^4[3]_q$, and $\mathcal{D}(V^n) = V^n + V^{-n} - 2I$ equals $-[3]_q I$, $(h^2-1)[3]_q I$, $-h^4[3]_q I$ for $n = 1, 2, 3$. |
| **3. Frobenius Pairing** | `frobPair_symm_and_duality`, `cFrob_eq_dual_sum`, `cFrob_schur_eigenvalues`, `frobenius_invariants_borromean_muon_electron`, `markov_minus_frob_cleared` | Symmetric unimodular pairing ($\det G_{\mathrm{can}} = -1$); $C_{\mathrm{Frob}} = 6 + 3h(\sigma_0+\sigma_1) + h^2(L_+ + L_-) + h[3]_q e^-$; $\chi_{(1^3)}(C_{\mathrm{Frob}}) = q^{-3}[3]_q!$ (derives Posit P2); $[2]_q^2(\mathrm{tr}_M(V^3) - \tau_{\mathrm{can}}(V^3)) = h^4$; at $h = 0$: $2\langle C_{\mathrm{Frob}}, \beta\rangle_F = 12$ ($V^3$), $0$ ($V^2$), $0$ ($\beta_e$). |
| **4. $R$-Matrix & Transfer** | `transferMat_second_order_recurrence`, `crossing_transfer_identities`, `hecke_std_relations`, `baxterised_yang_baxter_and_inversion` | $T(c,d)^2 = (ch+2d)T(c,d) - (d^2+cdh-c^2)I$; $T_{pp}T_{nn} = I$, $(2T_{pn})^2 = [2]_q^2 I$; spectral-parameter Yang–Baxter $\check{R}_1(u)\check{R}_2(uv)\check{R}_1(v) = \check{R}_2(v)\check{R}_1(uv)\check{R}_2(u)$ and inversion $\check{R}_1(u)\check{R}_1(u^{-1}) = (h^2 - (u-u^{-1})^2)I$; SymPy also certifies 3-strand $[T_{\mathrm{row}}(u), T_{\mathrm{row}}(v)] = 0$ and $\lambda_{(3)}(1)/\lambda_{(2,1)}(1) = -2$. |
| **Route A & B Structure** | `routeA_exact_differences`, `routeA_strict_ordering`, `TopDownProtonMassRatioHypothesis`, `scale_decoupling_three_factor_obstruction`, `sm_triangle_alpha3_inversion`, `rg_sensitivity_amplification_cleared` | Exact ordering $R_{\mathrm{A6}} < R_{\mathrm{A5}} < R_{\mathrm{A1}} < R_{\mathrm{A0}}$ for $q > 1$; `§3b-cond` hypothesis (zero global instances); exact 3-factor scale decoupling $(1 - c_Y E_{\mathrm{RG}} r_{Zp})m_p = 0$; cleared `smTriangle` inversion $1090\alpha_3^{-1} = 5(402 s_W^2 - 69)A_{\mathrm{em}}$; RG sensitivity $a(L - L') = (\delta a) L'$. |

---

## 3. Pre-Registered Route A Cross-Pin Comparison (115/85 dps, Zero Fitting)

Independent $q_0$ anchors (all certified to `< 1.32 × 10⁻¹⁰⁹` FLINT vs `mpmath` agreement):
- Form-C $\alpha$ pin (zero proton input): $q_\alpha = 1.109978582755297461\dots$ (`+0.00353 ppb` vs $q_p$)
- Muon pin (zero proton input): $q_\mu = 1.109978595642739047\dots$ (`+11.6141 ppb` vs $q_p$)
- Legacy proton pin (reference): $q_p = 1.109978582751380808\dots$
- Dual-anchor residual yardstick: $c^*(\alpha) = 11.9999998640 \pm 8.65 \times 10^{-7}$ (`0.157σ` from `12`), $c^*(\mu) = 11.9995522354 \pm 4.72 \times 10^{-5}$ (`9.494σ` from `12`).

| Pre-Registered Candidate | Value at $q_\alpha$ (vs CODATA 2022) | Value at $q_\mu$ (vs CODATA 2022) | Inverted $q_0 \to m_\mu/m_e$ Pull | Inverted $q_0 \to 1/\alpha$ (Form C) Pull |
|---|---:|---:|---:|---:|
| **`A0_ZeroOffset_StokesFrob`** ($c = 0$) | `1848.152673` (`+6535.4 ppm`) | `1848.152226` (`+6535.2 ppm`) | `-2.54 × 10⁵ σ` | `+1.40 × 10⁷ σ` |
| **`A1_qDeformed_FrobRegular`** ($-2\langle C_{\mathrm{Frob}}, V^3\rangle_F$) | `1836.175930` (**`+12.67 ppm`**) | `1836.175482` (**`+12.42 ppm`**) | `-483.6 σ` | `+26,900 σ` |
| **`A2_SelfFactored_FrobSchur`** ($-2 s_{(1^3)}\tau_{\mathrm{can}}(V^3)$) | `1839.218624` (`+1669.8 ppm`) | `1839.218177` (`+1669.5 ppm`) | `-65,040 σ` | `+3.55 × 10⁶ σ` |
| **`A3_NonDeg_FrobBulk_Zero`** ($\tau_{\mathrm{can}}$ bulk, $c = 0$) | `1847.278355` (`+6059.2 ppm`) | `1847.277908` (`+6059.0 ppm`) | `-2.36 × 10⁵ σ` | `+1.29 × 10⁷ σ` |
| **`A4_NonDeg_FrobBulk_qReg`** ($\tau_{\mathrm{can}}$ bulk, $-2\langle C_{\mathrm{Frob}}, V^3\rangle_F$) | `1835.301612` (`-463.5 ppm`) | `1835.301164` (`-463.7 ppm`) | `+18,047 σ` | `-9.84 × 10⁵ σ` |
| **`A5_TopPureBraid_FrobMark`** ($-2\langle C_{\mathrm{Frob}}, \pi(\beta)\rangle_F|_{h=0}$) | **`1836.15267329`** (**`-0.0741 ppb`**) | `1836.15222566` (`-243.9 ppb`) | `+9.494 σ` | **`-0.157 σ`** |
| **`A6_NonDeg_TopPureBraid`** ($\tau_{\mathrm{can}}$ bulk, $-12$) | `1835.278355` (`-476.2 ppm`) | `1835.277908` (`-476.4 ppm`) | `+18,539 σ` | `-1.01 × 10⁶ σ` |

---

## 4. Pre-Registered Route B Top-Down Strong–Electroweak Hierarchy ($m_p / M_Z$, Zero `−12`)

Target comparison benchmark (strictly inside `comparison_boundary_experimental`): $m_p / M_Z = 0.01028947$.

| Stage-4 RG Arm (Evaluated at $q_\alpha$, Zero $m_p$ Input) | $\alpha_s(M_Z)$ | $\Lambda^{(3)} / M_Z$ (2L) | Bare Cell $[3]_q = 3.0437$ | Split-Levi B2 $4[3]_q(1-q^{-14/5}) = 3.0845$ | Type-B Dressed $[3]_q^2/(q^2+2) = 2.8663$ |
|---|---:|---:|---:|---:|---:|
| **`T_EW/(2π)` + Sweedler `k = 20` ($\mathrm{lcm}(4,5)$)** | `0.11412` (`-3.29%`) | `0.003274` | `0.009965` (**`-3.15%`**) | **`0.010098`** (**`-1.86%`**) | `0.009384` (`-8.80%`) |
| **`Kashaev (4π/3)/ħ_q` + Sweedler `k = 20`** | `0.10768` (`-8.74%`) | `0.002335` | `0.007107` (`-30.93%`) | `0.007202` (`-30.00%`) | `0.006693` (`-34.95%`) |
| **`Kashaev (4π/3)/ħ_q` + Sweedler `k = 21`** | `0.13155` (`+11.48%`) | `0.006850` | `0.020848` (`+102.6%`) | `0.021127` (`+105.3%`) | `0.019633` (`+90.81%`) |
| **2-Stage Custodial LR `(1,1,1,0)` + Kashaev $u_U$** | `0.11738` (`-0.52%`) | `0.003806` | `0.011583` (`+12.57%`) | `0.011738` (`+14.08%`) | `0.010908` (`+6.01%`) |
| **Minimal 1-Loop SM Desert (`smTriangle = 0`)** | `0.07148` (`-39.4%`) | `0.0001005` | `0.000306` (**`33.6×`** 2L / **`340.7×`** 1L suppressed) | — | — |

**Exponential RG Sensitivity (`rg_sensitivity_amplification_cleared`):** At $M_Z$, $\frac{\partial\ln(\Lambda/M_Z)}{\partial\ln\alpha_s(M_Z)} = \frac{1}{2 b_0^{(5)} \alpha_s(M_Z)} \approx 14.3\times$ (and $\sim 45\times$ from $\alpha_U$ at $M_U$). Thus Route B explains *why* $m_p / M_Z \sim 10^{-2}$ from first principles to `1.86%`–`3.15%` with zero `−12`, but cannot compete with sub-ppm $q_0$ calibration pins.

---

## 5. Honest Verdict & Owner Ruling Readiness (`fake_retirements = 0`)

1. **What is now unconditionally proved (no longer posits):**
   - Posit P2 (`[3]_q!/q³`) is unconditionally derived as the Frobenius handle Schur eigenvalue $s_{(1^3)}(q) = \chi_{(1^3)}(C_{\mathrm{Frob}})$ on the color-singlet antisymmetric block $\Lambda^3 = (1^3)$.
   - The muon-test selection rule (`12` on $\beta_{\mathrm{Bor}} = V^3$ vs `0` on $\beta_\mu = V^2 = 4_1$ and `0` on $\beta_e = \sigma_0\sigma_1\sigma_0$) is unconditionally derived as the uniform weight-0 classical Frobenius regular trace $2\langle C_{\mathrm{Frob}}, \pi(\beta)\rangle_F|_{h=0} = 2|S_3|\tau_{\mathrm{can}}(\pi(\beta))$, which isolates pure braids ($\beta \in P_3$).
   - The pure $q$-deformed Frobenius formula `A1` achieves **`+12.4 ppm`** with zero classical integer `12`, and Stage-4 2L RG (`T_EW/(2π)`, `k = 20`) achieves **`-1.86%`** on $m_p / M_Z$ with zero `−12` and zero `Vol(4_1)`.
2. **What remains honestly open (conditional premises):**
   - **Route A (`A5`):** Honoring `ProtonConstantNoGo`, the relative weight-0 coupling `-2` (`-dim V_(2,1)`) between the weight-0 pure-braid Frobenius regular trace and the weight-2 Bloch regulator remains a conditional boundary datum (`TopDownProtonMassRatioHypothesis`, zero global instances), and the `9.49σ` muon-proton pin tension remains open.
   - **Route B:** Deriving $m_p / m_e$ (not just $m_p / M_Z$) from Stage-4 QCD RG requires an independent first-principles derivation of the electron Yukawa $y_e(q) = \sqrt{2} m_e / v_{\mathrm{weak}}$, and exponential RG sensitivity (`~14×`) prevents sub-ppm $q_0$ calibration.
3. **Owner Ruling Options:**
   - **Option 1 (Promote `A5` + Shift `Cal_q` to Form-C $1/\alpha$):** Replace the ad-hoc `−12` with the uniform weight-0 pure-braid Frobenius regular trace $2\langle C_{\mathrm{Frob}}, \pi(\beta)\rangle_F|_{h=0}$ and derived $s_{(1^3)}(q) = \chi_{(1^3)}(C_{\mathrm{Frob}})$, pinning $q_0$ on Form-C $1/\alpha$ (keeping 3 calibrations while turning $m_p/m_e$ into a **`-0.0741 ppb` / `-0.157σ`** prediction conditional on `F7`/Form-C and the weight-0 boundary coupling `-2`).
   - **Option 2 (Retain legacy `q_p` pin as diagnostic baseline):** Keep `q_p` untouched in production until either the `9.49σ` muon-proton gap or an independent $y_e(q)$ derivation resolves the remaining conditional premises.
