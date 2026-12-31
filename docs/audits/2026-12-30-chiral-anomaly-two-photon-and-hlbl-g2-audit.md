# Chiral Anomaly Two-Photon Widths ($\pi^0, \eta, \eta' \to \gamma\gamma$) & Dispersive Pseudoscalar-Pole Hadronic Light-by-Light ($a_\mu^{\mathrm{HLbL}}$) Muon $(g-2)_\mu$ Zero-Fit Bridge Audit

- **Date:** 2026-12-30
- **Branch:** `antigravity/w5-chiral-anomaly-hlbl-g2-2026-12-30`
- **Lean Module (Stage `T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/ChiralAnomalyTwoPhotonAndHlblG2Bridge.lean`
- **Dual-Engine Probe:** `computations/standard_model/chiral_anomaly_two_photon_and_hlbl_g2_probe.py`
- **Certified 85-dps Witness:** `computations/standard_model/chiral-anomaly-two-photon-and-hlbl-g2.witness.json`
- **Anti-Fit Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `allPassed = true` (`5/5` mathematical/numerical certification assertions; zero empirical pass/fail gates)
- **Dual-Engine Certification:** `26` certified quantities across independent FLINT `arb` (`135` dps) and `mpmath` (`130` dps), max relative discrepancy `1.97e-105`, max FLINT ball radius `8.15e-118`, `0` raw JSON floats, `commitSha == scriptCommitSha == 5d30b0eac304e021dde719de761840a4c71251eb`.

---

## 1. Executive Summary

This audit certifies the three-pillar bridge connecting QOU's proton-anchored decay constant (`#21819`), Koszul vector-meson spectrum (`#21804`, `#21805`, `#21860`), Witten–Veneziano FKS $\eta\text{–}\eta'$ mixing (`#21860`), and hadronic vacuum polarization (`#21813`, `#21837`, `#21883`) to:

1. **ABJ Chiral Anomaly Two-Photon Widths & Mixing-Angle-Free FKS Sum Rule:**
   - Exact cleared Stage-`T2` Lean proofs over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` establish $\Gamma(\pi^0 \to \gamma\gamma) \propto N_c^2$ (`abj_pi0_nc_squared_uniqueness_ratios`, `abj_nc_strict_ordering`) and generic $SU(N_c) \times SU(r_W)$ doublet charge-trace locking (`generic_su_nc_rw_anomaly_charge_trace`).
   - With zero fitted parameters (`f_pi = 92.96560874 MeV` from `#21819`, `alpha(0)^{-1} = 137.0359991737` Form C), $N_c = 3$ is uniquely singled out against PrimEx-II (`7.802 ± 0.117 eV`): `7.6354 eV` (`-1.42 σ` LO; `7.9792 eV`, `+1.51 σ` with NLO $+4.502\%$ ChPT dressing), whereas $N_c = 1$ misses by $9\times$ (`0.8484 eV`, `-59.43 σ`), $N_c = 2$ misses by $2.25\times$ (`3.3935 eV`, `-37.68 σ`), and $N_c = 4$ overshoots by $1.78\times$ (`13.5741 eV`, `+49.33 σ`).
   - Exact cleared Lean identities (`fks_eta_etaprime_coupling_sum_rule_fq_fs`, `fks_eta_etaprime_physical_width_sum_rule`, `fks_su3_breaking_sum_rule_strict_bracket`) prove that the reduced two-photon width sum $\Gamma(\eta \to \gamma\gamma)/m_\eta^3 + \Gamma(\eta' \to \gamma\gamma)/m_{\eta'}^3$ is strictly **independent of the FKS mixing angle $\phi_P$** and depends solely on $(f_q, f_s)$. Both `#21860` WV3 ($\phi_P = 41.18^\circ$) and WV4 ($\phi_P = 43.93^\circ$) yield the identical normalized sum rule `2.9041081956...` to `0e-118` residual; WV3 (`F1`) gives $\Gamma(\eta \to \gamma\gamma) = 531.55\;\mathrm{eV}$ (`+0.86 σ` vs PDG24 `516 ± 18 eV`) and $\Gamma(\eta' \to \gamma\gamma) = 5.082\;\mathrm{keV}$ (`+5.30 σ` vs PDG24 `4.34 ± 0.14 keV`, cleanly traced via the exact sum rule to the LO $f_q = f_\pi$ omission of the ChPT/OZI $f_q / f_\pi \approx 1.07$ dressing shown in diagnostic arm `F6`).

2. **Knecht–Nyffeler Double-VMD Pseudoscalar-Pole $a_\mu^{\mathrm{HLbL};\pi^0+\eta+\eta'}$ at QOU Koszul $m_\rho = 775.311\;\mathrm{MeV}$:**
   - Exact cleared Lean proofs (`knecht_nyffeler_vmd_partial_fraction_identity`, `double_vmd_normalization_and_uv_factorization`, `double_vmd_strict_uv_damping`, `vmd_form_factor_strict_monotonicity_in_MV`, `hlbl_pseudoscalar_triplet_strict_positivity`) certify the partial-fraction decomposition, UV convergence, strict $M_V$-monotonicity (Koszul `775.311 MeV` strictly below legacy KSRF `826.07 MeV`), and strict $\pi^0 > \eta > \eta' > 0$ pole positivity.
   - Independent 135/130-dps FLINT `arb` and `mpmath` 2D triangle-split Gauss–Legendre quadratures (`N=24` vs `N=36` relative stability `4.10e-15`, FLINT-vs-mpmath max diff `1.97e-105`) reproduce the Knecht–Nyffeler (2002) Table II benchmark (`56.399 × 10⁻¹¹` at `769 MeV, 92.4 MeV`) and deliver at QOU's Koszul $m_\rho = 775.311\;\mathrm{MeV}$ (`F1`, WV3 + $y_{\mathrm{Kos}}$):
     - $a_\mu^{\mathrm{HLbL};\pi^0} = 56.288 \times 10^{-11}$ (part 1: `54.674`, part 2: `1.613`; NLO $\pi^0$ width: `58.822 × 10⁻¹¹`),
     - $a_\mu^{\mathrm{HLbL};\eta} = 15.198 \times 10^{-11}$ (`-0.79 σ` vs WP20 `16.3 ± 1.4`),
     - $a_\mu^{\mathrm{HLbL};\eta'} = 12.197 \times 10^{-11}$ (`-1.21 σ` vs WP20 `14.5 ± 1.9`),
     - **Total pseudoscalar pole sum:** $a_\mu^{\mathrm{HLbL};\pi^0+\eta+\eta'} = 83.683 \times 10^{-11}$ (`86.217 × 10⁻¹¹` with NLO $\pi^0$ width; `-2.53 σ` vs WP20 PS `93.8 ± 4.0 × 10⁻¹¹`, `-0.46 σ` vs WP20 total HLbL `92.0 ± 18.0 × 10⁻¹¹`; $m_\phi$ upper scale bracket `100.03 × 10⁻¹¹`).
   - **Honest OPE Diagnosis:** The `~10.1 × 10⁻¹¹` (`~11%`) deficit of pure double-VMD relative to dispersive / LMD+V WP20 (`93.8 × 10⁻¹¹`) is the textbook short-distance behavior of $F_{\mathrm{VMD}}(Q^2, Q^2) \sim 1/Q^4$ vs the Brodsky–Lepage / Melnikov–Vainshtein QCD OPE scaling $1/Q^2$ in the diagonal symmetric limit $Q_1^2 = Q_2^2 \to \infty$.

3. **Complete Zero-Fit Muon $(g-2)_\mu$ Budget (`G1–G6`) & Honest `qou-d0g7` (`F47`) Verdict:**
   - Combining QED 5-loop (`116584718.82 × 10⁻¹¹`), EW 1L+2L (`153.59 × 10⁻¹¹`), Tier-2 HVP HO (`-85.9 × 10⁻¹¹`), QOU HVP LO (`#21813` `K1`/`K2`, `#21805` `K4`, `#21837`/`#21883` `D3`), and QOU PS HLbL (`83.68 × 10⁻¹¹`) yields `116591950.72 × 10⁻¹¹` (`G1`, `-4.92 σ` vs FNAL 2023 `116592059(22)`) and `116592006.39 × 10⁻¹¹` (`G3`, `-2.39 σ`). Adding the Tier-2 WP25 non-PS + OPE HLbL remainder (`+31.82 × 10⁻¹¹`, bringing total HLbL to `115.5 × 10⁻¹¹`) yields `116591982.54 × 10⁻¹¹` (`G5`, `-3.48 σ`) and `116592038.21 × 10⁻¹¹` (`G6`, **`-0.94 σ`** vs FNAL 2023; `-2.30 σ` vs FNAL 2025 `116592071.5(14.5)`).
   - **Honest Status (`fake_retirements = 0`):** `qou-d0g7` (`F47`) remains **OPEN**. No gap is retired; both the double-VMD-to-OPE short-distance HLbL tail (`~31.8 × 10⁻¹¹` incl. non-PS) and the discrete-vs-continuum HVP residual (`~56–79 × 10⁻¹¹`) are explicitly isolated and bounded.

---

## 2. Stage-`T2` Lean Formalization Summary

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/ChiralAnomalyTwoPhotonAndHlblG2Bridge.lean` (imported in `folio/quantum-observable-universe/lean/QOU.lean`).

- **Algebraic Purity:** Pure `[CommRing R]` (equalities) and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (strict inequalities). Zero `Field`, `Module`, `→ₗ[`, `sorry`, `axiom`, `Classical`, `noncomputable`, `Float`, or deprecated `push_neg`.
- **Symbolic Cross-Check:** All `13` cleared polynomial identities are independently verified to exact `0` symbolic defect via SymPy Groebner certification in `chiral_anomaly_two_photon_and_hlbl_g2_probe.py`.

| Theorem | Algebraic Class | Content Certified |
|---|---|---|
| `abj_pi0_nc_squared_uniqueness_ratios` | `[CommRing R]` | Exact cleared ratios $\Gamma(3) = 9\Gamma(1)$, $4\Gamma(3) = 9\Gamma(2)$, $9\Gamma(4) = 16\Gamma(3)$ |
| `generic_su_nc_rw_anomaly_charge_trace` | `[CommRing R]` | Generic $SU(N_c) \times SU(r_W)$ anomaly charge trace $3 N_c (Q_u^2 - Q_d^2) = N_c \cdot 3(Q_u + Q_d)(Q_u - Q_d)$ locking $N_c = 3$ |
| `fks_eta_etaprime_coupling_sum_rule_fq_fs` | `[CommRing R]` | Exact angle-free coupling sum rule $f_q^2 f_s^2(g_\eta^2 + g_{\eta'}^2) = (25 f_s^2 + 2 f_q^2)$ via $c^2 + s^2 = 1$ |
| `fks_eta_etaprime_physical_width_sum_rule` | `[CommRing R]` | Cleared physical reduced-width sum rule $\Gamma(\eta)/m_\eta^3 + \Gamma(\eta')/m_{\eta'}^3$ independent of $\phi_P$, with $U(3)$ limit `27` (normalized `3`) |
| `knecht_nyffeler_vmd_partial_fraction_identity` | `[CommRing R]` | Cleared partial-fraction identity splitting $(Q^2 + m_P^2)^{-1}(Q^2 + M_V^2)^{-1}$ |
| `double_vmd_normalization_and_uv_factorization` | `[CommRing R]` | Exact double-VMD $Q_i^2 = 0$ normalization and symmetric diagonal expansion $(M_V^2 + Q^2)^2$ |
| `muon_g2_budget_linear_shift_exact` | `[CommRing R]` | Exact telescoping linearity of `muonG2Total` under HVP and HLbL shifts |
| `abj_nc_strict_ordering` | `[IsStrictOrderedRing R]` | Strict hierarchy $0 < \Gamma(1) < \Gamma(2) < \Gamma(3) < \Gamma(4)$ |
| `fks_su3_breaking_sum_rule_strict_bracket` | `[IsStrictOrderedRing R]` | Strict bracket $27 f_q^2 < 25 f_s^2 + 2 f_q^2 < 27 f_s^2$ for $0 < f_q < f_s$ |
| `double_vmd_strict_uv_damping` | `[IsStrictOrderedRing R]` | Strict UV suppression $M_V^4 < (M_V^2 + Q_1^2)(M_V^2 + Q_2^2)$ for $Q_i^2 > 0$ |
| `vmd_form_factor_strict_monotonicity_in_MV` | `[IsStrictOrderedRing R]` | Strict monotonicity proving Koszul $m_\rho < m_\rho^{\mathrm{KSRF}}$ lowers the VMD form factor at all $Q^2 > 0$ |
| `hlbl_pseudoscalar_triplet_strict_positivity` | `[IsStrictOrderedRing R]` | Strict positivity and hierarchy $0 < a_\mu^{\eta'} < a_\mu^\eta < a_\mu^{\pi^0} < a_\mu^{\mathrm{PS}}$ |
| `chiral_anomaly_hlbl_master_capstone` & `chiral_anomaly_hlbl_nonvacuity_int_witness` | `[CommRing R]` / `Int` | Unified capstone packaging all ring identities + explicit `Int` non-vacuity witness |

---

## 3. Pillar 1: ABJ Chiral Anomaly $N_c^2$ Uniqueness & FKS $\eta\text{–}\eta'$ Two-Photon Widths

### 3.1 Tier-1 Proton-Anchored Upstream Inputs (`q0Anchor = "proton"`)

| Quantity | Upstream Source | 12-Digit Value (85-dps in witness) |
|---|---|---|
| $q_0$ | Proton anchor (`#21804`/`#21819`) | `1.10997858275` |
| $\alpha(0)^{-1}$ | QOU Form C | `137.035999174` |
| $f_\pi$ | `#21819` | `92.9656087369 MeV` |
| $m_\rho^{\mathrm{Koszul}}$ | `#21804` | `775.310926377 MeV` |
| $m_\phi^{\mathrm{Koszul}}$ | `#21860` | `1028.29016317 MeV` |
| $y_{\mathrm{Kos}} = m_\rho^{\mathrm{Koszul}} / m_\phi^{\mathrm{Koszul}}$ | `#21860` | `0.753980689640` |
| $y_{\mathrm{GL85}}$ (1-loop ChPT $f_q / f_s$) | `#21819` | `0.762336613586` |

### 3.2 ABJ $\pi^0 \to \gamma\gamma$ $N_c^2$-Scaling Uniqueness Table

Benchmark: PrimEx-II (Larin et al., *Science* 2020) $\Gamma(\pi^0 \to \gamma\gamma) = 7.802 \pm 0.117\;\mathrm{eV}$.

| $N_c$ | Exact Ratio to $N_c = 3$ | $\Gamma_{\mathrm{LO}}(\pi^0 \to \gamma\gamma)$ [eV] | Pull vs PrimEx-II ($\sigma$) |
|---:|---:|---:|---:|
| 1 | $1/9 \approx 0.1111$ | `0.8483817265` | `-59.43 σ` |
| 2 | $4/9 \approx 0.4444$ | `3.393526906` | `-37.68 σ` |
| **3 (LO)** | **$1$** | **`7.635435539`** | **`-1.42 σ`** |
| **3 (NLO, $+4.502\%$)** | **$1$** | **`7.979182847`** | **`+1.51 σ`** |
| 4 | $16/9 \approx 1.7778$ | `13.57410762` | `+49.33 σ` |

### 3.3 FKS $\eta, \eta' \to \gamma\gamma$ Widths & Exact Mixing-Angle-Free Sum Rule (`F1–F6`)

Benchmarks (PDG 2024): $\Gamma(\eta \to \gamma\gamma) = 516 \pm 18\;\mathrm{eV}$, $\Gamma(\eta' \to \gamma\gamma) = 4.34 \pm 0.14\;\mathrm{keV}$. All six arms are reported with `selected = "none"`; `F1–F5` are pure Tier-1 zero-fit QOU inputs (`f_q = f_pi`), while `F6` is a Tier-2 ChPT diagnostic (`f_q = 1.07 f_pi`, Feldmann–Kroll–Stech 1998) isolating the OZI/ChPT decay-constant dressing.

| Arm | Definition | $\phi_{\mathrm{FKS}}$ [deg] | $f_q$ [MeV] | $f_s$ [MeV] | $\Gamma(\eta \to \gamma\gamma)$ [eV] ($\sigma$) | $\Gamma(\eta' \to \gamma\gamma)$ [keV] ($\sigma$) | Norm. Sum Rule | Sum-Rule Residual |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| `F1_WV3_fpi_yKos` | `#21860` WV3 + $f_\pi$ + $y_{\mathrm{Kos}}$ | `41.182` | `92.966` | `123.300` | `531.55` (`+0.86 σ`) | `5.0825` (`+5.30 σ`) | `2.9041081956` | `0e-118` |
| `F2_WV3_fpi_yGL85` | `#21860` WV3 + $f_\pi$ + $y_{\mathrm{GL85}}$ | `40.948` | `92.966` | `121.948` | `534.68` (`+1.04 σ`) | `5.0735` (`+5.24 σ`) | `2.9069238028` | `0e-118` |
| `F3_WV4_fpi_yKos` | `#21860` WV4 + $f_\pi$ + $y_{\mathrm{Kos}}$ | `43.930` | `92.966` | `123.300` | `464.42` (`-2.87 σ`) | `5.4412` (`+7.87 σ`) | **`2.9041081956`** | `0e-118` |
| `F4_Pivotal21819_U3` | `#21819` pivotal $\theta_P$, $U(3)$ | `38.826` | `92.966` | `92.966` | `513.53` (`-0.14 σ`) | `5.4404` (`+7.86 σ`) | `3.0000000000` | `0e-118` |
| `F5_Pivotal21819_yGL85` | `#21819` pivotal $\theta_P$, $y_{\mathrm{GL85}}$ | `38.826` | `92.966` | `121.948` | `587.99` (`+4.00 σ`) | `4.7886` (`+3.20 σ`) | `2.9069238028` | `0e-118` |
| `F6_WV3_FKS107_yKos` | Tier-2 FKS-98 $f_q = 1.07 f_\pi$ | `41.182` | `99.473` | `131.931` | `464.28` (`-2.87 σ`) | `4.4393` (`+0.71 σ`) | `2.5365605692` | `0e-118` |

**Exact Sum-Rule Diagnostic:** Comparing `F1` (`WV3`, $\phi = 41.18^\circ$) and `F3` (`WV4`, $\phi = 43.93^\circ$) confirms `fks_angle_invariance_WV3_vs_WV4_err = 0e-118`. Because the angle-free sum rule at LO $f_q = f_\pi$ (`2.904`) sits above the experimental PDG24 sum rule (`~2.60`), no change in mixing angle $\phi_P$ can simultaneously eliminate the `+5.3 σ` LO $\eta' \to \gamma\gamma$ excess; `F6` demonstrates that the known FKS-1998 ChPT/OZI $f_q \approx 1.07 f_\pi$ dressing moves the normalized sum rule to `2.537` and brings $\Gamma(\eta' \to \gamma\gamma)$ to `4.439 keV` (`+0.71 σ`).

---

## 4. Pillar 2: Knecht–Nyffeler Double-VMD Pseudoscalar-Pole $a_\mu^{\mathrm{HLbL};\pi^0+\eta+\eta'}$

Using the exact 2D Euclidean Knecht–Nyffeler (2002, PRD 65, 073034 Eqs. 6.1–6.8) double-VMD representation $F_{P\gamma^*\gamma^*}(-Q_1^2, -Q_2^2) = F_{P\gamma\gamma} / [(1 + Q_1^2/M_V^2)(1 + Q_2^2/M_V^2)]$ with triangle-split Gauss–Legendre quadrature (`N = 36`, verified against `N = 24` to relative error `4.10e-15`) in both FLINT `arb` (`135` dps) and `mpmath` (`130` dps):

- **Literature Benchmark Reproduction (KN02 Table II, $M_V = 769\;\mathrm{MeV}, f_\pi = 92.4\;\mathrm{MeV}$):** `56.39943118 × 10⁻¹¹` (matching Knecht–Nyffeler Table II `56 × 10⁻¹¹`).
- **QOU Koszul vs Legacy KSRF ($\pi^0$ pole):**
  - QOU `#21804` Koszul $m_\rho = 775.311\;\mathrm{MeV}$, `#21819` $f_\pi = 92.966\;\mathrm{MeV}$: $a_\mu^{\mathrm{HLbL};\pi^0} = 56.28779634 \times 10^{-11}$ (part 1: `54.67444790`, part 2: `1.61334844`; NLO $\pi^0$ width: `58.82187293 × 10⁻¹¹`; `-2.49 σ` vs WP20 `63.0 ± 2.7 × 10⁻¹¹`).
  - Legacy KSRF $m_\rho^{\mathrm{KSRF}} = 826.07\;\mathrm{MeV}$: `60.86305543 × 10⁻¹¹` (strictly larger than Koszul as proved by `vmd_form_factor_strict_monotonicity_in_MV`).

| Arm | $a_\mu^{\pi^0}$ [$10^{-11}$] | $a_\mu^{\eta}$ [$10^{-11}$] (vs WP20) | $a_\mu^{\eta'}$ [$10^{-11}$] (vs WP20) | $a_\mu^{\mathrm{PS}}$ LO [$10^{-11}$] | $a_\mu^{\mathrm{PS}}$ NLO-$\pi^0$ [$10^{-11}$] | vs WP20 PS (`93.8±4.0`) | vs WP20 Tot (`92±18`) | $m_\phi$ Upper Bracket |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `F1_WV3_fpi_yKos` | `56.288` | `15.198` (`-0.79 σ`) | `12.197` (`-1.21 σ`) | **`83.683`** | `86.217` | `-2.53 σ` | `-0.46 σ` | `100.030` |
| `F2_WV3_fpi_yGL85` | `56.288` | `15.287` (`-0.72 σ`) | `12.175` (`-1.22 σ`) | `83.750` | `86.284` | `-2.51 σ` | `-0.46 σ` | `100.133` |
| `F3_WV4_fpi_yKos` | `56.288` | `13.279` (`-2.16 σ`) | `13.058` (`-0.76 σ`) | `82.624` | `85.158` | `-2.79 σ` | `-0.52 σ` | `98.460` |
| `F4_Pivotal21819_U3` | `56.288` | `14.683` (`-1.16 σ`) | `13.056` (`-0.76 σ`) | `84.026` | `86.560` | `-2.44 σ` | `-0.44 σ` | `100.643` |
| `F5_Pivotal21819_yGL85` | `56.288` | `16.811` (`+0.37 σ`) | `11.492` (`-1.58 σ`) | `84.591` | `87.125` | `-2.30 σ` | `-0.41 σ` | `101.380` |
| `F6_WV3_FKS107_yKos` | `56.288` | `13.274` (`-2.16 σ`) | `10.653` (`-2.02 σ`) | `80.216` | `82.750` | `-3.40 σ` | `-0.65 σ` | `94.494` |

**Double-VMD vs LMD+V / Dispersive OPE Note:** Pure double-VMD falls off as $1/Q^4$ on the symmetric diagonal $Q_1^2 = Q_2^2 = Q^2 \to \infty$, whereas the Brodsky–Lepage / Melnikov–Vainshtein QCD OPE requires $1/Q^2$. This accounts for the systematic `~6.7 × 10⁻¹¹` ($\pi^0$) and `~10.1 × 10⁻¹¹` ($\pi^0+\eta+\eta'$) shortfall relative to WP20 dispersive/LMD+V (`63.0` and `93.8 × 10⁻¹¹`), while sitting well within `-0.46 σ` of WP20 total HLbL (`92.0 ± 18.0 × 10⁻¹¹`).

---

## 5. Pillar 3: Complete Zero-Fit QOU Muon $(g-2)_\mu$ Budget (`G1–G6`)

Fixed components (in units of $10^{-11}$):
- $a_\mu^{\mathrm{QED}}$ (5-loop, Aoyama et al.): `116584718.81875`
- $a_\mu^{\mathrm{EW}}$ (1-loop + 2-loop, WP20/WP25): `153.59286947`
- $a_\mu^{\mathrm{HVP,HO}}$ (Tier-2 NLO + NNLO, WP20): `-85.9`
- Experimental benchmarks: Fermilab E989 + BNL world average (2023) `116592059(22) × 10⁻¹¹`; Fermilab E989 final (2025) `116592071.5(14.5) × 10⁻¹¹`.

| Budget Arm | HVP LO Source | $a_\mu^{\mathrm{HVP,LO}}$ [$10^{-11}$] | $a_\mu^{\mathrm{HLbL}}$ [$10^{-11}$] | $a_\mu^{\mathrm{total}}$ [$10^{-11}$] | $\Delta$ vs FNAL 2023 [$10^{-11}$] | $\sigma$ vs FNAL 2023 | $\sigma$ vs FNAL 2025 |
|---|---|---:|---:|---:|---:|---:|---:|
| `G1_QOU_K2_RChTGS_plus_PS_HLbL_F1` | `#21813` $q$-Koszul RChT–GS (`K2`) | `7080.52` | `83.68` (QOU PS) | `116591950.72` | `-108.28` | `-4.92 σ` | `-8.33 σ` |
| `G2_QOU_D3_Regge_plus_PS_HLbL_F1` | `#21837`/`#21883` Regge pole sum (`D3`) | `7057.56` | `83.68` (QOU PS) | `116591927.76` | `-131.24` | `-5.97 σ` | `-9.91 σ` |
| `G3_QOU_K4_mV_RChTGS_plus_PS_HLbL_F1` | `#21805` classical $m_V$ RChT–GS (`K4`) | `7136.20` | `83.68` (QOU PS) | `116592006.39` | `-52.61` | `-2.39 σ` | `-4.49 σ` |
| `G4_QOU_K1_Sakurai_plus_PS_HLbL_F1` | `#21813` Sakurai RChT–GS (`K1`) | `7032.21` | `83.68` (QOU PS) | `116591902.40` | `-156.60` | `-7.12 σ` | `-11.66 σ` |
| `G5_QOU_K2_plus_PS_HLbL_F1_plus_Tier2_nonPS` | `#21813` `K2` + Tier-2 WP25 non-PS/OPE (`+31.82`) | `7080.52` | `115.50` | `116591982.54` | `-76.46` | `-3.48 σ` | `-6.14 σ` |
| `G6_QOU_K4_plus_PS_HLbL_F1_plus_Tier2_nonPS` | `#21805` `K4` + Tier-2 WP25 non-PS/OPE (`+31.82`) | `7136.20` | `115.50` | **`116592038.21`** | **`-20.79`** | **`-0.94 σ`** | `-2.30 σ` |

### Tier-1 vs Tier-2 Boundary & Open-Gap Accounting (`fake_retirements = 0`)
- **Tier-1 (zero-fit QOU):** $q_0$, $\alpha(0)^{-1}$, $f_\pi$, $m_\rho^{\mathrm{Koszul}}$, $m_\phi^{\mathrm{Koszul}}$, $y_{\mathrm{Kos}}$, $y_{\mathrm{GL85}}$, FKS mixing angles (`F1–F5`), ABJ $\Gamma(\pi^0/\eta/\eta' \to \gamma\gamma)$, Knecht–Nyffeler double-VMD $a_\mu^{\mathrm{HLbL};\pi^0+\eta+\eta'}$, and upstream QOU HVP LO (`K1`, `K2`, `K4`, `D3`).
- **Tier-2 (external / diagnostic overlays, explicitly segregated):** QED 5-loop and EW 1L+2L standard values, WP20 HVP HO (`-85.9 × 10⁻¹¹`), FKS-1998 ChPT-dressed $f_q = 1.07 f_\pi$ (`F6`), WP25 non-PS + OPE HLbL remainder (`+31.82 × 10⁻¹¹` in `G5`/`G6`), and experimental benchmarks (PrimEx-II, PDG24, WP20, WP25, FNAL 2023/2025).
- **Honest Verdict:** `qou-d0g7` (`F47`) remains **OPEN** (`fake_retirements = 0`). Closing the remaining `~21–76 × 10⁻¹¹` discrepancy from first principles requires (i) upgrading QOU's double-VMD form factor to an OPE-matched LMD+V / dispersive transition form factor plus QOU-derived pion-loop, axial-vector, and short-distance HLbL contributions, and (ii) resolving the `#21883` discrete-vs-continuum HVP remainder.

---

## Literature

Prior art and corpus/external sources consulted before deriving and formalizing this bridge:

1. **Adler, S. L. (1969).** *Axial-Vector Vertex in Spinor Electrodynamics*, Phys. Rev. **177**, 2426–2438. (Foundational derivation of the ABJ axial anomaly governing $\pi^0 \to \gamma\gamma$ and $N_c^2$ scaling.)
2. **Bell, J. S., & Jackiw, R. (1969).** *A PCAC puzzle: $\pi^0 \to \gamma\gamma$ in the $\sigma$-model*, Nuovo Cimento A **60**, 47–61. (Independent derivation of the chiral anomaly triangle diagram.)
3. **Feldmann, T., Kroll, P., & Stech, B. (1998).** *Mixing and decay constants of pseudoscalar mesons*, Phys. Rev. D **58**, 114006 [arXiv:hep-ph/9802409]. (Quark-flavor FKS $\eta\text{–}\eta'$ mixing scheme, two-photon coupling relations, and $f_q \approx 1.07 f_\pi$ ChPT/OZI dressing.)
4. **Larin, I. et al. [PrimEx-II Collaboration] (2020).** *Precision measurement of the neutral pion lifetime*, Science **368** (6490), 506–509. (Benchmark $\Gamma(\pi^0 \to \gamma\gamma) = 7.802 \pm 0.117\;\mathrm{eV}$.)
5. **Knecht, M., & Nyffeler, A. (2002).** *Hadronic light-by-light corrections to the muon $g-2$: The pion-pole contribution*, Phys. Rev. D **65**, 073034 [arXiv:hep-ph/0111058]. (Exact 2D Euclidean integral representation Eqs. 6.1–6.8 and Table II double-VMD benchmark $a_\mu^{\mathrm{HLbL};\pi^0} = 56 \times 10^{-11}$ at $M_V = 769\;\mathrm{MeV}, f_\pi = 92.4\;\mathrm{MeV}$.)
6. **Aoyama, T. et al. [Muon $g-2$ Theory Initiative] (2020).** *The anomalous magnetic moment of the muon in the Standard Model*, Phys. Rep. **887**, 1–166 [arXiv:2006.04822]. (WP20 benchmarks: $a_\mu^{\mathrm{HLbL};\pi^0} = 63.0(2.7)$, $\eta = 16.3(1.4)$, $\eta' = 14.5(1.9)$, PS sum $= 93.8(4.0)$, total HLbL $= 92(18)$, QED 5-loop, EW 1L+2L, and HVP HO.)
7. **Aliberti, R. et al. [Muon $g-2$ Theory Initiative] (2025).** *The anomalous magnetic moment of the muon in the Standard Model: an update*, [arXiv:2505.21476]. (WP25 total HLbL benchmark $115.5(9.9) \times 10^{-11}$.)
8. **Aguillard, D. P. et al. [Muon $g-2$ Collaboration, Fermilab E989] (2023).** *Measurement of the Positive Muon Anomalous Magnetic Moment to 0.20 ppm*, Phys. Rev. Lett. **131**, 161802 [arXiv:2308.06230]; and final Run 1–6 result (2025), $a_\mu^{\mathrm{exp}} = 116592071.5(14.5) \times 10^{-11}$.
9. **Particle Data Group — Navas, S. et al. (2024).** *Review of Particle Physics*, Phys. Rev. D **110**, 030001. ($\Gamma(\eta \to \gamma\gamma) = 516 \pm 18\;\mathrm{eV}$, $\Gamma(\eta' \to \gamma\gamma) = 4.34 \pm 0.14\;\mathrm{keV}$, pseudoscalar masses.)
10. **QOU Internal Corpus & Upstream Bridges Checked:** Legacy Wave-14 probe `computations/standard_model/pseudoscalar_hlbl_and_muon_g2_bridge_probe.py` (KSRF $m_\rho = 826.07\;\mathrm{MeV}$ baseline), plus upstream PRs `#21804` (Koszul $m_\rho = 775.311\;\mathrm{MeV}$), `#21805` (`K4` classical $m_V$ HVP), `#21813` (`K1`/`K2` RChT–GS HVP), `#21819` ($f_\pi = 92.966\;\mathrm{MeV}$, 1-loop GL85 $f_K/f_\pi$, pivotal $\theta_P$), `#21837` (`D3` Regge pole-sum HVP), `#21860` (Witten–Veneziano FKS $\eta\text{–}\eta'$ mixing `WV3`/`WV4`, $m_\phi^{\mathrm{Koszul}}$), and `#21883` (Poisson/Fricke $S$-duality discrete-to-continuum HVP bridge `qou-d0g7` / `F47`).
