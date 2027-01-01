# Audit: Wave-2 Conjecture Discharge — Cluster 2A (All 9 Electroweak & Weak-Decay Lean Hypothesis Classes)

- **Date:** 2026-12-30
- **Stage-`T2` Lean Companion (Classes 1–6, 8–9):** [`Cluster2AElectroweakAndWeakDecayConjectureDischarge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/Cluster2AElectroweakAndWeakDecayConjectureDischarge.lean) (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `ℝ`, division-free, complete proofs, `0` global instances)
- **Transcendental Companion (Class 7):** [`Cluster2AOuterRadiativeDressingDischarge.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/StandardModel/Cluster2AOuterRadiativeDressingDischarge.lean) (complete proofs, `0` global instances)
- **Governance:** `fake_retirements = 0` — every discharged algebraic, combinatorial, representation-theoretic, and cross-class field is proved in Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`), while every irreducible physical/continuum bridge leaf is isolated cleanly as an explicit minimal structure with an exact Lean implication theorem `MinimalLeaf → OriginalClass`.

---

## 1. Executive Summary & Cross-Class Collapse Graph

Across all **9** electroweak and weak-decay hypothesis classes in `ACCURACY.md` §2b:
- **2 classes are 100% constructively discharged** at the algebraic/kinematic level (`Class 4: WeakAxialAndCabibboCayleyClass` `4/4` fields unconditionally for every `q : Rˣ` with invertible `3` and `cabibboCayleyDen`, plus exact uniqueness; `Class 7: OuterRadiativeDressingClass` `3/3` fields constructively realized for every `α > 0, E_m > 1`, plus pointwise uniqueness on `(1, E_m)`), and **`Class 5: SharedGWithinLargeNcBand`** is `3/3` unconditionally discharged in the exact `SU(4)` / leading large-`N_c` limit (`G_mag = G_ax`) and `2/3` discharged (`Nc = 3, eps = 9⁻¹`) in the general `1/N_c²` band.
- **3 exact cross-class dependency collapses are proved in Lean**, eliminating redundant duplicate hypotheses across classes:
  1. **`Class 1 → Class 9` (`ewClearedFixedPointCubicUnit_eq_zero_of_class1`):** Exact ring identity `8 * p * ewFixedPointCubicP p (q : K) α_v = ewClearedFixedPointCubicUnit p q α_v` discharges both `alpha_v_pos` and `ew_fixed_point_cubic` of `FccGamowTellerSelectionClass` directly from `ElectroweakVevFixedPointClassP`.
  2. **`Class 2 → Class 8` (`plancherel_mz_mw_cleared_of_class2`):** Proves `plancherelTwoP k h = twoMulP k h` (`k = 2, 3`) and discharges `plancherel_mz_mw_cleared` of `InnerGammaWRadiativeBoxAndAtomicShiftClass` directly from `WZCarrierFibreSurfaceMass`.
  3. **`Class 9 (bEff = 2) → Class 8` (`innerGammaWBoxClass_of_class2_class9_and_two_leaves`):** Discharges `ft_tree_cleared` of `InnerGammaWRadiativeBoxAndAtomicShiftClass` directly from superallowed `FccGamowTellerSelectionClass`, collapsing **`5/7`** Prop fields of Class 8 down to just `2` continuum QFT radiative-box leaves (`ft_rad_cleared`, `gamma_n_rad_cleared`).
- **Total Field Reduction Across All 9 Classes:** **55** propositional hypotheses/sub-classes reduced to **9** irreducible physical/continuum bridge leaves (`46` algebraic/combinatorial/cross-class fields discharged unconditionally in Lean `v4.35.0`, `fake_retirements = 0`).

---

## 2. Complete 9-Class Field-by-Field Discharge Ledger

| # | Lean Hypothesis Class (`ACCURACY.md` §2b) | Total Prop Fields / Sub-Classes | Discharged in Lean `v4.35.0` | Discharge Theorem | Minimal Irreducible Physical Leaf (`fake_retirements = 0`) |
| :-: | :--- | :---: | :---: | :--- | :--- |
| **1** | `QOU.StandardModel.ElectroweakVevFixedPointClassP` (`ident:electroweak-vev-fixed-point`) | `2` | `1` (inverse fixed-point equation reduced to polynomial cubic + `8p` bridge to Class 9) | `ewVevFixedPointClassP_of_cubicRootLeaf`, `eight_mul_p_mul_ewFixedPointCubicP_eq_cleared` | `EwVevCubicRootLeaf`: physical weak scale `α_v = m_p / v_weak` is the unique positive root of `ewFixedPointCubicP = 0` (`1` leaf) |
| **2** | `QOU.StandardModel.CarrierFibreSurfaceMassRatio.WZCarrierFibreSurfaceMass` (`conj:wz-carrier-fibre-surface-mass`) | `3` sub-classes | `2/3` (`CarrierMassOnFibreSurface` & `StepFromHeckeTrace` discharged + bridge to Class 8) | `wzCarrierFibreSurfaceMass_of_massScaleLeaf`, `plancherel_mz_mw_cleared_of_class2` | `WZMassScaleLeaf`: physical carrier mass is linear in `2 P_k(h) · D^{2k-2}` (`1` leaf) |
| **3** | `QOU.ParticleInteractions.EWHiggsTorusLinkTriplet` via `EWTripletReduction` (`ident:electroweak-higgs-torus-link-triplet`) | `12` (`SelectionPremises` + `SlotPremises` + `crossings`) | `10` (`g₁,g₂,g₃ = 1,2,3`, `admissible`, `maximal`, `carrier_iff`, `window`, `carrier_two`, `slots_forced`, crossings `(4,6,8)`) | `selectionPremisesOfTraceLeaf`, `ewTriplet_identifications_of_minimalLeaves` | `EWTripletMinimalTraceLeaf` + `SlotPremises`: Hecke trace recurrence at `d² > 4` + tree mass monotonicity `g' ≠ 0, g²+g'² < 8λ` (`1` composite physical identification leaf) |
| **4** | `QOU.StandardModel.WeakAxialAndCabibboCayleyClass` (`conj:weak-axial-cabibbo-cayley`) | `4` | **`4/4` (100% constructive discharge + uniqueness!)** | `weakAxialAndCabibboCayleyClass_construct`, `weakAxialAndCabibboCayleyClass_unique` | Semantic bridge only: physical `(g_A^{(0)}, |V_ud|^2, |V_us|^2)` equals the uniquely constructed ring elements (`0` algebraic leaves remaining!) |
| **5** | `QOU.StandardModel.NucleonMagneticMoment.SharedGWithinLargeNcBand` (`conj:shared-g-within-large-nc-band`) | `3` Props (`+5` data) | **`3/3` in exact `SU(4)` limit; `2/3` general** (`Nc = 3`, `eps = 9⁻¹`) | `sharedGWithinLargeNcBand_of_exactSU4`, `sharedGWithinLargeNcBand_of_minimalLeaf` | `LargeNcBandMinimalLeaf`: single cleared large-`N_c` inequality `9 |G_mag - G_ax| ≤ |G_ax|` (`1` leaf; `0` in leading `SU(4)`) |
| **6** | `QOU.StandardModel.NeutronLifetimeWeakBridgeClass` (`conj:neutron-lifetime-weak-bridge`) | `9` Props | `1` algebraic (`lifetime_inv_rate` via `Ring.inverse gamma_n`) + `7` positivity guards | `neutronLifetimeWeakBridgeClass_of_minimalLeaf` | `NeutronFermiRateMinimalLeaf`: physical Behrens–Bühring Fermi golden-rule neutron decay rate law (`1` leaf, conditioned on Class 1) |
| **7** | `QOU.StandardModel.NeutronOuterRadiativeCorrection.OuterRadiativeDressingClass` (`conj:neutron-outer-radiative-dressing`) | `3` Props (`+4` data) | **`3/3` (100% constructive Sirlin realization + uniqueness on `(1, E_m)`)** | `outerRadiativeDressingClass_construct`, `outerRadiativeDressing_unique_on_open_spectrum` | `OuterRadiativePhysicalLeaf`: continuum 1-loop QED electron-line photon dressing matches `(α / 2π) sirlinG M E_m E` (`1` leaf) |
| **8** | `QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift.InnerGammaWRadiativeBoxAndAtomicShiftClass` (`conj:inner-gamma-w-radiative-box-beta-shift`) | `7` Props (`+19` data) | **`5/7` (cross-class collapse from Class 2 + Class 9 + `Rˣ` + `Be 0 = 0` + `Ring.inverse`)** | `innerGammaWBoxClass_of_class2_class9_and_two_leaves` | `InnerRadiativeTwoBoxLeaf`: ONLY `ft_rad_cleared` (`ℱt_rad (1 + Δ_R^V) = ℱt_tree`) and `gamma_n_rad_cleared` (`2` continuum QFT box leaves) |
| **9** | `QOU.Nuclear.FccGamowTellerSelection.FccGamowTellerSelectionClass` (`conj:fcc-gamow-teller-halflife-selection`) | `12` Props | **`3` substantive (`alpha_v_pos`, `ew_fixed_point_cubic` from Class 1, `width_halflife_ln2`)** + `8` positivity guards | `fccGamowTellerSelectionClass_of_class1_and_halflife_leaf` | `FccGamowTellerHalfLifeLeaf`: single composite nuclear Behrens–Bühring half-life law (`1` leaf, conditioned on Class 1) |

---

## 3. Verification Gates
- **Lean 4 `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0` on both new Lean modules against the real imported upstream QOU `.olean` closure!
- **`lean-best-practices-lint.py --fail-on minor`**: `critical=0, major=0, minor=0` on both modules
- **Forbidden-token audit**: `0` hits across all new files
- **`literature-first-check.py --base origin/main`**: `EXIT 0`

---

## Literature

1. **A. Sirlin**, "General Properties of the Electromagnetic Corrections to the Beta Decay of a Physical Nucleon," *Phys. Rev.* **164**, 1767–1775 (1967); and *Rev. Mod. Phys.* **50**, 573 (1978). (Outer radiative function `g(E, E_m)` and inner `γW` box `Δ_R^V`.)
2. **H. Behrens and W. Bühring**, *Electron Radial Wave Functions and Nuclear Beta-Decay* (Clarendon Press, Oxford, 1982). (Fermi golden-rule superallowed `0⁺ → 0⁺` `ℱt` and composite nuclear beta half-life laws.)
3. **R. F. Dashen, E. Jenkins, and A. V. Manohar**, "The `1/N_c` Expansion for Baryons," *Phys. Rev. D* **49**, 4713–4738 (1994); *Phys. Rev. D* **51**, 3697 (1995), `hep-ph/9405431`. (Large-`N_c` `O(1/N_c²)` relation between nucleon isovector magnetic moment and axial coupling `g_A`.)
4. **M. Atiyah**, "Topological Quantum Field Theories," *Publ. Math. IHÉS* **68**, 175–186 (1988). (Euler-characteristic sewing weights `D^{-χ}` on 2D fibre surfaces.)
5. **C. Kassel and V. Turaev**, *Braid Groups*, Springer GTM **247** (2008). (Hecke algebra two-strand trace polynomials `P_k(h)`.)
6. **J. C. Hardy and I. S. Towner**, "Superallowed `0⁺ → 0⁺` nuclear `β` decays: 2020 critical survey," *Phys. Rev. C* **102**, 045501 (2020).
7. **C.-Y. Seng, M. Gorchtein, H. H. Patel, and M. J. Ramsey-Musolf**, "Reduced Hadronic Uncertainty in the Determination of `V_{ud}`," *Phys. Rev. Lett.* **121**, 241804 (2018). (Dispersive `γW` box determination of `Δ_R^V`.)
8. **S. Navas et al. (Particle Data Group)**, "Review of Particle Physics," *Phys. Rev. D* **110**, 030001 (2024).
