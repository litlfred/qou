# Preregistration: Pure-QOU Two-Sector $\Delta m_{np}$ (Borromean Dirac-Cavity $g_S^{u-d}$ + Cloudy-Bag GLR EM) & Stage-T2 $1\mathrm{u}$ / Unimodular-Cup Unified Beta Closure

- **Date:** 2026-12-30
- **Branch:** `antigravity/beta-two-sector-dmnp-and-1u-lean-2026-12-30`
- **Anchor:** `q0Anchor = "proton"` (`q_0 = q_at(110)` from `qou_substrate.constants`)
- **Anti-fit contract:** `fitted_parameters = 0`, `selected = "none"` across ALL structural arms. ZERO external PDG quark masses, ZERO external lattice $g_S^{u-d}$ or $\Delta m_{np}^{\mathrm{EM}}$ inputs, ZERO external PDG magnetic moments or polarizabilities, ZERO `N40` CKM inputs, ZERO external `F25` SGPR $\Delta_R^V$, ZERO underived `[3]/[2]^2` axial proxy.
- **Precision contract:** `WORK_DPS = 110`, `OUT_DPS = 85`, `guard_digits = 25`, dual-engine `python-flint` (`flint.arb` / `flint.acb`) + `mpmath` cross-certification (`< 1e-80`), exact `SymPy` verification of all algebraic Stage-T2 identities (`0` defects), zero raw float64 in JSON witness, zero float literals in probe source, analytic closed-form 2-loop QCD beta-integral Newton solve (zero ODE discretization error).
- **Lean 4.35.0 contract:** Pure Stage-T2 (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Module`, `0` `Classical`, `0` `noncomputable`, `0` empirical floats) in `folio/quantum-observable-universe/lean/QOU/StandardModel/BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean`, imported in `QOU.lean`, locally compiled with Lean `v4.35.0` and `lean-best-practices-lint.py` clean (`0/0/0`).

---

## Pillar A — Pure-QOU Two-Sector $\Delta m_{np} = \Delta m_{np}^{\mathrm{QCD}} + \Delta m_{np}^{\mathrm{EM}}$ & Free-Neutron $Q_\beta$

### A1. First-Principles Borromean $1S_{1/2}$ Dirac-Cavity Isovector Scalar Charge $g_S^{u-d}(\overline{\mathrm{MS}}, 2\;\mathrm{GeV})$
In the exact Borromean $1S_{1/2}$ Dirac cavity (`QOU.StandardModel.NucleonRelativisticDiracQuenching`, $R_{\mathrm{Bor}} = 4 G_q(q_0)\bar{\lambda}_p$, $m_q \in \{M_p/3, M_p/[3]_{q_0}\}$), normalized upper/lower spinor probabilities $P_{\mathrm{upper}} + P_{\mathrm{lower}} = 1$ determine all three valence nucleon charges simultaneously with zero free parameters:
- Vector charge: $g_V^{\mathrm{cav}} = P_{\mathrm{upper}} + P_{\mathrm{lower}} = 1$,
- Axial quenching factor: $Q_{\mathrm{axial}} = P_{\mathrm{upper}} - \frac{1}{3} P_{\mathrm{lower}} = 1 - \frac{4}{3} P_{\mathrm{lower}}$,
- **Isovector scalar charge at the cavity scale:**
  $$g_S^{u-d,\mathrm{cav}}(\mu_{\mathrm{cav}}) = (N_u^p - N_d^p)(P_{\mathrm{upper}} - P_{\mathrm{lower}}) = 1 - 2 P_{\mathrm{lower}},$$
  satisfying the exact Stage-T2 `[CommRing R]` sum rule $2(1 - g_S^{\mathrm{cav}}) = 3(1 - Q_{\mathrm{axial}}) = 4 P_{\mathrm{lower}}$ and strict relativistic ordering $0 < g_S^{\mathrm{cav}} < Q_{\mathrm{axial}} < 1$.

Because the CVC Ward-identity product $\Delta m_{np}^{\mathrm{QCD}} = (m_d(\mu) - m_u(\mu))\,g_S^{u-d}(\mu)$ is RG-invariant ($\gamma_S = -\gamma_m$), evolving $g_S^{\mathrm{cav}}(\mu_{\mathrm{cav}})$ from $\mu_{\mathrm{cav}}$ to $\mu = 2\;\mathrm{GeV}$ using exact 2-loop (and 1-loop comparison) QCD running from QOU's own $\alpha_s(M_Z)$ (`f15-f16-quark-yukawa-hierarchy.witness.json`, with pure-QOU heavy-flavor thresholds $m_b, m_c$) gives:
$$g_S^{u-d}(\overline{\mathrm{MS}}, 2\;\mathrm{GeV}) = g_S^{u-d,\mathrm{cav}}(\mu_{\mathrm{cav}}) \cdot \frac{c_3(\alpha_s(\mu_{\mathrm{cav}}))}{c_3(\alpha_s(m_c))}\cdot\frac{c_4(\alpha_s(m_c))}{c_4(\alpha_s(2\;\mathrm{GeV}))}.$$
We evaluate ALL four zero-fit QOU cavity/hadronic matching scales (`selected = "none"`):
1. `cav_momentum_x0_over_RBor`: $\mu_{\mathrm{cav}} = x_0 / R_{\mathrm{Bor}}$ (cavity quark 3-momentum eigenvalue),
2. `cav_energy_w0_over_RBor`: $\mu_{\mathrm{cav}} = \omega_0 / R_{\mathrm{Bor}}$ (cavity quark Dirac energy eigenvalue),
3. `qou_rho_scale`: $\mu_{\mathrm{cav}} = m_\rho^{\mathrm{QOU}}$ (QOU $\rho$-meson scale from `low-q2-f3-chiral-vmd-probe.witness.json`),
4. `reeb_dipole_LambdaD`: $\mu_{\mathrm{cav}} = \Lambda_D^{\mathrm{Reeb}} = M_p / q_0$.

### A2. Pure-QOU Two-Sector $\Delta m_{np}$ & Free-Neutron $Q_\beta$ Matrix (`selected = "none"`)
We combine the pure-QOU Cloudy-Bag GLR spin-2-free EM self-energy (recomputed self-contained at 110 dps from QOU Cloudy-Bag $(\mu_p, \mu_n, \Delta\beta_{M1})$ + Form-C $\alpha_{\mathrm{EM}}$ + Reeb / 4-Compton $\Lambda_D$, zero external PDG moments/polarizabilities):
- `EM_R_Bor`: $R_{\mathrm{Bor}}$, $f_{\pi,\mathrm{GT,cav}}$, Reeb $\Lambda_D = M_p/q_0$ ($\approx -0.8854\;\mathrm{MeV}$, `+0.72σ` BMW 2015),
- `EM_R_4`: $R_4$, $f_{\pi,\hbar_q}$, 4-Compton $\Lambda_D = \sqrt{12} M_p / 4$ ($\approx -0.8638\;\mathrm{MeV}$, `+0.85σ` BMW 2015),

with ALL preregistered pure-QOU QCD isospin-splitting producers (`selected = "none"`):
- **Family 1 — CVC Ward-Identity Product $g_S^{u-d,\mathrm{cav}\to 2\mathrm{GeV}} \cdot (m_d - m_u)^{\mathrm{QOU}}(2\;\mathrm{GeV})$:**
  1. `F15_F16_k8_4hop` ($m_d, m_u$ from `f15-f16-quark-yukawa-hierarchy.witness.json`, `M4C_k8_4hop`),
  2. `F15_F16_k7_sqrt` (`M4C_k7_sqrt_MZ_MR`),
  3. `F15_F16_k6_3hop` (`M4C_k6_3hop`),
  4. `BD1_kR14_SO10_45_TypeB_chiral`: `BD-1` (`k_R=14`, `GJ_norm_qdim3`, `heavy-quark-unification-rg.witness.json`) strange mass $m_s \cdot c_Q$ at the `SO(10)` `45` self-dual point $c_Q = 1/\sqrt{2}$ paired with QOU Type-B chiral ratios $(m_s/m_d, m_u/m_d)$ from `f15-f16`,
  5. `BD1_kR14_SO10_45_md_direct`: `BD-1` (`k_R=14`, `GJ_norm_qdim3`) $m_d \cdot c_Q$ at $c_Q = 1/\sqrt{2}$ paired with QOU Type-B $m_u/m_d$.
- **Family 2 — Type-B `(3, 1)` Diagnostic Comparison Arms:**
  6. `TypeB_raw`: $\Delta m_{np}^{\mathrm{QCD}} = (q_0^2 - 1)^4 M_p$ (`≈ 2.72065 MeV`),
  7. `TypeB_SO10_45`: $(q_0^2 - 1)^4 M_p / \sqrt{2}$ (`≈ 1.92379 MeV`), both bare and $\times\, g_S(x_0/R_{\mathrm{Bor}})$,
  8. `TypeB_cavity_Qaxial` and `TypeB_cavity_1_minus_Pl`: $(q_0^2 - 1)^4 M_p \cdot Q_{\mathrm{axial}}$ and $(q_0^2 - 1)^4 M_p \cdot (1 - P_{\mathrm{lower}})$.

Each arm is evaluated both statically and with radius-self-consistent Reeb Foldy–Darwin recoil $(1 - 1/(96 q_0^2))$, reporting $\Delta m_{np}$, $m_n = M_p + \Delta m_{np}$, $Q_\beta = \Delta m_{np} - m_e$, relative error vs CODATA 2022 (`1.29333236 MeV`, `Q_β = 0.78233341 MeV`), and separate BMW 2015 pulls on both the QCD and EM sectors.

---

## Pillar B — Stage-T2 `[CommRing R]` Lean `v4.35.0` Formalization & Unimodular-Cup $|V_{ud}|$ Unified Beta Closure

### B1. Pure Stage-T2 Lean `v4.35.0` Formalization (`BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean`)
Formalizes over `{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` (zero `sorry`, zero custom axioms):
1. **Exact Tetrahedral Wigner-$9j$ $1\mathrm{u}$ Law:** cleared law `(2 l - 1)(2 l + 1) S = 24 (l + 1) l (l - 1)` ($= 144\binom{l+1}{3}$), cubic factorization `24 (l^3 - l)`, strict positivity and monotonicity for `1 < l`, exact integer certificates for `l ∈ {2, 3, 4, 5, 6}`, and exact ratio `55296 / 35 > 1579` against the legacy `S_MJ = 1/96` placeholder diagnosing the `${}^{137}\mathrm{Cs}` `+119%` artifact.
2. **Exact 3D-HO Radial Transition & Diagonal Expectation Identities:** cleared-denominator transition identity `2 R_trans^2 = (2 n_r + 2 l + 1) b^2`, diagonal Virial expectation `2 <r^2> = (4 n_r + 2 l + 3) b^2`, strict positivity, and exact step difference `2 (<r^2> - R_trans^2) = 2 (n_r + 1) b^2 > 0`.
3. **Exact Lorentz–Lorenz / Landau–Migdal RPA Quenching Denominator & Half-Life Law:** `(1 + g_0' χ_0) M_q = q_Δ M_bare`, `(1 + g_0' χ_0)^2 T_bare = q_Δ^2 T_q`, strict half-life lengthening `T_bare < T_q` whenever `0 < g_0', 0 < χ_0, 0 < q_Δ ≤ 1, 0 < T_bare`, and additive $\pi\text{–LL} + \rho\text{–RMF}$ enhancement `1 + g_0'^\pi χ_0 < 1 + (g_0'^\pi + g_0'^\rho) χ_0`.
4. **Borromean Dirac-Cavity Charge Sum Rule, Two-Sector $Q_\beta$ Positivity & Unified $\overline{\mathcal{F}t}\text{–}\tau_n$ Ratio Lock:** `2 (1 - g_S) = 3 (1 - Q_ax) = 4 P_l`, `3 Q_ax - 2 g_S = 1`, `g_S < Q_ax < 1`, `0 < Q_β ↔ m_e - Δm_EM < Δm_QCD`, Reeb Foldy–Darwin recoil `96 q^2 (Δm_stat - Δm_rec) = Δm_stat`, exact Option-4 ratio lock `2 Ft = τ_n · ln 2 · f_eff · (1 + δ_out) · (1 + 3 λ^2)`, and exact $|V_{ud}|$ shift law `Ft_4A V_4A^2 = Ft_3A V_3A^2`.

### B2. Unimodular-Cup $|V_{ud}|$ (`#21750` Stage 4A/4B) × Unified Zero-Fit Beta Closure
Computes Unimodular-Cup Stage 4A ($\widehat{E}_{q^{-1}}$ on up steps $(v^{-1} a_u, v c_u)$ + ribbon $a_d = v h / [2]$) and Stage 4B (asym-IH $a_d = 2(q-1)/[2]$) directly from $q_0$ (zero external `N40`, zero dependency on unmerged witness files) alongside Bring `3A`/`3B`, paired with `#18908` Dirac-cavity $g_A^{(0)} \in \{1.26562, 1.26332\}$, `#18907` Weinberg $\ln 3$ & Reeb $k=2$ $\Delta_R^V$, and `#18902` Option-4 recoil $f_{\mathrm{eff}}^{\mathrm{QOU}}$ — evaluated on BOTH pure-QOU custodial $\sigma = -1$ $G_F$ and CODATA $G_F$ (`F30` diagnostic) to isolate cleanly the exact custodial $G_F$ vs $|V_{ud}|$ vs $\Delta_R^V$ budget!

---

## Preregistered Falsifiable Assertions (10)
1. `stage_t2_sympy_identities_zero_defects`: All 9 exact SymPy algebraic identities matching `BetaTwoSectorMassAndFirstForbiddenUniqueBridge.lean` have `0` defects.
2. `dual_engine_flint_vs_mpmath_below_1e80`: Max `flint.arb` radius and max `|flint - mpmath|` across all Pillar A & Pillar B quantities `< 1e-80`.
3. `two_loop_qcd_beta_integral_residual_below_1e90`: Exact implicit 2-loop QCD beta-equation Newton residual across all scales `< 1e-90`.
4. `borromean_cavity_gS_2GeV_within_1sigma_flag2024`: Borromean Dirac-cavity scalar charge evolved via pure-QOU 2-loop QCD RG from both cavity eigenvalue scales (`x_0/R_Bor`, `w_0/R_Bor`) and `m_rho` lands within `< 1.0σ` of FLAG 2024 / PNDME `g_S^{u-d}(2 GeV) = 1.02 ± 0.10`.
5. `pure_qou_cloudy_bag_glr_em_reproduced_in_band`: Self-contained pure-QOU Cloudy-Bag GLR $\Delta m_{np}^{\mathrm{EM}}$ lands inside `[-1.30, -0.58] MeV` and `< 0.9σ` BMW 2015 on both `R_Bor` and `R_4`.
6. `pure_qou_two_sector_dmnp_brackets_codata_and_qbeta_positive`: Pure-QOU CVC two-sector $\Delta m_{np} = g_S^{\mathrm{cav\to 2GeV}}(m_d - m_u)^{\mathrm{QOU}} + \Delta m_{np}^{\mathrm{EM,CB-GLR}}$ produces $Q_\beta > 0$ on ALL arms and brackets CODATA $\Delta m_{np} = 1.29333236\;\mathrm{MeV}$ inside the zero-fit cavity-scale band on BOTH `F15-F16 k=8` AND `BD-1 × SO(10) 45`.
7. `unimodular_cup_ckm_stage4A_unitary_and_vud_exact`: Direct $q_0$ Unimodular-Cup Stage 4A CKM satisfies `||V†V - I|| < 1e-95` and `|V_ud| = 0.974347` within `0.05σ` of PDG 2024 global fit `0.97435 ± 0.00016`.
8. `unimodular_cup_ft_closure_exact_and_ratio_lock`: Option-4 $\overline{\mathcal{F}t}\text{–}\tau_n$ ratio lock residual `< 1e-95` and exact $|V_{ud}|$-shift identity residual `< 1e-95` across all 16 CKM × $g_A$ × $\Delta_R^V$ arms; CODATA-$G_F$ Unimodular-Cup Stage 4A $\overline{\mathcal{F}t}$ lands within `< 1.0σ` of Hardy–Towner 2020 on BOTH Weinberg $\ln 3$ and Reeb $k=2$.
9. `zero_fitted_parameters_and_selected_none`: `fitted_parameters == 0` and `selected == "none"` across all families.
10. `zero_raw_float64_and_proton_anchor`: `q0Anchor == "proton"` and zero raw float64 values in witness payload.
