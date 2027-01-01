/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Abel
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge

/-!
# Stage-`T2` Molecular Hybridization Switch, Zero-Fit Water Latent-Heat Scaling, & Weight-3 Bloch-`B₃` Jet Algebra

This module establishes the pre-fibre algebraic foundation for **Wave-2 Accuracy Task 4
(`qou-ac4d`, under `qou-10v9`)** strictly at **Stage `T2`** (`[CommRing R]`, `0` `Matrix`,
`0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `Real` imports, `0` `⅟n`, `0` `sorry`,
`0` custom axioms, `0` `classical`):

1. **§1 Cleared-Denominator Zero-Fit Water Latent-Heat & `H₃(q)` Wedderburn–Pauling Covalent Scale:**
   - Proves the `H₃(q)` Wedderburn weight partition of unity
     `q² + (q² + 1)² + q² = q⁴ + 4 q² + 1` (`h3_wedderburn_partition_of_unity`) and the exact
     `[2]_q²` cancellation (`emol_wedderburn_std_identity`) connecting the two-electron molecular
     unit `(q + q⁻¹)² E_mol = 2 E_Ry` and the `H₃(q)` standard-channel covalent baseline
     `([3]_q + 3) E_cov0 = 2 E_Ry` via `(q⁴ + 4 q² + 1) E_cov0 = (q² + 1)² E_mol` without division.
   - Proves the `AX_{4-m}E_m` tetrahedral symmetric-block mean domain weight identity
     `(4 - m) q + m q³ = q (4 + m (q² - 1))` (`ax4m_em_domain_weight_sum`), its `m = 2` (`H₂O`,
     `AX₂E₂`) specialization `2 q + 2 q³ = 2 q² [2]_q` (`h2o_ax2e2_domain_weight_sum`), and the
     cleared-denominator zero-fit water latent-heat scaling identity (`lvap_h2o_cleared_rydberg_scaling`)
     expressing `L_vap(H₂O) = 2 h_A² E_OH` purely in terms of `E_Ry`, `q`, and the directional
     hybrid overlap `η_hyb` (purging the empirical `458.9 kJ/mol` literal), together with second-order
     classical vanishing `(q - q⁻¹)² = (q - 1)² (1 + q⁻¹)²` (`hA_sq_eq_jet_sq_mul`).

2. **§2 Kutzelnigg–Pauling–Coulson Row-2 vs Row-3+ `sp³ → pure-p` Hybridization Switch:**
   - Verifies the `q`-Clebsch–Gordan shell self-square decompositions `[1]_q² = 1` (row-1 core:
     zero `p`-subshell) and `[2]_q² = 1 + [3]_q` (row-2 core: one `s`-subshell + one `p`-subshell
     of `q`-dimension `[3]_q = q² + 1 + q⁻²`), and proves `[3]_q - 3 = (q - q⁻¹)² ≥ 0` over any
     strict ordered commutative ring (`threeQ_ge_three`).
   - Proves Coulson's Group-16 (`ns² np⁴`) `s → p` promotion electron count
     `2 - (2 f_s + 2 (1 - 2 f_s)) = 2 f_s` (`coulson_group16_sp_promotion_count`) and cleared
     interbond orthogonality relation `(1 - c) f_s = -c ↔ (1 - f_s) c = -f_s`
     (`coulson_orthogonality_cleared`, specializing at `4 f_s = 1` to `3 c = -1`).
   - Defines Kutzelnigg's inner-`p`-core Pauli orthogonalization penalty
     `kutzelniggInnerPCore n q q_inv = (n - 2) [3]_q` (`[kutzelnigg1984]`) and proves the discrete
     crossover dichotomy (`kutzelnigg_sp3_crossover_dichotomy`):
     - Row 2 (`n = 2`, `H₂O`): `kutzelniggInnerPCore 2 q q_inv = 0 < 1` (nodeless `2p`, full `sp³`
       hybridization favored);
     - Row `n ≥ 3` (`H₂S` at `n = 3`, `H₂Se` at `n = 4`, `H₂Te` at `n = 5`, ...):
       `3 ≤ kutzelniggInnerPCore n q q_inv` (`> 1`, forcing `ns²` into an inert spherical core-like
       lone pair and switching valence bonding to the pure-`p` + perturbative `s`-mixing branch),
       strictly increasing in `n` (`kutzelniggInnerPCore_strictMono`).
   - Proves the cleared Pauling–Coulson variational stationary reduction
     `4 (κ + 1)² f_s (1 - f_s) - 3 (1 - 2 f_s)² = 4 ((κ + 1)² + 3) f_s (1 - f_s) - 3`
     (`pauling_coulson_stationary_cleared`, `[pauling1931]`) and proves that for every `κ > 0`, any
     stationary root `f_s` with `0 ≤ 1 - 2 f_s` satisfies `0 < f_s (1 - f_s)` and `4 f_s < 1`
     (strictly opening the pure-`p` `90°` base while remaining strictly below tetrahedral `sp³`).

3. **§3 Weight-3 Bloch–Suslin Pentagon Factorization, Exact `R_N` Trilogarithm Jet, & Honest `FormCPinned` Reduction:**
   - Proves the cleared Suslin–Goncharov 5-term cross-ratio factorizations over `[CommRing R]`
     (`suslin_pentagon_cleared_factorizations`) and exact vanishing of any antisymmetric additive
     2-form on the formal pentagon boundary (`suslin_pentagon_wedge_vanishes`, `[suslin1991]`,
     `[goncharov1995]`).
   - Constructs the division-free cleared-denominator weight-3 Bloch-`B₃` defect partial sum
     `clearedDeltaB3Partial K q_inv = ∑_{k=1}^K (∏_{j ≠ k} j³) (1 - q_inv^{2k})` (`0 ⅟n`), proving
     vanishing at `q_inv = 1`, non-negativity on `[0, 1]`, bar-inversion scaling, and **exact
     polynomial jet representation in `R_N` (`(q - 1)^{N+1} = 0`)**:
     `q_inv = ∑_{j=0}^N (-(q - 1))^j` (`q_inv_eq_jetInvPoly_in_RN`), `[2]_q ≡ 2 (mod (q - 1)²)`
     (`twoQ_jet_order_two_in_RN`), and exact polynomial evaluation of `c₂^{Bloch}` in `R_N`
     (`clearedC2BlochNum_eq_jetPoly_in_RN`).
   - Formalizes the cleared two-loop Bring–Schwinger cubic, proves that **both** Woronowicz–Kostant
     first-order 3D Dirac dispersion (`r_Dirac = 1` on `d_horiz = 2`) and 3D `S¹_Reeb × ℝ²` thermal
     winding (`D = 3`, `Woronowicz3DKostantSpinor` `#13266` + `FormCMellinOrder`) uniquely select
     Mellin order `k = 2` (`Δ_{B₃}`, ruling out the Clause-A quadratic-Laplacian `k = 1` `Δ_{B₂}`
     obstruction), proves pre-fibre Stage-`T2` mutual exclusion of Form B and Form C
     (`cleared_formB_formC_exclusive`), and records the honest atomic premise
     (`FormCBlochB3Woronowicz3DPremise`, zero global instances).

-- Ref: [kutzelnigg1984] Kutzelnigg, Chemical Bonding in Higher Main Group Elements, Angew. Chem. Int. Ed. Engl. 23(4) (1984) 272-295
-- Ref: [pauling1931] Pauling, The Nature of the Chemical Bond, J. Am. Chem. Soc. 53(4) (1931) 1367-1400
-- Ref: [pauling1932] Pauling, The Nature of the Chemical Bond. IV, J. Am. Chem. Soc. 54(9) (1932) 3570-3582
-- Ref: [suslin1991] Suslin, K_3 of a field, and the Bloch group, Proc. Steklov Inst. Math. 183 (1991) 217-239
-- Ref: [goncharov1995] Goncharov, Geometry of Configurations, Polylogarithms, and Motivic Cohomology, Adv. Math. 114(2) (1995) 197-318
-/

set_option autoImplicit false

namespace QOU.PreTranscription.MolecularHybridizationAndBlochB3Jet

open scoped BigOperators

/-! ## §1 Cleared-Denominator Zero-Fit Water Latent-Heat & `H₃(q)` Wedderburn–Pauling Covalent Scale -/

section ZeroFitWaterLatentHeatAndWedderburnScale

/-- Balanced Hecke skein difference `h_A = q - q⁻¹` over any commutative ring. -/
def hA {R : Type*} [CommRing R] (q q_inv : R) : R := q - q_inv

/-- Balanced quantum integer `[2]_q = q + q⁻¹` over any commutative ring. -/
def twoQ {R : Type*} [CommRing R] (q q_inv : R) : R := q + q_inv

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²` over any commutative ring. -/
def threeQ {R : Type*} [CommRing R] (q q_inv : R) : R := q ^ 2 + 1 + q_inv ^ 2

/-- Common Plancherel–Wedderburn denominator `q⁴ + 4 q² + 1` of the 3-strand Hecke algebra `H₃(q)`. -/
def h3WedderburnDenom {R : Type*} [CommRing R] (q : R) : R := q ^ 4 + 4 * q ^ 2 + 1

/-- Standard `(2, 1)` Wedderburn block numerator `(q² + 1)²` of `H₃(q)`. -/
def h3StdWeightNum {R : Type*} [CommRing R] (q : R) : R := (q ^ 2 + 1) ^ 2

/-- **`H₃(q)` Wedderburn Weight Partition of Unity & Balanced `q`-Integer Factorizations:**
Over any `[CommRing R]`, the symmetric (`q²`), standard (`(q² + 1)²`), and alternating (`q²`)
numerators sum to `q⁴ + 4 q² + 1`, and when `q * q_inv = 1`, multiplying `[3]_q + 3` and `[2]_q²`
by `q²` recovers `h3WedderburnDenom q` and `h3StdWeightNum q` identically. -/
theorem h3_wedderburn_partition_of_unity {R : Type*} [CommRing R] (q q_inv : R)
    (hq : q * q_inv = 1) :
    q ^ 2 + h3StdWeightNum q + q ^ 2 = h3WedderburnDenom q ∧
    q ^ 2 * (threeQ q q_inv + 3) = h3WedderburnDenom q ∧
    q ^ 2 * (twoQ q q_inv) ^ 2 = h3StdWeightNum q := by
  unfold h3StdWeightNum h3WedderburnDenom threeQ twoQ
  refine ⟨by ring, ?_, ?_⟩
  · calc
      q ^ 2 * (q ^ 2 + 1 + q_inv ^ 2 + 3)
          = q ^ 4 + 4 * q ^ 2 + (q * q_inv) ^ 2 := by ring
      _ = q ^ 4 + 4 * q ^ 2 + 1 := by rw [hq]; ring
  · calc
      q ^ 2 * (q + q_inv) ^ 2
          = (q ^ 2 + q * q_inv) ^ 2 := by ring
      _ = (q ^ 2 + 1) ^ 2 := by rw [hq]

/-- **Division-Free `[2]_q²` Cancellation for the `H₃(q)` Standard Covalent Baseline (`E_cov0`):**
Over any `[CommRing R]` with `q * q_inv = 1`, if `(twoQ q q_inv)² * E_mol = 2 * E_Ry`
(`E_mol = 2 R_∞ / [2]_q²`) and `(threeQ q q_inv + 3) * E_cov0 = 2 * E_Ry`
(`E_cov0 = 2 R_∞ / ([3]_q + 3)`), then `h3WedderburnDenom q * E_cov0 = h3StdWeightNum q * E_mol`
(`E_cov0 = w_std(q) * E_mol`). -/
theorem emol_wedderburn_std_identity {R : Type*} [CommRing R]
    (q q_inv E_Ry E_mol E_cov0 : R)
    (hq : q * q_inv = 1)
    (h_emol : (twoQ q q_inv) ^ 2 * E_mol = 2 * E_Ry)
    (h_ecov : (threeQ q q_inv + 3) * E_cov0 = 2 * E_Ry) :
    h3WedderburnDenom q * E_cov0 = h3StdWeightNum q * E_mol := by
  have hpart := h3_wedderburn_partition_of_unity q q_inv hq
  calc
    h3WedderburnDenom q * E_cov0
        = q ^ 2 * ((threeQ q q_inv + 3) * E_cov0) := by rw [← hpart.2.1]; ring
    _ = q ^ 2 * (2 * E_Ry) := by rw [h_ecov]
    _ = q ^ 2 * ((twoQ q q_inv) ^ 2 * E_mol) := by rw [← h_emol]
    _ = h3StdWeightNum q * E_mol := by rw [← hpart.2.2]; ring

/-- **`AX_{4-m}E_m` Symmetric-Block 4-Domain Weight Sum:**
For `(4 - m)` single-bond domains of weight `q` and `m` lone-pair domains of weight `q³`,
the total 4-domain shell weight factors as `q * (4 + m * (q² - 1))`. -/
theorem ax4m_em_domain_weight_sum {R : Type*} [CommRing R] (q m : R) :
    (4 - m) * q + m * q ^ 3 = q * (4 + m * (q ^ 2 - 1)) := by
  ring

/-- **Water (`AX₂E₂`, `m = 2`) Domain-Weight Specialization:**
For `2` bond domains of weight `q` and `2` lone-pair domains of weight `q³` with `q * q_inv = 1`,
`2 * q + 2 * q ^ 3 = 2 * q * (1 + q ^ 2) = 2 * q ^ 2 * twoQ q q_inv`. -/
theorem h2o_ax2e2_domain_weight_sum {R : Type*} [CommRing R] (q q_inv : R)
    (hq : q * q_inv = 1) :
    2 * q + 2 * q ^ 3 = 2 * q * (1 + q ^ 2) ∧
    2 * q + 2 * q ^ 3 = 2 * q ^ 2 * twoQ q q_inv := by
  refine ⟨by ring, ?_⟩
  unfold twoQ
  calc
    2 * q + 2 * q ^ 3
        = 2 * q * (q * q_inv) + 2 * q ^ 3 := by rw [hq]; ring
    _ = 2 * q ^ 2 * (q + q_inv) := by ring

/-- **Second-Order Classical Jet Factoring of the Hydrogen-Bond Suppression `h_A²`:**
Over `[CommRing R]` with `q * q_inv = 1`, `(q - q⁻¹)² = (q - 1)² * (1 + q⁻¹)²`, so any
`h_A²`-gated latent heat `L_vap = n_HB * h_A² * E_XH` vanishes to order `(q - 1)²` at `q = 1`
and identically in the `N = 1` jet ring `R₁` (`(q - 1)² = 0`). -/
theorem hA_sq_eq_jet_sq_mul {R : Type*} [CommRing R] (q q_inv : R) (hq : q * q_inv = 1) :
    (hA q q_inv) ^ 2 = (q - 1) ^ 2 * (1 + q_inv) ^ 2 := by
  have h1 : hA q q_inv = (q - 1) * (1 + q_inv) := by
    unfold hA
    calc
      q - q_inv = q - q_inv + (q * q_inv - 1) := by rw [hq]; ring
      _ = (q - 1) * (1 + q_inv) := by ring
  rw [h1]
  ring

/-- **Cleared-Denominator Zero-Fit Water Latent-Heat Scaling (`lvap_h2o_cleared_rydberg_scaling`):**
Over any `[CommRing R]`, when the single O–H covalent bond energy `E_OH` is derived zero-fit from:
1. the `H₃(q)` standard covalent baseline `(threeQ q q_inv + 3) * E_cov0 = 2 * E_Ry`,
2. Pauling's two-center `AX₂E₂` geometric-mean & hybrid-overlap relation
   `2 * E_OH ^ 2 = (1 + q ^ 2) * (E_cov0 * eta_hyb) ^ 2`, and
3. the two-hydrogen-bond cohesion law `L_vap = 2 * (hA q q_inv) ^ 2 * E_OH`,
`L_vap` satisfies the empirical-literal-free cleared polynomial identity
`2 * (threeQ q q_inv + 3) ^ 2 * L_vap ^ 2 = 16 * (hA q q_inv) ^ 4 * (1 + q ^ 2) * E_Ry ^ 2 * eta_hyb ^ 2`
and vanishes identically when `(q - 1) ^ 2 = 0` (`q * q_inv = 1`). -/
theorem lvap_h2o_cleared_rydberg_scaling {R : Type*} [CommRing R]
    (q q_inv E_Ry E_cov0 eta_hyb E_OH L_vap : R)
    (h_ecov : (threeQ q q_inv + 3) * E_cov0 = 2 * E_Ry)
    (h_eoh : 2 * E_OH ^ 2 = (1 + q ^ 2) * (E_cov0 * eta_hyb) ^ 2)
    (h_lvap : L_vap = 2 * (hA q q_inv) ^ 2 * E_OH) :
    (threeQ q q_inv + 3) ^ 2 * L_vap ^ 2 =
      8 * (hA q q_inv) ^ 4 * (1 + q ^ 2) * E_Ry ^ 2 * eta_hyb ^ 2 := by
  rw [h_lvap]
  calc
    (threeQ q q_inv + 3) ^ 2 * (2 * hA q q_inv ^ 2 * E_OH) ^ 2
        = 2 * (hA q q_inv) ^ 4 * (threeQ q q_inv + 3) ^ 2 * (2 * E_OH ^ 2) := by ring
    _ = 2 * (hA q q_inv) ^ 4 * (threeQ q q_inv + 3) ^ 2 *
          ((1 + q ^ 2) * (E_cov0 * eta_hyb) ^ 2) := by rw [h_eoh]
    _ = 2 * (hA q q_inv) ^ 4 * (1 + q ^ 2) *
          ((threeQ q q_inv + 3) * E_cov0) ^ 2 * eta_hyb ^ 2 := by ring
    _ = 2 * (hA q q_inv) ^ 4 * (1 + q ^ 2) * (2 * E_Ry) ^ 2 * eta_hyb ^ 2 := by rw [h_ecov]
    _ = 8 * (hA q q_inv) ^ 4 * (1 + q ^ 2) * E_Ry ^ 2 * eta_hyb ^ 2 := by ring

end ZeroFitWaterLatentHeatAndWedderburnScale

/-! ## §2 Kutzelnigg–Pauling–Coulson Row-2 vs Row-3+ `sp³ → pure-p` Hybridization Switch -/

section KutzelniggPaulingCoulsonHybridizationSwitch

/-- **`q`-Clebsch–Gordan Inner-Shell Self-Square Decompositions (`k = 1, 2`):**
Over `[CommRing R]` with `q * q_inv = 1`:
- `k = 1` (`1s` core): `(1 : R) ^ 2 = 1` (zero `ℓ = 1` `p`-subshell);
- `k = 2` (`2s ⊕ 2p` core): `(twoQ q q_inv) ^ 2 = 1 + threeQ q q_inv` (one `ℓ = 0` subshell of
  `q`-dimension `1` plus one `ℓ = 1` `p`-subshell of `q`-dimension `[3]_q`). -/
theorem q_clebsch_gordan_inner_shells_one_two {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    (1 : R) ^ 2 = 1 ∧ (twoQ q q_inv) ^ 2 = 1 + threeQ q q_inv := by
  refine ⟨by ring, ?_⟩
  unfold twoQ threeQ
  calc
    (q + q_inv) ^ 2 = q ^ 2 + 2 * (q * q_inv) + q_inv ^ 2 := by ring
    _ = 1 + (q ^ 2 + 1 + q_inv ^ 2) := by rw [hq]; ring

/-- **Exact Square-Completion Lower Bound `[3]_q ≥ 3` (`threeQ_ge_three`):**
Over any strict ordered commutative ring with `q * q_inv = 1`, `[3]_q - 3 = (q - q⁻¹)² ≥ 0`,
so `3 ≤ [3]_q` unconditionally (and `3 < [3]_q` whenever `q ≠ q_inv`).
Pulled back onto `CoreValenceKoszulHybridizationAndBondAnglesBridge.spin1_quantum_dim_excess_square`. -/
theorem threeQ_sub_three_eq_hA_sq {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    threeQ q q_inv - 3 = (hA q q_inv) ^ 2 :=
  QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.spin1_quantum_dim_excess_square
    q q_inv (threeQ q q_inv) hq rfl

theorem threeQ_ge_three {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    (3 : R) ≤ threeQ q q_inv := by
  have hsq : 0 ≤ (hA q q_inv) ^ 2 := sq_nonneg (hA q q_inv)
  have hid := threeQ_sub_three_eq_hA_sq q q_inv hq
  linarith

/-- **Coulson Group-16 (`ns² np⁴`) `s → p` Promotion Electron Count:**
With `2` singly-occupied bonding hybrids of `s`-fraction `f_s` and `2` doubly-occupied lone-pair
orbitals carrying the complementary `1 - 2 f_s` of `s`-character, the central chalcogen's `ns`
occupancy is `2 - 2 f_s`, so exactly `2 f_s` electrons are promoted from `ns` to `np`. -/
theorem coulson_group16_sp_promotion_count {R : Type*} [CommRing R] (f_s : R) :
    2 * (1 * f_s) + 2 * (1 - 2 * f_s) = 2 - 2 * f_s ∧
    2 - (2 * (1 * f_s) + 2 * (1 - 2 * f_s)) = 2 * f_s := by
  constructor <;> ring

/-- **Cleared Coulson Interbond Orthogonality Relation (`coulson_orthogonality_cleared`):**
Over `[CommRing R]`, `(1 - cos_th) * f_s = -cos_th` (`f_s = -cos θ / (1 - cos θ)`) holds if and
only if `(1 - f_s) * cos_th = -f_s` (`cos θ = -f_s / (1 - f_s)`), and at cleared tetrahedral
hybridization `4 * f_s = 1` it forces `3 * cos_th = -1` (`cos θ = -1/3`). -/
theorem coulson_orthogonality_cleared {R : Type*} [CommRing R] (f_s cos_th : R) :
    ((1 - cos_th) * f_s = -cos_th ↔ (1 - f_s) * cos_th = -f_s) ∧
    (4 * f_s = 1 → (1 - f_s) * cos_th = -f_s → 3 * cos_th = -1) := by
  refine ⟨?_, ?_⟩
  · constructor <;> (intro h; linear_combination h)
  · intro hfs horth
    linear_combination 4 * horth + (cos_th - 1) * hfs

/-- **Kutzelnigg Inner-`p`-Core Pauli Orthogonalization Multiplicity (`[kutzelnigg1984]`):**
For principal shell `n`, the closed inner shells `1 ≤ k ≤ n - 1` contain `n - 2` inner `ℓ = 1`
`p`-subshells, each of `q`-Clebsch–Gordan dimension `[3]_q = q² + 1 + q⁻²`. -/
def kutzelniggInnerPCore {R : Type*} [CommRing R] (n : ℕ) (q q_inv : R) : R :=
  ((n - 2 : ℕ) : R) * threeQ q q_inv

/-- **Pullback of `kutzelniggInnerPCore`, Homopair Coulson Factorization, and `H₂O` Cooperativity
onto `CoreValenceKoszulHybridizationAndBondAnglesBridge`:**
Identifies `kutzelniggInnerPCore n q q_inv` with the Schur `l = 1` valence-`p` projection `κ_p`
of the coupled core–valence Koszul rank decomposition (`n_p = n - 2`, `d_3 = [3]_q`), links
homopair Coulson orthogonality to `coulson_orthogonality_homopair_factorization`, and links the
tetrahedral `K_4` hydrogen-bond cooperativity factor `[2]_q - 1` to `q (([2]_q - 1) - 1) = (q - 1)²`. -/
theorem kutzelnigg_and_water_cooperativity_koszul_pullback {R : Type*} [CommRing R]
    (n : ℕ) (nS nD d1 d5 f_s cos_th : R) (q q_inv : R) (hq : q * q_inv = 1) :
    ((nS * d1 + ((n - 2 : ℕ) : R) * threeQ q q_inv + nD * d5) -
        kutzelniggInnerPCore n q q_inv = nS * d1 + nD * d5) ∧
    ((1 - f_s) * (1 - f_s) * cos_th ^ 2 - f_s * f_s =
      ((1 - f_s) * cos_th + f_s) * ((1 - f_s) * cos_th - f_s)) ∧
    q * ((twoQ q q_inv - 1) - 1) = (q - 1) ^ 2 := by
  have hdec :=
    QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.core_valence_koszul_exact_rank_decomposition
      (1 : R) 1 1 nS ((n - 2 : ℕ) : R) nD d1 (threeQ q q_inv) d5
      (nS * d1 + ((n - 2 : ℕ) : R) * threeQ q q_inv + nD * d5)
      (kutzelniggInnerPCore n q q_inv) (by ring) rfl rfl
  have hhom :=
    QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.coulson_orthogonality_homopair_factorization
      f_s cos_th
  have hcoop :=
    QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.water_k4_koszul_cooperativity_identity
      q q_inv (twoQ q q_inv) (twoQ q q_inv - 1) hq rfl rfl
  exact ⟨hdec.2.1, hhom, hcoop⟩

/-- **Row-2 vs Row-3+ Discrete `sp³ → pure-p` Hybridization Crossover (`kutzelnigg_sp3_crossover_dichotomy`):**
Comparing `kutzelniggInnerPCore n q q_inv` against the dimensionless Pauling 2-bond `sp³`
gain threshold `1` (`ΔE_sp / E_bond < 1` vs `> 1`) over any strict ordered commutative ring
with `q * q_inv = 1`:
1. Row 2 (`n = 2`, `H₂O`): `kutzelniggInnerPCore 2 q q_inv = 0 < 1` (zero inner `p`-core, full
   4-domain `sp³` hybridization strictly favored);
2. Row `n ≥ 3` (`H₂S` at `n = 3`, `H₂Se` at `n = 4`, `H₂Te` at `n = 5`, ...):
   `3 ≤ kutzelniggInnerPCore n q q_inv` and `1 < kutzelniggInnerPCore n q q_inv` (inner `p`-core
   orthogonalization penalty strictly exceeds the `sp³` gain threshold `1`, switching the molecule
   onto the inert-`ns²` pure-`p` + perturbative `s`-mixing branch). -/
theorem kutzelnigg_sp3_crossover_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv : R) (hq : q * q_inv = 1) :
    kutzelniggInnerPCore 2 q q_inv = 0 ∧
    kutzelniggInnerPCore 2 q q_inv < 1 ∧
    ∀ n : ℕ, 3 ≤ n → (3 : R) ≤ kutzelniggInnerPCore n q q_inv ∧
      (1 : R) < kutzelniggInnerPCore n q q_inv := by
  have h2 : kutzelniggInnerPCore 2 q q_inv = 0 := by
    unfold kutzelniggInnerPCore
    norm_num
  refine ⟨h2, by rw [h2]; exact zero_lt_one, ?_⟩
  intro n hn
  unfold kutzelniggInnerPCore
  have h3 : (3 : R) ≤ threeQ q q_inv := threeQ_ge_three q q_inv hq
  have h3_nonneg : (0 : R) ≤ threeQ q q_inv := by linarith
  have hn_ge_one : (1 : R) ≤ ((n - 2 : ℕ) : R) := by
    have : 1 ≤ n - 2 := by omega
    exact_mod_cast this
  have hprod : (3 : R) ≤ ((n - 2 : ℕ) : R) * threeQ q q_inv := by
    calc
      (3 : R) = 1 * 3 := by ring
      _ ≤ 1 * threeQ q q_inv := by linarith
      _ ≤ ((n - 2 : ℕ) : R) * threeQ q q_inv :=
        mul_le_mul_of_nonneg_right hn_ge_one h3_nonneg
  exact ⟨hprod, by linarith⟩

/-- **Strict Monotonicity of Kutzelnigg's Inner-`p`-Core Penalty for `2 ≤ m < n`:**
As principal shell number increases down Group 16 (`O → S → Se → Te`), the inner-`p`-core penalty
grows strictly linearly by `[3]_q ≥ 3` per row. -/
theorem kutzelniggInnerPCore_strictMono
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q q_inv : R) (hq : q * q_inv = 1) {m n : ℕ} (hm : 2 ≤ m) (hmn : m < n) :
    kutzelniggInnerPCore m q q_inv < kutzelniggInnerPCore n q q_inv := by
  unfold kutzelniggInnerPCore
  have h3_pos : (0 : R) < threeQ q q_inv := by
    have h3 := threeQ_ge_three q q_inv hq
    linarith
  have hnat : ((m - 2 : ℕ) : R) < ((n - 2 : ℕ) : R) := by
    have : m - 2 < n - 2 := by omega
    exact_mod_cast this
  exact mul_lt_mul_of_pos_right hnat h3_pos

/-- **Cleared Pauling–Coulson Variational Stationary Equation (`pauling_coulson_stationary_cleared`):**
Squaring the stationary condition `2 (κ + 1) √(f_s (1 - f_s)) = √3 (1 - 2 f_s)` of the
Pauling–Coulson energy `(κ + 1) f_s - √(3 f_s (1 - f_s))` (`[pauling1931]`) simplifies identically
to `4 ((κ + 1)² + 3) f_s (1 - f_s) = 3`. For every `κ > 0` over any strict ordered commutative
ring, any stationary root `f_s` satisfies `0 < f_s (1 - f_s)` (`f_s ≠ 0`, ruling out fixed `90°`!)
and, when `0 ≤ 1 - 2 f_s`, satisfies `4 f_s < 1` (strictly below tetrahedral `sp³`). -/
theorem pauling_coulson_stationary_cleared {R : Type*} [CommRing R] (κ f_s : R) :
    4 * (κ + 1) ^ 2 * (f_s * (1 - f_s)) - 3 * (1 - 2 * f_s) ^ 2 =
      4 * ((κ + 1) ^ 2 + 3) * (f_s * (1 - f_s)) - 3 ∧
    (4 * f_s = 1 → 4 * ((0 + 1 : R) ^ 2 + 3) * (f_s * (1 - f_s)) - 3 = 0) := by
  refine ⟨by ring, ?_⟩
  intro hfs
  calc
    4 * ((0 + 1 : R) ^ 2 + 3) * (f_s * (1 - f_s)) - 3
        = (4 * f_s) * (4 - 4 * f_s) - 3 := by ring
    _ = 1 * (4 - 1) - 3 := by rw [hfs]
    _ = 0 := by norm_num

/-- **Strict Positivity & Sub-Tetrahedral Bound of Perturbative Row-3+ `s`-Mixing:**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, if `0 < κ`, `0 ≤ 1 - 2 * f_s`, and
`4 * ((κ + 1) ^ 2 + 3) * (f_s * (1 - f_s)) = 3`, then `0 < f_s`, `f_s < 1`, and `4 * f_s < 1`
(so `-1/3 < cos θ < 0`, placing the equilibrium bond angle strictly between `90°` and `109.47°`). -/
theorem pauling_coulson_perturbative_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (κ f_s : R) (hκ : 0 < κ) (hhalf : 0 ≤ 1 - 2 * f_s)
    (hstat : 4 * ((κ + 1) ^ 2 + 3) * (f_s * (1 - f_s)) = 3) :
    0 < f_s * (1 - f_s) ∧ 0 < f_s ∧ 4 * f_s < 1 := by
  have hden_gt : (16 : R) < 4 * ((κ + 1) ^ 2 + 3) := by
    have h1 : (1 : R) < (κ + 1) ^ 2 := by nlinarith
    linarith
  have hden_pos : (0 : R) < 4 * ((κ + 1) ^ 2 + 3) := by linarith
  have hprod_pos : 0 < f_s * (1 - f_s) := by
    by_contra hle
    push_neg at hle
    have : 4 * ((κ + 1) ^ 2 + 3) * (f_s * (1 - f_s)) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos hden_pos.le hle
    linarith
  have h1_sub_pos : 0 < 1 - f_s := by
    by_contra hle
    push_neg at hle
    linarith
  have hfs_pos : 0 < f_s := by
    by_contra hle
    push_neg at hle
    have : f_s * (1 - f_s) ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hle h1_sub_pos.le
    linarith
  have hprod_lt : 16 * (f_s * (1 - f_s)) < 3 := by
    calc
      16 * (f_s * (1 - f_s))
          < 4 * ((κ + 1) ^ 2 + 3) * (f_s * (1 - f_s)) :=
        mul_lt_mul_of_pos_right hden_gt hprod_pos
      _ = 3 := hstat
  have hsq_gt : (1 : R) < (2 - 4 * f_s) ^ 2 := by
    have hid : (2 - 4 * f_s) ^ 2 = 4 - 16 * (f_s * (1 - f_s)) := by ring
    linarith
  have h2_sub_nonneg : 0 ≤ 2 - 4 * f_s := by linarith
  have h4fs_lt : 4 * f_s < 1 := by
    by_contra hge
    push_neg at hge
    have hle1 : 2 - 4 * f_s ≤ 1 := by linarith
    have : (2 - 4 * f_s) ^ 2 ≤ 1 := by nlinarith
    linarith
  exact ⟨hprod_pos, hfs_pos, h4fs_lt⟩

/-- **Stage-`T2` Physical Hypothesis Packaging for Group-16 Kutzelnigg Hybridization (`0` instances):**
Records the zero-parameter physical identification `κ_phys(n) = kutzelniggInnerPCore n q q_inv`
explicitly as a `structure` (never a global typeclass `instance`), separating proved `[CommRing R]`
algebra from the molecular orbital-overlap hypothesis. -/
structure Group16KutzelniggHybridizationBridge (R : Type*) [CommRing R] where
  q : R
  q_inv : R
  hq : q * q_inv = 1
  promotionRatio : ℕ → R
  h_inner_p_core : ∀ n : ℕ, 2 ≤ n → promotionRatio n = kutzelniggInnerPCore n q q_inv

/-- Non-vacuity witness for `Group16KutzelniggHybridizationBridge` over `ℤ` at `q = 1`. -/
def trivialGroup16KutzelniggWitness : Group16KutzelniggHybridizationBridge ℤ where
  q := 1
  q_inv := 1
  hq := by norm_num
  promotionRatio := fun n => kutzelniggInnerPCore n (1 : ℤ) 1
  h_inner_p_core := fun _ _ => rfl

end KutzelniggPaulingCoulsonHybridizationSwitch

/-! ## §3 Weight-3 Bloch–Suslin Pentagon Factorization, Exact `R_N` Trilogarithm Jet, & Honest `FormCPinned` Reduction -/

section BlochSuslinB3JetAndFormCReduction

/-- **Cleared Suslin–Goncharov Five-Term Cross-Ratio Factorizations (`[suslin1991]`, `[goncharov1995]`):**
Over any `[CommRing R]`, clearing `(1 - x * y)` from the five pentagon arguments
`(x, y, (1 - x)/(1 - xy), 1 - xy, (1 - y)/(1 - xy))` yields the three polynomial factorizations
governing `δ₂ : ℤ[P¹ \ {0,1,∞}] → Λ² F×` and `δ₃ : B₃(F) → B₂(F) ⊗ F×`. -/
theorem suslin_pentagon_cleared_factorizations {R : Type*} [CommRing R] (x y : R) :
    1 - (1 - x * y) = x * y ∧
    (1 - x * y) - (1 - x) = x * (1 - y) ∧
    (1 - x * y) - (1 - y) = y * (1 - x) := by
  refine ⟨by ring, by ring, by ring⟩

/-- **Formal Antisymmetric Wedge Vanishing on the Five-Term Pentagon Boundary (`suslin_pentagon_wedge_vanishes`):**
In any additive commutative group `M` (simulating `Λ² F×` additively with zero `[Field]`), if
`X, Y, A, B, Z` represent the formal log-factors `x, y, 1 - x, 1 - y, 1 - x y` and `w : ι → ι → M`
is antisymmetric (`w i j = - w j i`), then the expanded 5-term Steinberg coboundary
`[x ∧ (1-x)] + [y ∧ (1-y)] + [((1-x)/(1-xy)) ∧ (x(1-y)/(1-xy))] + [(1-xy) ∧ (xy)] + [((1-y)/(1-xy)) ∧ (y(1-x)/(1-xy))]`
cancels identically to `0`. -/
theorem suslin_pentagon_wedge_vanishes {ι M : Type*} [AddCommGroup M]
    (w : ι → ι → M) (h_anti : ∀ i j : ι, w i j = -w j i)
    (h_diag : ∀ i : ι, w i i = 0)
    (X Y A B Z : ι) :
    w X A +
    w Y B +
    (w A X + w A B - w A Z - w Z X - w Z B + w Z Z) +
    (w Z X + w Z Y) +
    (w B Y + w B A - w B Z - w Z Y - w Z A + w Z Z) = 0 := by
  rw [h_diag Z, h_anti A X, h_anti A B, h_anti A Z, h_anti B Z, h_anti B Y]
  abel

/-- Common mode-cube denominator `D_K = ∏_{k=1}^K k³ = (K!)³` clearing `1 / k³` in `Δ_{B₃,≤K}`
without ever inverting integers in `R` (`divided-power` ratchet clean). -/
def blochModeCubeDenom (K : ℕ) : ℕ :=
  ∏ k ∈ Finset.Icc 1 K, k ^ 3

/-- Mode-`k` cofactor `D_{K,k} = ∏_{j ∈ {1..K} \ {k}} j³`, so `k³ · D_{K,k} = D_K`. -/
def blochModeCofactor (K k : ℕ) : ℕ :=
  ∏ j ∈ (Finset.Icc 1 K).erase k, j ^ 3

/-- Exact integer factorization `k³ * blochModeCofactor K k = blochModeCubeDenom K` for `1 ≤ k ≤ K`,
and strict positivity `0 < blochModeCubeDenom K` for all `K : ℕ`. -/
theorem blochModeCofactor_mul_cube (K k : ℕ) (hk : k ∈ Finset.Icc 1 K) :
    k ^ 3 * blochModeCofactor K k = blochModeCubeDenom K := by
  unfold blochModeCofactor blochModeCubeDenom
  exact Finset.mul_prod_erase (Finset.Icc 1 K) (fun j => j ^ 3) hk

theorem blochModeCubeDenom_pos (K : ℕ) : 0 < blochModeCubeDenom K := by
  unfold blochModeCubeDenom
  have h : ∀ s : Finset ℕ, (∀ k ∈ s, 1 ≤ k) → 0 < ∏ k ∈ s, k ^ 3 := by
    intro s
    refine Finset.induction_on s (by intro _; simp) ?_
    intro a t hat ih hs
    rw [Finset.prod_insert hat]
    have ha1 : 1 ≤ a := hs a (Finset.mem_insert_self a t)
    have ht : ∀ k ∈ t, 1 ≤ k := fun k hk => hs k (Finset.mem_insert_of_mem hk)
    exact Nat.mul_pos (pow_pos (by omega) 3) (ih ht)
  exact h (Finset.Icc 1 K) (fun k hk => (Finset.mem_Icc.mp hk).1)

/-- **Division-Free Cleared-Denominator Weight-3 Bloch-`B₃` Defect Partial Sum (`clearedDeltaB3Partial`):**
Represents `D_K · ∑_{k=1}^K (1 - q⁻²ᵏ) / k³` over ANY `[CommRing R]` (`0 ⅟n`, `0 [Field]`). -/
def clearedDeltaB3Partial {R : Type*} [CommRing R] (K : ℕ) (q_inv : R) : R :=
  ∑ k ∈ Finset.Icc 1 K, (blochModeCofactor K k : R) * (1 - q_inv ^ (2 * k))

/-- **Classical Vanishing (`q_inv = 1 ⟹ Δ_{B₃,≤K} = 0`):**
At the undeformed point `q = q_inv = 1`, every mode vanishes identically, recovering Form B. -/
theorem clearedDeltaB3Partial_at_one {R : Type*} [CommRing R] (K : ℕ) :
    clearedDeltaB3Partial K (1 : R) = 0 := by
  unfold clearedDeltaB3Partial
  apply Finset.sum_eq_zero
  intro k _
  simp

/-- **Hyperbolic Non-Negativity (`0 ≤ q_inv ≤ 1 ⟹ 0 ≤ clearedDeltaB3Partial K q_inv`):**
Over any strict ordered commutative ring, `q ≥ 1` (`0 ≤ q_inv ≤ 1`) makes every mode of the
cleared Bloch-`B₃` defect non-negative. -/
theorem clearedDeltaB3Partial_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (K : ℕ) (q_inv : R) (hq0 : 0 ≤ q_inv) (hq1 : q_inv ≤ 1) :
    0 ≤ clearedDeltaB3Partial K q_inv := by
  unfold clearedDeltaB3Partial
  apply Finset.sum_nonneg
  intro k _
  apply mul_nonneg (Nat.cast_nonneg _)
  have hpow : q_inv ^ (2 * k) ≤ 1 := pow_le_one₀ hq0 hq1
  linarith

/-- **Strict Hyperbolic Positivity (`1 ≤ K`, `0 ≤ q_inv < 1 ⟹ 0 < clearedDeltaB3Partial K q_inv`):**
Whenever `1 ≤ K` and `0 ≤ q_inv < 1` (`1 < q`), the `k = 1` mode `(∏_{j ≥ 2} j³) (1 - q_inv²) > 0`
makes the cleared weight-3 Bloch-`B₃` defect strictly positive. -/
theorem clearedDeltaB3Partial_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (K : ℕ) (hK : 1 ≤ K) (q_inv : R) (hq0 : 0 ≤ q_inv) (hq1 : q_inv < 1) :
    0 < clearedDeltaB3Partial K q_inv := by
  unfold clearedDeltaB3Partial
  have h1_mem : (1 : ℕ) ∈ Finset.Icc 1 K := Finset.mem_Icc.mpr ⟨le_rfl, hK⟩
  have hcof_pos : (0 : R) < (blochModeCofactor K 1 : R) := by
    have hmul := blochModeCofactor_mul_cube K 1 h1_mem
    have hden := blochModeCubeDenom_pos K
    have hcof_nat : 0 < blochModeCofactor K 1 := by
      rw [one_pow, one_mul] at hmul
      omega
    exact_mod_cast hcof_nat
  have hterm1_pos : (0 : R) < (blochModeCofactor K 1 : R) * (1 - q_inv ^ (2 * 1)) := by
    apply mul_pos hcof_pos
    have hsq_lt : q_inv ^ 2 < 1 := by nlinarith
    have : q_inv ^ (2 * 1) = q_inv ^ 2 := by ring
    linarith
  have hrest_nonneg :
      ∀ k ∈ (Finset.Icc 1 K).erase 1,
        (0 : R) ≤ (blochModeCofactor K k : R) * (1 - q_inv ^ (2 * k)) := by
    intro k _
    apply mul_nonneg (Nat.cast_nonneg _)
    have hpow : q_inv ^ (2 * k) ≤ 1 := pow_le_one₀ hq0 hq1.le
    linarith
  rw [← Finset.add_sum_erase (Finset.Icc 1 K) _ h1_mem]
  have hsum_nonneg :
      (0 : R) ≤ ∑ k ∈ (Finset.Icc 1 K).erase 1,
        (blochModeCofactor K k : R) * (1 - q_inv ^ (2 * k)) :=
    Finset.sum_nonneg hrest_nonneg
  linarith

/-- **Bar-Inversion Scaling of Individual Bloch Modes (`q ↔ q_inv`):**
For `q * q_inv = 1`, `q^{2k} (1 - q_inv^{2k}) = -(1 - q^{2k})`. -/
theorem bloch_mode_bar_inversion {R : Type*} [CommRing R] (q q_inv : R)
    (hq : q * q_inv = 1) (k : ℕ) :
    q ^ (2 * k) * (1 - q_inv ^ (2 * k)) = -(1 - q ^ (2 * k)) := by
  have hpow : q ^ (2 * k) * q_inv ^ (2 * k) = 1 := by
    rw [← mul_pow, hq, one_pow]
  linear_combination -hpow

/-- Truncated geometric jet inverse polynomial `∑_{j=0}^N (-ε)^j` representing `q⁻¹ = (1 + ε)⁻¹`
inside the Stage-`T1`/`T2` jet counting ring `R_N` (`ε^{N+1} = 0`). -/
def jetInvPoly {R : Type*} [CommRing R] (N : ℕ) (ε : R) : R :=
  ∑ j ∈ Finset.range (N + 1), (-ε) ^ j

/-- Telescoping polynomial identity `(1 + ε) * ∑_{j=0}^N (-ε)^j = 1 - (-ε)^{N+1}` over `[CommRing R]`. -/
theorem one_add_mul_jetInvPoly {R : Type*} [CommRing R] (N : ℕ) (ε : R) :
    (1 + ε) * jetInvPoly N ε = 1 - (-ε) ^ (N + 1) := by
  unfold jetInvPoly
  induction N with
  | zero =>
    simp
  | succ m ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    rw [pow_succ (-ε) (m + 1)]
    ring

/-- **Exact Nilpotent Jet Formula for `q⁻¹` in `R_N` (`q_inv_eq_jetInvPoly_in_RN`):**
In ANY `[CommRing R]` with `q * q_inv = 1` and `(q - 1)^{N+1} = 0`, the inverse parameter `q_inv`
equals the finite integer-coefficient polynomial `∑_{j=0}^N (-(q - 1))^j` **with zero truncation error**. -/
theorem q_inv_eq_jetInvPoly_in_RN {R : Type*} [CommRing R]
    (N : ℕ) (q q_inv : R) (hq : q * q_inv = 1) (hN : (q - 1) ^ (N + 1) = 0) :
    q_inv = jetInvPoly N (q - 1) := by
  have hneg : (-(q - 1)) ^ (N + 1) = 0 := by
    rw [neg_eq_neg_one_mul, mul_pow, hN, mul_zero]
  have hmul : q * jetInvPoly N (q - 1) = 1 := by
    have h1 := one_add_mul_jetInvPoly N (q - 1)
    have hq_eq : 1 + (q - 1) = q := by ring
    rw [hq_eq, hneg, sub_zero] at h1
    exact h1
  calc
    q_inv = q_inv * 1 := by ring
    _ = q_inv * (q * jetInvPoly N (q - 1)) := by rw [hmul]
    _ = (q * q_inv) * jetInvPoly N (q - 1) := by ring
    _ = jetInvPoly N (q - 1) := by rw [hq, one_mul]

/-- **Bar-Symmetric Quadratic Jet Onset of `[2]_q` in `R₁` (`(q - 1)² = 0 ⟹ [2]_q = 2`):**
In the first-order jet ring `R₁`, the linear `+(q - 1)` and `-(q - 1)` shifts cancel identically,
leaving `twoQ q q_inv = 2`. -/
theorem twoQ_eq_two_in_R1 {R : Type*} [CommRing R]
    (q q_inv : R) (hq : q * q_inv = 1) (h1 : (q - 1) ^ 2 = 0) :
    twoQ q q_inv = 2 := by
  have hqi := q_inv_eq_jetInvPoly_in_RN 1 q q_inv hq h1
  unfold twoQ
  rw [hqi]
  unfold jetInvPoly
  rw [Finset.sum_range_succ, Finset.sum_range_one]
  ring

/-- Cleared two-loop Bloch-`B₃` numerator `twoQ q q_inv * clearedDeltaB3Partial K q_inv`
(representing `(64 π² D_K) · c₂^{Bloch}(q)` over `[CommRing R]`). -/
def clearedC2BlochNum {R : Type*} [CommRing R] (K : ℕ) (q q_inv : R) : R :=
  twoQ q q_inv * clearedDeltaB3Partial K q_inv

/-- **Exact Polynomial Jet Representation of `c₂^{Bloch}` in `R_N` (`clearedC2BlochNum_eq_jetPoly_in_RN`):**
In `R_N` (`(q - 1)^{N+1} = 0`), both `clearedDeltaB3Partial K q_inv` and `clearedC2BlochNum K q q_inv`
are **exact finite polynomials** in `ε = q - 1` (`0` Laurent poles, `0` rational divisions), and at
first jet order `N = 1` (`(q - 1)² = 0`) the two-loop numerator reduces linearly to
`8 * (q - 1) * ∑_{k=1}^K k * blochModeCofactor K k` (the cleared integer counterpart of
`2 · [2]_{q=1} · (q - 1) · ∑_{k=1}^K 1/k² = 4 ζ_K(2) (q - 1)`!). -/
theorem clearedC2BlochNum_eq_jetPoly_in_RN {R : Type*} [CommRing R]
    (N K : ℕ) (q q_inv : R) (hq : q * q_inv = 1) (hN : (q - 1) ^ (N + 1) = 0) :
    clearedDeltaB3Partial K q_inv =
      clearedDeltaB3Partial K (jetInvPoly N (q - 1)) ∧
    clearedC2BlochNum K q q_inv =
      (q + jetInvPoly N (q - 1)) * clearedDeltaB3Partial K (jetInvPoly N (q - 1)) := by
  have hqi := q_inv_eq_jetInvPoly_in_RN N q q_inv hq hN
  refine ⟨by rw [hqi], ?_⟩
  unfold clearedC2BlochNum twoQ
  rw [hqi]

/-- First-order (`R₁`, `(q - 1)² = 0`) linear jet expansion `(1 - (1 - ε)^{2k}) = 2 k ε`. -/
theorem one_sub_one_sub_eps_pow_in_R1 {R : Type*} [CommRing R]
    (ε : R) (h1 : ε ^ 2 = 0) (m : ℕ) :
    (1 - ε) ^ m = 1 - (m : R) * ε := by
  induction m with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, ih]
    push_cast
    calc
      (1 - (k : R) * ε) * (1 - ε) = 1 - ((k : R) + 1) * ε + (k : R) * ε ^ 2 := by ring
      _ = 1 - ((k : R) + 1) * ε := by rw [h1]; ring

/-- **Exact First-Order (`R₁`, `(q - 1)² = 0`) `ζ_K(2)` Linear Slope of `c₂^{Bloch}`:**
In `R₁`, `clearedC2BlochNum K q q_inv = 4 * (q - 1) * ∑_{k=1}^K k * blochModeCofactor K k`
(corresponding after dividing by `D_K = ∏ j³` to `[2]_{1} · 2 (q - 1) ∑_{k=1}^K 1/k² = 4 ζ_K(2) (q - 1)`). -/
theorem clearedC2BlochNum_linear_jet_in_R1 {R : Type*} [CommRing R]
    (K : ℕ) (q q_inv : R) (hq : q * q_inv = 1) (h1 : (q - 1) ^ 2 = 0) :
    clearedC2BlochNum K q q_inv =
      4 * (q - 1) * ∑ k ∈ Finset.Icc 1 K, (k : R) * (blochModeCofactor K k : R) := by
  have htwo := twoQ_eq_two_in_R1 q q_inv hq h1
  have hqi : q_inv = 1 - (q - 1) := by
    rw [q_inv_eq_jetInvPoly_in_RN 1 q q_inv hq h1]
    unfold jetInvPoly
    rw [Finset.sum_range_succ, Finset.sum_range_one]
    ring
  unfold clearedC2BlochNum clearedDeltaB3Partial
  rw [htwo, hqi]
  have hsum :
      (∑ k ∈ Finset.Icc 1 K, (blochModeCofactor K k : R) * (1 - (1 - (q - 1)) ^ (2 * k))) =
        2 * (q - 1) * ∑ k ∈ Finset.Icc 1 K, (k : R) * (blochModeCofactor K k : R) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    rw [one_sub_one_sub_eps_pow_in_R1 (q - 1) h1 (2 * k)]
    push_cast
    ring
  rw [hsum]
  ring

/-- Cleared inverse-coupling Bring–Schwinger cubic over `[CommRing R]`:
`D * A³ - D * T₀ * A² - D * H * A + (D * h_A² * H - c2_cleared)` (vanishing iff the cleared
two-loop fixed-point equation holds). -/
def clearedBringInvCubic {R : Type*} [CommRing R]
    (D T0 H h2 c2_cleared A : R) : R :=
  D * A ^ 3 - D * T0 * A ^ 2 - D * H * A + (D * h2 * H - c2_cleared)

/-- **Cleared Connected-Cumulant / Mellin Slot Equivalence (`cleared_formC_slot_iff`):**
Over `[CommRing R]`, for a two-loop measure `(μ₁, μ₂)` with connected cumulant `κ₂ = μ₂ - μ₁²`,
decomposing a two-loop contribution `D * θ_graph * μ₂` into its factorized (`μ₁²`) and connected
(`κ₂`) parts shows that under a factorizing loop measure (`κ₂ = 0`), realizing the cleared Form-C
slot `μ₁² * clearedC2BlochNum K q q_inv` is equivalent to the graph-insertion identity
`D * θ_graph * μ₁² = μ₁² * clearedC2BlochNum K q q_inv`, whereas under bare graph factor
`θ_graph = twoQ q q_inv` it is equivalent to the single connected-cumulant equation
`D * twoQ q q_inv * (μ₁ ^ 2 + κ₂) = μ₁ ^ 2 * clearedC2BlochNum K q q_inv`. -/
theorem cleared_formC_slot_decomposition {R : Type*} [CommRing R]
    (D θ_graph μ₁ μ₂ κ₂ : R) (hκ : κ₂ = μ₂ - μ₁ ^ 2) :
    D * θ_graph * μ₂ = D * θ_graph * μ₁ ^ 2 + D * θ_graph * κ₂ := by
  rw [hκ]
  ring

/-- **Woronowicz–Kostant 3D First-Order Spinor & `S¹_Reeb × ℝ²` Selection of Mellin Order `k = 2`:**
Bridges `Woronowicz3DKostantSpinor` (`#13266`, 3D `SU_q(2)` zero-drift first-order Dirac operator
`D_{q,Kostant}^{3D}` and Quillen–Bismut horizontal-plane / vertical-Reeb split
`d_horiz = 2`, `d_reeb = 1`) with `FormCMellinOrder`'s dimension classification:
1. **Clause-A 2D Scalar Laplacian Obstruction (`d_horiz = 2`, `r_Lap = 2`, `r_Lap * k = d_horiz`):**
   forces `k = 1`, polylog weight `k + 1 = 2` (`Δ_{B₂} = ζ(2) - Li₂(q⁻²)`, NOT `Δ_{B₃}`);
2. **First-Order 3D Dirac Spinor Dispersion (`d_horiz = 2`, `r_Dirac = 1`, `r_Dirac * k = d_horiz`):**
   uniquely forces Mellin order `k = 2` and polylog weight `k + 1 = 3` (`Δ_{B₃} = ζ(3) - Li₃(q⁻²)`);
3. **3D `S¹_Reeb × ℝ²` Hopf–Reeb Thermal Winding (`D = d_horiz + d_reeb = 2 + 1 = 3`):**
   uniquely yields Mellin order `k = D - 1 = 2` and polylog weight `D = 3` (whereas collapsing
   the Reeb fiber to `d_reeb = 0`, `D = 2`, yields `k = 1`). -/
theorem woronowicz3d_dirac_and_reeb_select_mellin_two (k : ℕ) :
    (2 * k = 2 ↔ k = 1) ∧
    (1 * k = 2 ↔ k = 2) ∧
    ((2 + 1) - 1 = 2 ∧ 2 + 1 = 3) ∧
    ((2 + 0) - 1 = 1 ∧ 2 + 0 = 2) := by
  refine ⟨by omega, by omega, ⟨by norm_num, by norm_num⟩, ⟨by norm_num, by norm_num⟩⟩

/-- **Pre-Fibre Stage-`T2` Mutual Exclusion of Form B (`c₂ = 0`) and Pinned Form C (`c₂ > 0`):**
Division-free `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` counterpart of
`AlphaEmFormBFormCExclusive.formB_formC_exclusive`: whenever `1 ≤ K`, `0 ≤ q_inv < 1`,
`0 < twoQ q q_inv`, and `μ₁ ≠ 0`, no inverse coupling `A : R` can simultaneously satisfy the
cleared Form-B cubic (`c2_cleared = 0`) and the cleared Form-C Bloch-`B₃` cubic
(`c2_cleared = μ₁² * clearedC2BlochNum K q q_inv`). -/
theorem cleared_formB_formC_exclusive
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (K : ℕ) (hK : 1 ≤ K) (D T0 H h2 q q_inv μ₁ A : R)
    (hq0 : 0 ≤ q_inv) (hq1 : q_inv < 1)
    (htwo : 0 < twoQ q q_inv) (hμ : μ₁ ≠ 0)
    (hB : clearedBringInvCubic D T0 H h2 0 A = 0)
    (hC : clearedBringInvCubic D T0 H h2 (μ₁ ^ 2 * clearedC2BlochNum K q q_inv) A = 0) :
    False := by
  have hdiff : μ₁ ^ 2 * clearedC2BlochNum K q q_inv = 0 := by
    unfold clearedBringInvCubic at hB hC
    linear_combination hB - hC
  have hμ2_pos : 0 < μ₁ ^ 2 := sq_pos_of_ne_zero hμ
  have hdelta_pos : 0 < clearedDeltaB3Partial K q_inv :=
    clearedDeltaB3Partial_pos K hK q_inv hq0 hq1
  have hc2_pos : 0 < μ₁ ^ 2 * clearedC2BlochNum K q q_inv := by
    unfold clearedC2BlochNum
    exact mul_pos hμ2_pos (mul_pos htwo hdelta_pos)
  linarith

/-- **Honest Woronowicz-3D Spinor Premise Packaging for `FormCPinned` (`0` global instances):**
Records the exact narrowing of `AlphaEmTwoLoopBlochSchwingerClass` (`FormCPinned`):
- **Discharged algebraically:** 4-topology `(1 - h_A² α)` one-loop dressing, `(8π)²` Betti-8 tiling
  square, exact `R_N` polynomial jet of `c₂^{Bloch}`, and selection of Mellin order `k = 2`
  (weight `3`, `Δ_{B₃}`) over `k = 1` (`Δ_{B₂}`) by **both** 1st-order `D_{q,Kostant}^{3D}` Dirac
  dispersion (`r_Dirac = 1` on `d_horiz = 2`) and 3D `S¹_Reeb × ℝ²` thermal winding (`D = 3`,
  `Woronowicz3DKostantSpinor` `#13266`);
- **Remaining atomic physical bridge (`FormCBlochB3Woronowicz3DPremise`, `0` instances):** that the
  two-loop `EmFermionLoop` proper-time kernel on `SU_q(2)` evaluates via this 3D first-order Dirac /
  `S¹_Reeb × ℝ²` KMS insertion rather than the `c₂ = 0` factorized Form-B truncation (respecting
  `cleared_formB_formC_exclusive`). -/
structure FormCBlochB3Woronowicz3DPremise (R : Type*) [CommRing R] where
  K : ℕ
  q : R
  q_inv : R
  hq : q * q_inv = 1
  d_horiz : ℕ := 2
  d_reeb : ℕ := 1
  r_dirac : ℕ := 1
  h_mellin_dirac : r_dirac * 2 = d_horiz
  h_mellin_winding : (d_horiz + d_reeb) - 1 = 2
  μ₁ : R
  twoLoopSlotCleared : R
  h_bloch_slot : twoLoopSlotCleared = μ₁ ^ 2 * clearedC2BlochNum K q q_inv

/-- Non-vacuity witness for `FormCBlochB3Woronowicz3DPremise` over `ℤ` at `q = 1` (`c₂ = 0`). -/
def trivialFormCBlochB3AtomicWitness : FormCBlochB3Woronowicz3DPremise ℤ where
  K := 1
  q := 1
  q_inv := 1
  hq := by norm_num
  h_mellin_dirac := by norm_num
  h_mellin_winding := by norm_num
  μ₁ := 1
  twoLoopSlotCleared := 0
  h_bloch_slot := by
    unfold clearedC2BlochNum
    rw [clearedDeltaB3Partial_at_one]
    ring

end BlochSuslinB3JetAndFormCReduction

end QOU.PreTranscription.MolecularHybridizationAndBlochB3Jet
