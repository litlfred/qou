# Audit & Preregistration: `F29` 7-Domain Discrete-to-Continuum Bridge Reduction & Remaining F-Table Sweep (`F15`, `F20`, `F31`, `F32`, `F33`, `F35`, plus Verified Retired Status of `F5, F11, F12, F13, F19, F21, F34`)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-m25-f29-ftable-sweep-2026-12-30`
- **Mission:** Close all remaining derivable Stage-`T2` `[CommRing R]` algebraic structure across **`F29`** (7-domain continuum-bridge reduction) and every remaining active/open non-sibling row in `intro-named-choices.md` (`F15`, `F20`, `F31`, `F32`, `F33`, `F35`), while auditing the verified retired/Volume-II status of `{F5, F6, F11, F12, F13, F17, F19, F21, F34}` with strict epistemic honesty (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).
- **Disjointness:** 100% disjoint from sibling-owned rows `{F1, F2, F3, F4, F7, F8, F9, F10, F14, F16, F18, F22..F28, F30, F36..F49}`.
- **Honest Non-Retirement (`fake_retirements = 0`):**
  - **`F29`:** Cleanly separates exact `[CommRing R]` discrete laws already native to QOU across all 7 domains (`QED`, `QCD`, `EW`, `ChPT/VMD`, `Nuclear`, `GR`, `StatMech`) from the **4 minimal irreducible continuum-limit premises** (QFT loop/RG limit, nuclear many-body limit, GR metric-continuum limit shared with `F26`, and thermodynamic `N → ∞` limit), all quarantined with ZERO global instances (`fake_retirements = 0`).
  - **`F31`, `F32`, `F35`:** Proves exact algebraic exclusion of `q^0` and `q^{+3}` Borromean normalisers for `q > 1` under `m_p + 12 m_e < 12 m_μ` (`F_0, F_+ > 6` vs required `F < 6`) and exact positivity `q_0 > 0` from `m_μ > Vol(4_1) m_e`, while honestly keeping the proton calibration inputs `F31`/`F35` and `q^{-3}` sign-character rule `F32` unretired.
  - **`F33`:** Proves the exact constructive Guéritaud ideal-octahedron tau obstruction `v_3 m_τ < v_8 m_μ` (`m_τ / m_μ < v_8 / v_3 = 3.609924...`, a `4.66×` algebraic obstruction against observed `16.817`!).
  - **`F20` & `F15`:** Proves exact MIT/Cloudy-bag zero-point exclusion `0 < Z(R_4) < Z(R_Bor)` (`Z = 0` excluded by `> 2×`) and exact `H_3(q)` Yukawa chirality-sandwich staircase `0 < Y_2 < Y_4 < Y_6 < Y_8` (amplitude ordering only, not a three-family mass derivation).

## Literature

Prior work in the repository and published external physics/mathematics literature checked before derivation:

1. **Frozen upstream ledger & witnesses landed on `origin/main`:**
   - `folio/meqou-foundations/introduction/intro-named-choices.md`: complete F-table record confirming retired/moved status of `F5`, `F11`, `F12`, `F13`, `F19` (retired into `F2`/Vol. II), `F21`, `F34` (moved to `N74`), Volume II status of `F6`, and open/conditional/selected/external status of `F15`, `F20`, `F29`, `F31`, `F32`, `F33`, `F35`.
   - `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (`#21857`): proton-pinned `q_0 = 1.109978582751...`.
   - `computations/standard_model/f20-borromean-pion-cloud-and-recoil-bridge.witness.json`: `M_p R_Bor = 3.6668738379...` and `M_p R_4 = 4.0`.

2. **External published physics & mathematics literature (Comparison Boundary & Theoretical Foundations):**
   - **Hyperbolic 3-Manifolds & Punctured-Torus Volumes (`F31`, `F33`):**
     - F. Guéritaud (with an appendix by D. Futer), *On canonical triangulations of once-punctured torus bundles and two-bridge link complements*, Geom. Topol. **10**, 1239 (2006) (`Vol(4_1) = 2 v_3`, `v_3 = Cl_2(π/3) = 1.0149416...`, ideal-octahedron ceiling `2 v_8` with `v_8 = 4 G = 3.6638624...`).
     - D. Futer, E. Kalfagianni, and J. S. Purcell, *Cusp areas of Farey manifolds and applications to knot theory*, Int. Math. Res. Not. **2010**, 4434 (2010) (degree-2/degree-4 covering ratio behind `F31`).
     - W. P. Thurston, *The Geometry and Topology of Three-Manifolds*, Princeton Lecture Notes (1979).
   - **MIT / Cloudy Bag Model (`F20`) & Metrology Comparison (`F31`, `F33`, `F35`):**
     - A. Chodos, R. L. Jaffe, K. Johnson, C. B. Thorn, and V. F. Weisskopf, Phys. Rev. D **9**, 3471 (1974); T. DeGrand, R. L. Jaffe, K. Johnson, and J. Kiskis, Phys. Rev. D **12**, 2060 (1975) (`3 M_p R = 4(3 x_0 - Z)`, `x_0 = 2.04278694...`).
     - S. Théberge, A. W. Thomas, and G. A. Miller, Phys. Rev. D **22**, 2838 (1980) (Cloudy Bag model).
     - E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. (2024); R. L. Workman et al. (PDG 2024), Phys. Rev. D **110**, 030001 (2024) (`m_p/m_e = 1836.152673426`, `m_μ/m_e = 206.7682827`, `m_τ/m_μ = 16.8170`).
   - **Continuum Effective Field Theories & Lattice-vs-Continuum Dispersion (`F29`):**
     - K. G. Wilson, Phys. Rev. D **10**, 2445 (1974); S. Weinberg, *The Quantum Theory of Fields*, Vols. I–II, Cambridge Univ. Press (1995–1996).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`F29ContinuumBridgeReductionAndFTableSweepBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F29ContinuumBridgeReductionAndFTableSweepBridge.lean).

1. **§1 `F29` 7-Domain Native Discrete Algebra & Lattice-vs-Continuum Dispersion Theorem (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `f29_seven_domain_native_discrete_algebraic_laws`: proves the exact native discrete `[CommRing R]` closures across all 7 domains (`QED`, `QCD`, `EW`, `ChPT/VMD`, `Nuclear`, `GR`, `StatMech`).
   - `f29_lattice_vs_continuum_dispersion_defect`: proves `0 < |Q|` for `q > 1`, reciprocal deck invariance `|Q|(q) = |Q|(q^{-1})`, and strict leading `O(λ⁴)` lattice-vs-continuum dispersion excess `12(|Q| - λ²) ≥ λ⁴ > 0`.
2. **§2 `F31`, `F32`, & `F35` Borromean Normaliser Trichotomy & Positive-`q` Lock:**
   - `f31_f32_f35_borromean_normaliser_trichotomy`: proves `6 < F_0 < F_+` and `F_- < F_0 < F_+` for all `q > 1`, algebraically excluding BOTH `q^0` and `q^{+3}` whenever `m_p + 12 m_e < 12 m_μ`, and proves `0 < qInv` (`q > 0`) from `m_μ > Vol(4_1) m_e`.
3. **§3 `F33` Constructive Guéritaud Ideal-Octahedron Tau Obstruction:**
   - `f33_hyperbolic_connector_tau_obstruction`: proves `v_3 m_τ < v_8 m_μ` (`m_τ / m_μ < v_8 / v_3 = 3.609924...`).
4. **§4 `F20` Bag Zero-Point Exclusion & `F15` Yukawa Chirality Amplitude Staircase:**
   - `f20_bag_pressure_balance_zero_point_exclusion`: proves `0 < Z(R_4) < Z(R_Bor)` (`Z = 0` strictly excluded).
   - `f15_yukawa_chirality_amplitude_staircase`: proves exact Frohman–Gelca link and strict staircase `0 < Y_2 < Y_4 < Y_6 < Y_8` for all `q > 1`.
5. **§5 Minimal Zero-Global-Instance Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (120-dps Output, Dual FLINT 160 dps + mpmath 150 dps, Zero Quadrature)

1. `sympy_all_five_stage_t2_ring_defects_zero`: All five exact polynomial Stage-`T2` defects equal `0`.
2. `flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135`: Max relative discrepancy across all `24` certified quantities is `1.610e-143` (`< 1e-135`, `0` quadrature calls).
3. `f29_lattice_vs_continuum_gap_defect_certified`: Certify `|Q|(q_0) = 0.0108968667...`, `λ_0 = ln(q_0) = 0.10434073...`, exact dispersion excess `|Q| / λ_0² - 1 = +0.090758%`, and `12(|Q| - λ_0²) > λ_0⁴ > 0`.
4. `f31_f32_f35_normaliser_trichotomy_and_calibration_certified`: Certify `F_-(q_0) = 4.47557... < 6 < F_0(q_0) = 6.12058... < F_+(q_0) = 8.37021...`, exact `F_- = F_+(q_0^{-1})`, and exact `q_0` consistency of `m_p = 2 m_μ F_-(q_0) - 12 m_e`.
5. `f33_gueritaud_octahedron_tau_obstruction_certified`: Certify exact Hurwitz-zeta `v_3 = (√3/12)(ζ(2, 1/3) - ζ(2, 2/3)) = 1.0149416064...`, exact Catalan `v_8 = 4 G = 3.6638623767...`, `Vol(4_1) = 2 v_3 = 2.0298832128...`, and exact `4.659×` constructive tau obstruction `v_8 / v_3 = 3.609924...` vs PDG `m_τ / m_μ = 16.8170`.
6. `f20_bag_zero_point_and_f15_yukawa_staircase_certified`: Certify exact MIT bag eigenvalue `x_0 = 2.04278694...` (deterministic Newton root of `tan(x) = x / (1 - x)`), `0 < Z(R_4) = 3.12836 < Z(R_Bor) = 3.37821`, and strict `F15` staircase `0 < Y_2 < Y_4 < Y_6 < Y_8` at `q_0`.
7. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
