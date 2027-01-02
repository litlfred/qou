# Audit & Preregistration: Unified F-Table Gaps `F3` (Doublet-Mean $O(h^4)$ Normalization) & `F10` (Two-Sector Hodge-Dual PMNS & Type-I Seesaw Closure)

- **Date:** 2026-12-30
- **Branch:** `antigravity/w4-f3-f10-neutrino-closure-2026-12-30`
- **Mission:** Close all derivable Stage-`T2` `[CommRing R]` structure in Open F-Table Gaps **`F3`** and **`F10`** (Neutrino Sector), unifying `#21770`, `#21809`, and `F3BringDoubletMeanSelection` without duplicating theorems or making fake retirements.
- **Epistemic Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`.
- **Honest Non-Retirement & Quarantine Boundary (`fake_retirements = 0`):**
  - **`F3`:** Proves the exact Bring/Koszul $O(h^4)/O(h^6)/O(h^8)$ alternating normalization sandwich `4 h² - h⁴ < r_inv < 4 h² - h⁴ + h⁶/4 < r_0 < r_mul` and exact `m_1`-suppression law `(1 - r_1²)(r² - R_ν) = r_1²(1 - r²) > 0`, while honestly quarantining the continuum `τ_Φ`-readout premise selecting `k = -1` via zero-global-instance `F3ContinuumNormalizationPremise`.
  - **`F10`:** Unifies `#21809`'s two-sector Hodge-dual PMNS (`a_ν`-invariant Jarlskog, exact pure-`1-2` lower-octant lock `s_23 = (1 - 2 s_13)/(2 - 2 s_13) < 1/2`, exact `2-3` skew-Cayley octant-flip sign identity) with `#21770`'s normal-ordering Type-I seesaw (`M_ν = -m_D^T M_R^{-1} m_D`, exact `2×2` determinant identity `M_1 M_2 det(M_ν) = (det m_D)²`, exact `F3`–`F10` lock `m_{D,2}²/m_{D,3}² = m_{ν,2}/m_{ν,3}`, and exact seesaw-scale invariance of all dimensionless mass ratios under `M_R → λ M_R`), while honestly quarantining the irreducible absolute heavy Majorana scale `M_R` (Volume II) and the DUNE/Hyper-K-decidable `2-3` octant bit via zero-global-instance `F10SeesawScaleAndOctantPremise`.

## Literature

Prior work in the repository and published external physics literature checked before derivation:

1. **Frozen upstream witnesses & F-table record landed on `origin/main`:**
   - `folio/meqou-foundations/introduction/intro-named-choices.md` (lines 85 & 90): exact open specifications of `F3` and `F10`.
   - `computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json` (`#21770`): 5 zero-fit normal-ordering neutrino mass arms & `r_ν = Δm²_21 / Δm²_31`.
   - `computations/standard_model/hodge-dual-pmns-and-baryon-pion-cloud-bridge.witness.json` (`#21809`): two-sector Hodge-dual PMNS arms (`Hodge_Cup_A_upper`, `Hodge_Cup_C_upper`, `Hodge_Cup_G_lower_stage4A`, `Hodge_Pure_12_exact_theorem_point`, `Single_Sector_Hodge_Obstruction_Control`) & `N70` seesaw anchors.
   - `computations/standard_model/f3-bring-doublet-mean-selection.witness.json`: custodial bidoublet `k ∈ Z` classification of `r_k(q) = 4 h² μ_Φ^k`.
   - `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (`#21857`): proton-pinned `q_0`.

2. **External published physics literature (Comparison Boundary & Theoretical Foundations):**
   - **Type-I Seesaw & Neutrino Mixing:**
     - P. Minkowski, Phys. Lett. B **67**, 421 (1977); T. Yanagida, KEK-79-18 (1979); M. Gell-Mann, P. Ramond, and R. Slansky, *Supergravity* (1979); R. N. Mohapatra and G. Senjanović, Phys. Rev. Lett. **44**, 912 (1980).
     - B. Pontecorvo, Sov. Phys. JETP **6**, 429 (1957); Z. Maki, M. Nakagawa, and S. Sakata, Prog. Theor. Phys. **28**, 870 (1962).
     - P. F. Harrison, D. H. Perkins, and W. G. Scott, Phys. Lett. B **530**, 167 (2002) (Tri-Bimaximal mixing `U_TBM`).
     - C. Jarlskog, Phys. Rev. Lett. **55**, 1039 (1985) (rephasing-invariant CP measure `J_CP`).
     - S. F. King, JHEP **08**, 105 (2005); C. H. Albright and W. Rodejohann, Eur. Phys. J. C **62**, 599 (2009) (`TM_1`/`TM_2` sum rules).
   - **Global Neutrino Oscillation Data (`NuFIT 6.0`):**
     - I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, J. P. Pinheiro, and T. Schwetz, *NuFit-6.0: updated global analysis of three-flavor neutrino oscillations*, JHEP **12**, 216 (2024) (`IC24` with SK-atm: `Δm²_21 / Δm²_31 = 0.0298 ± 0.0008`, `sin²θ_13 = 0.02195 ± 0.00058`, `sin²θ_12 = 0.308 ± 0.012`, `sin²θ_23 = 0.561^{+0.012}_{-0.015}`; `IC19` without SK-atm: `Δm²_21 / Δm²_31 = 0.0295 ± 0.0008`, `sin²θ_23 = 0.470^{+0.017}_{-0.013}`).

## Exact Stage-`T2` Lean Companion & Preregistered Claims

Companion Lean 4 module: [`F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/F3F10NeutrinoDoubletMeanPMNSAndSeesawClosureBridge.lean).

1. **§1 `F3` Doublet-Mean $O(h^4)$ Bring/Koszul Normalization & `m_1`-Suppression (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `f3_oh4_koszul_normalization_and_alternating_sandwich`: proves `[2]_q² = 4 + h²`, `r_mul - r_0 = h⁴`, `(4 + h²)(r_0 - r_inv) = 4 h⁴`, exact Koszul remainders `(4 + h²)(r_inv - (4 h² - h⁴)) = h⁶` and `(4 + h²)(16 h² - 4 h⁴ + h⁶ - 4 r_inv) = h⁸`, exact geometric-mean lock `r_inv * r_mul = r_0²`, upward asymmetry `(4 + h²)(r_inv + r_mul - 2 r_0) = h⁶ > 0`, and strict 5-term alternating sandwich `4(4 h² - h⁴) < 4 r_inv < 16 h² - 4 h⁴ + h⁶ < 4 r_0 < 4 r_mul` for `0 < h² < 4`.
   - `f3_mass_splitting_ratio_m1_suppression_and_monotonicity`: proves `(1 - r_1²)(r² - R_ν) = r_1²(1 - r²) > 0` (`R_ν < r²`) and strict ordering `R_ν(r_A) < R_ν(r_B)` whenever `r_A < r_B`.
2. **§2 `F10` Two-Sector Hodge-Dual PMNS Angles, Lower-Octant Lock, `2-3` Octant Flip, & Jarlskog `a_ν`-Invariance:**
   - `f10_hodge_dual_12_lower_octant_and_jarlskog_lock`: proves `(1 - s_13)(1 - 2 s_23) = s_13 → 2 s_23 < 1` (pure `1-2` mixing is strictly locked to the lower octant `s_23 < 1/2`), and exact `a_ν`-invariance of `3 D_e² J`.
   - `f10_skew_cayley_23_octant_flip_identity`: proves exact cleared `2-3` skew-Cayley octant-asymmetry transformation `D_c² (|u'|² - |v'|²) = ((1 - c²)² - 4 c²)(|u|² - |v|²) + 4 c (1 - c²)(2 Re(u v̄))` showing `c → -c` reverses the cross-term sign across `s_23 = 1/2`.
3. **§3 `F10` Type-I Seesaw `M_ν = -m_D^T M_R^{-1} m_D` Closure, Scale Invariance & `F3`–`F10` Lock:**
   - `f10_typeI_seesaw_2x2_determinant_identity`: exact cleared `M_1 M_2 (M_ν11 M_ν22 - M_ν12²) = (a d - b c)²` over any `[CommRing R]`.
   - `f10_typeI_seesaw_3x3_scale_invariance_and_f3_link`: proves `m_{D,3}² m_{ν,2} = m_{D,2}² m_{ν,3}` under degenerate `M_R` (linking `F3` directly to `F10`), and exact invariance of `m_{ν,2}/m_{ν,3}`, `m_{ν,1}/m_{ν,3}`, and `Δm²_21/Δm²_31` under arbitrary `M_R → λ M_R` (`λ > 0`).
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**

## Preregistered Falsification Assertions (120-dps Output, Dual FLINT 160 dps + mpmath 150 dps, Zero Quadrature)

1. `sympy_all_five_stage_t2_ring_defects_zero`: All five exact polynomial Stage-`T2` defects equal `0`.
2. `flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135`: Max relative discrepancy across all `61` certified quantities is `3.697e-146` (`< 1e-135`, `0` quadrature calls).
3. `f3_oh4_koszul_alternating_sandwich_and_m1_suppression_certified`: Certify exact 5-term Koszul sandwich at `q_0`, exact `O(h^6)` and `O(h^8)` remainders, and exact `R_ν(k=-1) < R_ν(k=0) < R_ν(k=+1)` + `m_1`-suppression across all 5 `#21770` arms.
4. `f10_full_3x3_hodge_pmns_unitarity_jarlskog_invariance_and_octant_flip`: Certify `3×3` skew-Cayley PMNS unitarity `< 1e-145` across all 5 `#21809` arms, exact `a_ν`-invariance of `J_CP` across 4 distinct `a_ν` values to `< 1e-145`, exact pure-`1-2` lower-octant lock `s_23 = 0.48925455`, and exact `< 1e-80` cross-certification with `#21809`.
5. `f10_seesaw_2x2_3x3_determinant_scale_invariance_and_f3_dirac_ratio`: Certify `2×2` and `3×3` Type-I seesaw closure `< 1e-145`, exact `R_ν` invariance across `M_R ∈ {Λ_13, M_{N_R}^{2L}, Λ_14}`, and `F3`–`F10` Dirac mass ratio `m_{D,2}/m_{D,3} = 4 h_0/[2]_q = 0.415855...`.
6. `anti_fit_and_honest_non_retirement`: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
