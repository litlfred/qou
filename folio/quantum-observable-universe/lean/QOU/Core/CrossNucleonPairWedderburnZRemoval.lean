import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic
import HeckeTemperleyLieb.OcneanuWeight
import BraidKnotOctonion.TwoRowDimCatalan
import BraidKnotOctonion.BorromeanMarkovTrace
import QOU.Nuclear.WeightedTraceSide
import QOU.Nuclear.PairTermSectorSymmetry
import QOU.Nuclear.NeutralExchangeSplit
import QOU.Nuclear.CoulombNeedsZRemoval
import QOU.MassTheory.QuarkChargeReduction
import Mathlib.Data.Real.Basic
/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/

/-!
# All-`q` `H₇(q), H₈(q)` Two-Row Wedderburn Pair Identities, Coideal Killing-Norm Hypercharge Slope `1/2`, and Separated-Hadron `Z`-Channel Removal

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.CrossNucleonPairWedderburnZRemoval`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Workstream `W2` — Beans `qou-20sx`, `qou-vudb`, `qou-fbrp`.
Pre-registered 80-dps companion probe:
`computations/probes/w2_h7_h8_wedderburn_zremoval/w2_h7_h8_wedderburn_zremoval_probe.py`.

**What lives here.** Sections 1 and 2 (the two-row Wedderburn accounting, the weighted-trace
extension, `alphaSix`, the cross-cluster skein identities) over an arbitrary `[CommRing R]`: `q⁻¹`
is `Ring.inverse q`, `(q² + 1)⁻¹` is `Ring.inverse (q² + 1)` (the field inverses over a field, by
`Ring.inverse_eq_inv`), and nonvanishing hypotheses are `IsUnit`. The pinned no-Coulomb corollary,
Sections 3 and 4 (stated over a field through the field-typed `PairTermSectorSymmetry`,
`CoulombNeedsZRemoval` and `QuarkChargeReduction` APIs) and the archimedean Yukawa bound stay in the
Transcendental file. `0` empirical numbers inside Lean.

## Summary of Main Theorems

1. **Section 1 — Convention-D Two-Row Wedderburn Reduction on `H₇(q)` and `H₈(q)`:**
   * At Convention D (`z_D = q³ / (q² + 1)`), `OcneanuWeight.ocneanuWeight_conventionD_eq_zero_of_three_rows`
     annihilates every partition with `ℓ(λ) ≥ 3`, collapsing any weighted character sum on `H₇(q)`
     (`7! = 5,040`) to the **four** two-row blocks `{(7,0), (6,1), (5,2), (4,3)}` of ballot
     dimensions `(1, 6, 14, 14)` (`∑ d_λ² = 429 = C₇`, radical corank `4,611`,
     `h7_twoRow_wedderburn_reduction`) and on `H₈(q)` (`8! = 40,320`) to the **five** two-row
     blocks `{(8,0), (7,1), (6,2), (5,3), (4,4)}` of ballot dimensions `(1, 7, 20, 28, 14)`
     (`∑ d_λ² = 1,430 = C₈`, radical corank `38,890`, `h8_twoRow_wedderburn_reduction`).
   * Division-free quantum Schur–Weyl character decompositions on `(V₂)^{⊗7}` and `(V₂)^{⊗8}` over
     any `[CommRing R]` (`h7_quantum_schur_weyl_decomp`, `h8_quantum_schur_weyl_decomp`), normalized
     two-row weight sums `∑ d_λ w_λ = 1` (`h7_twoRowWeightD_sum_eq_one`, `h8_twoRowWeightD_sum_eq_one`),
     and exact two-row generator character sums `∑ w_λ χ^λ(σ_i) = z_D` and
     `∑ w_λ χ^λ(σ_i⁻¹) = z̄_D = 1 / (q(q² + 1))` (`h7_twoRow_gen_trace_eq_zD`,
     `h8_twoRow_gen_trace_eq_zD`).

2. **Section 2 — Extending `WeightedTraceSide` to `H₇(q), H₈(q)` & Cross-Nucleon Pair Identities (`qou-vudb`):**
   * Normalized right-spectator closure of `Ř` and `Ř⁻¹` equals `z_D` and `z̄_D`
     (`rightTrace_R_norm_eq_zD`, `rightTrace_Rinv_norm_eq_zDBar`), and two-step right stabilization
     on `H₈(q)` (`L8e`) factors multiplicatively (`rightTrace2_R_norm_eq_zD_sq`,
     `rightTrace2_R_Rinv_norm_eq_zD_mul_zDBar`).
   * Iterated left-spectator closure (`leftChainOp`) of `m + 1` crossings collapses by induction
     over any `[Field F]` (`q ≠ 0`) to the exact rank-2 diagonal weight-counting operator
     `diag(1 + (q² + 1)(q^{2m} - q⁻²), 1)` (`leftChainOp_succ_closed_form`), satisfying the exact
     `H₈`–`H₇` linear dependence `L₂(q) = (q² + 1) L₁(q) - q² I₂` (`leftChainOp_two_linear_comb`),
     being non-scalar whenever `q² + 1 ≠ 0` and `(q²)^{m+1} ≠ 1` (`leftChainOp_succ_not_scalar`),
     and preserving the six-strand rational pair parameter `α₆(q)` satisfying
     `α₆(q) + α₆(q⁻¹) = 1` (`alphaSix_add_betaSix`, `h7_h8_pinned_alphaSix_not_coulomb`).
   * Cross-cluster skein dressings (`pp`, `pn`, `nn`) have purely isovector split
     `T_pp - T_nn = (q - q⁻¹) F` and zero `Q_A Q_B` Coulomb curvature `T_pp - 2 T_pn + T_nn = 0`
     (`crossCluster_skein_isovector_and_zero_coulomb`).

3. **Section 3 — Split-Bundle `F = V₂ ⊕ W₃*` Killing-Norm Normalization & GMN Slope `1/2` (`qou-20sx`, `qou-fbrp`):**
   * On `F = V₂ ⊕ W₃*`, weak isospin `T₃` satisfies `Tr_F(T₃) = 0`, `Tr_F(T₃²) = 1/2`,
     `Tr_F((2 T₃)²) = 2` (`splitT3_traces`), and Killing orthogonality `Tr_F(T₃ Y) = 0`
     (`splitT3_orthogonal_splitY`). Tracelessness `Tr_F(Y) = 0` forces `y₃ = -(2/3) y₂`
     (`traceless_splitY_iff`), giving `Tr_F((Y/2)²) = 5/6` at `y₂ = -1` (`splitY_half_sq_trace`),
     full-generation traces `Tr_G(T₃²) = 2` and `Tr_G((Y/2)²) = 10/3`, and unrenormalized Weinberg
     angle `sin²θ_W⁰ = 3/8` on both `F` and `G` (`weinberg_trace_ratio_three_eighths`).
   * Either coideal highest-weight neutrality `Q(ν_L) = 0` or Killing-norm closure
     `Tr_F(Q²) = 4/3` with `Q(ν_L) = 0` unconditionally forces the Gell-Mann–Nishijima slope
     `α_Y = 1/2` in `Q = T₃ + α_Y Y` (`gmn_slope_half_iff`, `gmn_slope_half_from_killing_norm`),
     deriving `Y(Q_L) = 1/3`, `c = 1/6`, `(q_u, q_d) = (2/3, -1/3)`, `(Q_p, Q_n) = (1, 0)`, and
     all three chiral anomaly cancellations (`chiral_generation_anomaly_cancellation`).

4. **Section 4 — Separated-Hadron `Z`-Channel Removal (`CoulombNeedsZRemoval` Bridge & `< 10⁻²⁸⁰` Yukawa Suppression):**
   * Exact neutral-current residuals of `CoulombNeedsZRemoval.exch` at arbitrary `λ`
     (`exch_at_one_pp_eq_nn`, `exch_residuals_exact`, `exch_at_weinberg_three_eighths`).
   * Pure `Real.sum_le_exp_of_nonneg` proof that `0 < exp(-x) < 10⁻²⁸² < 10⁻²⁸⁰` for every
     dimensionless Compton separation `x ≥ 653` (`yukawaZ_lt_ten_neg_282`), suppressing all
     neutral-current `Z`-contamination relative to `e²` below `10⁻²⁸⁰`
     (`nuclear_z_channel_coulomb_isolation_280_digits`).

-- Ref: [jimbo1986] https://doi.org/10.1007/BF00400222
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01394347
-- Ref: [ram1997] https://doi.org/10.1112/S0024611597000282
-/

namespace QOU.QBeta.CrossNucleonPairWedderburnZRemoval

open scoped BigOperators
open QOU.Mathlib (ballot dimHLF_two_row_sq_sum)
open QOU.SchurWeyl (ocneanuWeight ocneanuWeight_conventionD_eq_zero_of_three_rows)
open QOU.QBeta.WeightedTraceSide (Kw R Rinv rightTrace leftTrace rightTrace_R rightTrace_Rinv
  leftTrace_R)
open QOU.QBeta.PairTermSectorSymmetry (pairTerm not_coulomb_of_pinned_alpha)
open QOU.QBeta.CoulombNeedsZRemoval (exch CoulombShape coulombShape_iff_Z_removed)
open QOU.MassTheory.QuarkChargeReduction (qu qd charges_of_c)

/-! ## Section 1: Convention-D Two-Row Wedderburn Accounting on `H₇(q)` and `H₈(q)` -/

section TwoRowWedderburnAccounting

/-- Two-row ballot dimensions `(1, 6, 14, 14)` on `H₇(q)` (`λ ∈ {(7,0), (6,1), (5,2), (4,3)}`),
their Wedderburn square-sum `429 = C₇`, and the Convention-D radical corank `7! - 429 = 4,611`. -/
theorem h7_twoRow_wedderburn_reduction :
    ballot 7 0 = 1 ∧
    ballot 7 1 = 6 ∧
    ballot 7 2 = 14 ∧
    ballot 7 3 = 14 ∧
    (ballot 7 0) ^ 2 + (ballot 7 1) ^ 2 + (ballot 7 2) ^ 2 + (ballot 7 3) ^ 2 = 429 ∧
    catalan 7 = 429 ∧
    Nat.factorial 7 - 429 = 4611 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_, by decide⟩
  rw [catalan_eq_centralBinom_div]
  decide

/-- Two-row ballot dimensions `(1, 7, 20, 28, 14)` on `H₈(q)`
(`λ ∈ {(8,0), (7,1), (6,2), (5,3), (4,4)}`), their Wedderburn square-sum `1,430 = C₈`, and the
Convention-D radical corank `8! - 1,430 = 38,890`. -/
theorem h8_twoRow_wedderburn_reduction :
    ballot 8 0 = 1 ∧
    ballot 8 1 = 7 ∧
    ballot 8 2 = 20 ∧
    ballot 8 3 = 28 ∧
    ballot 8 4 = 14 ∧
    (ballot 8 0) ^ 2 + (ballot 8 1) ^ 2 + (ballot 8 2) ^ 2 + (ballot 8 3) ^ 2 +
      (ballot 8 4) ^ 2 = 1430 ∧
    catalan 8 = 1430 ∧
    Nat.factorial 8 - 1430 = 38890 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, ?_, by decide⟩
  rw [catalan_eq_centralBinom_div]
  decide

/-- Division-free balanced quantum integer `[m]_q = ∑_{s=0}^{m-1} q^{m-1-s} qi^s` over any
commutative ring `R`. When `q * qi = 1`, this equals `(q^m - qi^m) / (q - qi)`. -/
def qIntSum {R : Type*} [CommRing R] (q qi : R) (m : ℕ) : R :=
  ∑ s ∈ Finset.range m, q ^ (m - 1 - s) * qi ^ s

/-- Telescoping identity `(q - qi) * [m]_q = q^m - qi^m` over any commutative ring `R`. -/
theorem mul_qIntSum_eq_pow_sub {R : Type*} [CommRing R] (q qi : R) (m : ℕ) :
    (q - qi) * qIntSum q qi m = q ^ m - qi ^ m := by
  induction m with
  | zero =>
    simp [qIntSum]
  | succ m ih =>
    cases m with
    | zero =>
      simp [qIntSum]
    | succ n =>
      have hsplit :
          qIntSum q qi (n + 2) = q * qIntSum q qi (n + 1) + qi ^ (n + 1) := by
        unfold qIntSum
        rw [Finset.sum_range_succ, Finset.mul_sum]
        have hlast : q ^ (n + 2 - 1 - (n + 1)) * qi ^ (n + 1) = qi ^ (n + 1) := by
          have hz : n + 2 - 1 - (n + 1) = 0 := by omega
          rw [hz, pow_zero, one_mul]
        rw [hlast]
        congr 1
        refine Finset.sum_congr rfl fun s hs => ?_
        have hlt : s < n + 1 := Finset.mem_range.mp hs
        have hexp : n + 2 - 1 - s = (n + 1 - 1 - s) + 1 := by omega
        rw [hexp, pow_succ]
        ring
      rw [hsplit, mul_add, ← mul_assoc]
      have hcomm : (q - qi) * q = q * (q - qi) := by ring
      rw [hcomm, mul_assoc, ih]
      ring

/-- Clebsch–Gordan two-box step `(q + qi) * [m + 1]_q = [m + 2]_q + [m]_q` (`1 ≤ m ≤ 7`) over any
commutative ring `R` whenever `q * qi = 1`. -/
theorem qIntSum_two_mul_steps {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) :
    qIntSum q qi 1 = 1 ∧
    qIntSum q qi 2 = q + qi ∧
    (q + qi) * qIntSum q qi 2 = qIntSum q qi 3 + qIntSum q qi 1 ∧
    (q + qi) * qIntSum q qi 3 = qIntSum q qi 4 + qIntSum q qi 2 ∧
    (q + qi) * qIntSum q qi 4 = qIntSum q qi 5 + qIntSum q qi 3 ∧
    (q + qi) * qIntSum q qi 5 = qIntSum q qi 6 + qIntSum q qi 4 ∧
    (q + qi) * qIntSum q qi 6 = qIntSum q qi 7 + qIntSum q qi 5 ∧
    (q + qi) * qIntSum q qi 7 = qIntSum q qi 8 + qIntSum q qi 6 ∧
    (q + qi) * qIntSum q qi 8 = qIntSum q qi 9 + qIntSum q qi 7 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [qIntSum]
  · simp [qIntSum, Finset.sum_range_succ]
  · simp only [qIntSum, Finset.sum_range_succ, Finset.sum_range_zero]; linear_combination 1 * hqi
  · simp only [qIntSum, Finset.sum_range_succ, Finset.sum_range_zero]
    linear_combination (q + qi) * hqi
  · simp only [qIntSum, Finset.sum_range_succ, Finset.sum_range_zero]
    linear_combination (q ^ 2 + q * qi + qi ^ 2) * hqi
  · simp only [qIntSum, Finset.sum_range_succ, Finset.sum_range_zero]
    linear_combination (q ^ 3 + q ^ 2 * qi + q * qi ^ 2 + qi ^ 3) * hqi
  · simp only [qIntSum, Finset.sum_range_succ, Finset.sum_range_zero]
    linear_combination (q ^ 4 + q ^ 3 * qi + q ^ 2 * qi ^ 2 + q * qi ^ 3 + qi ^ 4) * hqi
  · simp only [qIntSum, Finset.sum_range_succ, Finset.sum_range_zero]
    linear_combination
      (q ^ 5 + q ^ 4 * qi + q ^ 3 * qi ^ 2 + q ^ 2 * qi ^ 3 + q * qi ^ 4 + qi ^ 5) * hqi
  · simp only [qIntSum, Finset.sum_range_succ, Finset.sum_range_zero]
    linear_combination
      (q ^ 6 + q ^ 5 * qi + q ^ 4 * qi ^ 2 + q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 4 + q * qi ^ 5 +
        qi ^ 6) * hqi

/-- Quantum Schur–Weyl character decompositions on `(V₂)^{⊗5}` and `(V₂)^{⊗6}`, used to evaluate
single-crossing generator traces on `H₇(q)` and `H₈(q)` by column-removal branching. -/
theorem h5_h6_quantum_schur_weyl_decomp {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) :
    (1 * qIntSum q qi 6 + 4 * qIntSum q qi 4 + 5 * qIntSum q qi 2 = (q + qi) ^ 5) ∧
    (1 * qIntSum q qi 7 + 5 * qIntSum q qi 5 + 9 * qIntSum q qi 3 + 5 * qIntSum q qi 1 =
      (q + qi) ^ 6) := by
  obtain ⟨s1, s2, st2, st3, st4, st5, st6, -, -⟩ := qIntSum_two_mul_steps q qi hqi
  have p2 : qIntSum q qi 3 + qIntSum q qi 1 = (q + qi) ^ 2 := by
    linear_combination -st2 + (q + qi) * s2
  have p3 : qIntSum q qi 4 + 2 * qIntSum q qi 2 = (q + qi) ^ 3 := by
    linear_combination -st3 - (q + qi) * s1 + s2 + (q + qi) * p2
  have p4 : qIntSum q qi 5 + 3 * qIntSum q qi 3 + 2 * qIntSum q qi 1 = (q + qi) ^ 4 := by
    linear_combination -st4 - 2 * st2 + (q + qi) * p3
  have p5 : 1 * qIntSum q qi 6 + 4 * qIntSum q qi 4 + 5 * qIntSum q qi 2 = (q + qi) ^ 5 := by
    linear_combination -st5 - 3 * st3 - 2 * (q + qi) * s1 + 2 * s2 + (q + qi) * p4
  have p6 :
      1 * qIntSum q qi 7 + 5 * qIntSum q qi 5 + 9 * qIntSum q qi 3 + 5 * qIntSum q qi 1 =
        (q + qi) ^ 6 := by
    linear_combination -st6 - 4 * st4 - 5 * st2 + (q + qi) * p5
  exact ⟨p5, p6⟩

/-- **Quantum Schur–Weyl Character Decomposition on `(V₂)^{⊗7}` (`[CommRing R]`):**
`1·[8]_q + 6·[6]_q + 14·[4]_q + 14·[2]_q = (q + qi)^7` whenever `q * qi = 1`. -/
theorem h7_quantum_schur_weyl_decomp {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) :
    1 * qIntSum q qi 8 + 6 * qIntSum q qi 6 + 14 * qIntSum q qi 4 + 14 * qIntSum q qi 2 =
      (q + qi) ^ 7 := by
  obtain ⟨s1, s2, -, st3, -, st5, -, st7, -⟩ := qIntSum_two_mul_steps q qi hqi
  have p6 := (h5_h6_quantum_schur_weyl_decomp q qi hqi).2
  linear_combination -st7 - 5 * st5 - 9 * st3 - 5 * (q + qi) * s1 + 5 * s2 + (q + qi) * p6

/-- **Quantum Schur–Weyl Character Decomposition on `(V₂)^{⊗8}` (`[CommRing R]`):**
`1·[9]_q + 7·[7]_q + 20·[5]_q + 28·[3]_q + 14·[1]_q = (q + qi)^8` whenever `q * qi = 1`. -/
theorem h8_quantum_schur_weyl_decomp {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) :
    1 * qIntSum q qi 9 + 7 * qIntSum q qi 7 + 20 * qIntSum q qi 5 + 28 * qIntSum q qi 3 +
      14 * qIntSum q qi 1 = (q + qi) ^ 8 := by
  obtain ⟨-, -, st2, -, st4, -, st6, -, st8⟩ := qIntSum_two_mul_steps q qi hqi
  have p7 := h7_quantum_schur_weyl_decomp q qi hqi
  linear_combination -st8 - 6 * st6 - 14 * st4 - 14 * st2 + (q + qi) * p7


/-! ### Convention-D Markov parameters over a commutative ring

Over a commutative ring, `q⁻¹` is `Ring.inverse q` and `(q² + 1)⁻¹` is `Ring.inverse (q² + 1)`
(the field inverses over a field, by `Ring.inverse_eq_inv`); nonvanishing hypotheses become
`IsUnit`. Moved from the Transcendental file (per-theorem strangler, milestone `qou-tnz0`). -/

/-- A right inverse is the `Ring.inverse`. -/
theorem ringInverse_eq_of_mul_eq_one {R : Type*} [CommRing R] {a b : R} (h : a * b = 1) :
    Ring.inverse a = b := by
  have hu : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc Ring.inverse a = Ring.inverse a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel _ hu, one_mul]

/-- Convention-D Markov parameter `z_D(q) = q³ (q² + 1)⁻¹`. -/
noncomputable def zD {R : Type*} [CommRing R] (q : R) : R := q ^ 3 * Ring.inverse (q ^ 2 + 1)

/-- Inverse-crossing Convention-D Markov parameter `z̄_D(q) = (q (q² + 1))⁻¹`. -/
noncomputable def zDBar {R : Type*} [CommRing R] (q : R) : R := Ring.inverse (q * (q ^ 2 + 1))

section UnitAlgebra

variable {R : Type*} [CommRing R] {q : R}

/-- `z̄_D(q) = q⁻¹ (q² + 1)⁻¹`. -/
theorem zDBar_eq (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) :
    zDBar q = Ring.inverse q * Ring.inverse (q ^ 2 + 1) := by
  have h1 := Ring.mul_inverse_cancel q hq
  have h2 := Ring.mul_inverse_cancel _ hq21
  apply ringInverse_eq_of_mul_eq_one
  linear_combination ((q ^ 2 + 1) * Ring.inverse (q ^ 2 + 1)) * h1 + h2

/-- `[2]_q⁻¹ = (q + q⁻¹)⁻¹ = q (q² + 1)⁻¹`. -/
theorem inverse_q_add_inv (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (q + Ring.inverse q) = q * Ring.inverse (q ^ 2 + 1) := by
  have h1 := Ring.mul_inverse_cancel q hq
  have h2 := Ring.mul_inverse_cancel _ hq21
  apply ringInverse_eq_of_mul_eq_one
  linear_combination Ring.inverse (q ^ 2 + 1) * h1 + h2

/-- `(q + q⁻¹) · q (q² + 1)⁻¹ = 1`. -/
theorem q_add_inv_mul_eq_one (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) :
    (q + Ring.inverse q) * (q * Ring.inverse (q ^ 2 + 1)) = 1 := by
  have h1 := Ring.mul_inverse_cancel q hq
  have h2 := Ring.mul_inverse_cancel _ hq21
  linear_combination Ring.inverse (q ^ 2 + 1) * h1 + h2

/-- `[2]_q = q + q⁻¹` is a unit. -/
theorem q_add_inv_isUnit (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) :
    IsUnit (q + Ring.inverse q) :=
  IsUnit.of_mul_eq_one _ (q_add_inv_mul_eq_one hq hq21)

/-- `((q + q⁻¹)^N)⁻¹ = (q (q² + 1)⁻¹)^N`. -/
theorem inverse_q_add_inv_pow (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) (N : ℕ) :
    Ring.inverse ((q + Ring.inverse q) ^ N) = (q * Ring.inverse (q ^ 2 + 1)) ^ N := by
  apply ringInverse_eq_of_mul_eq_one
  rw [← mul_pow, q_add_inv_mul_eq_one hq hq21, one_pow]

/-- `(q⁻² + 1)⁻¹ = q² (q² + 1)⁻¹`. -/
theorem inverse_inv_sq_add_one (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (Ring.inverse q ^ 2 + 1) = q ^ 2 * Ring.inverse (q ^ 2 + 1) := by
  have h1 := Ring.mul_inverse_cancel q hq
  have h2 := Ring.mul_inverse_cancel _ hq21
  apply ringInverse_eq_of_mul_eq_one
  linear_combination ((q * Ring.inverse q + 1) * Ring.inverse (q ^ 2 + 1)) * h1 + h2

end UnitAlgebra

/-- Bar-involution and skein difference on Convention-D Markov parameters:
`z_D(q⁻¹) = z̄_D(q)` and `z_D(q) - z̄_D(q) = q - q⁻¹`. -/
theorem zD_bar_and_skein_diff {R : Type*} [CommRing R] (q : R) (hq : IsUnit q)
    (hq21 : IsUnit (q ^ 2 + 1)) :
    zD (Ring.inverse q) = zDBar q ∧ zD q - zDBar q = q - Ring.inverse q := by
  have h1 := Ring.mul_inverse_cancel q hq
  have h2 := Ring.mul_inverse_cancel _ hq21
  unfold zD
  rw [inverse_inv_sq_add_one hq hq21, zDBar_eq hq hq21]
  constructor
  · linear_combination (Ring.inverse q * Ring.inverse (q ^ 2 + 1) * (q * Ring.inverse q + 1)) * h1
  · linear_combination (q - Ring.inverse q) * h2 + Ring.inverse (q ^ 2 + 1) * q * h1

/-- Closed-form Convention-D Ocneanu weight `w_{(N-k, k)}(q, z_D) = [N - 2k + 1]_q (q + q⁻¹)^{-N}`
on two-row blocks `(N - k, k) ⊢ N`. -/
noncomputable def twoRowWeightD {R : Type*} [CommRing R] (q : R) (N k : ℕ) : R :=
  qIntSum q (Ring.inverse q) (N - 2 * k + 1) * Ring.inverse ((q + Ring.inverse q) ^ N)

/-- At `z = z_D(q)` the Ocneanu weight of a Young diagram with at least three rows vanishes:
the cell `(2, 0)` has numerator factor `0`. -/
theorem ocneanuWeight_zD_eq_zero_of_three_rows {R : Type*} [CommRing R] (q : R)
    (hq21 : IsUnit (q ^ 2 + 1)) (mu : YoungDiagram) (h : 0 < mu.rowLen 2) :
    QOU.SchurWeyl.ocneanuWeight q (zD q) mu = 0 := by
  have h2 := Ring.mul_inverse_cancel _ hq21
  have hmem : (2, 0) ∈ mu.cells := by
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen]
    exact h
  have hfac : q ^ (2 * (2, 0).1) * (q ^ 2 - 1 - q * zD q) + q ^ (2 * (2, 0).2 + 1) * zD q = 0 := by
    unfold zD
    simp only [Nat.mul_zero, Nat.zero_add, pow_one, Nat.reduceMul]
    linear_combination (-(q ^ 4 * (q ^ 2 - 1))) * h2
  have hzero : ∏ c ∈ mu.cells,
      (q ^ (2 * c.1) * (q ^ 2 - 1 - q * zD q) + q ^ (2 * c.2 + 1) * zD q) = 0 :=
    Finset.prod_eq_zero hmem hfac
  rw [QOU.SchurWeyl.ocneanuWeight, hzero, zero_mul]

/-- Any weighted sum over partitions of `N` weighted by `QOU.SchurWeyl.ocneanuWeight q (zD q)` kills every
diagram with `0 < μ.rowLen 2` (`ℓ(μ) ≥ 3`), leaving only the `ℓ(μ) ≤ 2` summands. -/
theorem ocneanu_conventionD_sum_restricts_to_twoRow {R : Type*} [CommRing R] {ι : Type*}
    (s : Finset ι) (μ : ι → YoungDiagram) (χ : ι → R) (q : R) (hq21 : IsUnit (q ^ 2 + 1)) :
    ∑ i ∈ s, QOU.SchurWeyl.ocneanuWeight q (zD q) (μ i) * χ i =
      ∑ i ∈ s.filter (fun i => (μ i).rowLen 2 = 0), QOU.SchurWeyl.ocneanuWeight q (zD q) (μ i) * χ i := by
  rw [Finset.sum_filter]
  refine Finset.sum_congr rfl fun i _ => ?_
  rcases Nat.eq_zero_or_pos ((μ i).rowLen 2) with h0 | hpos
  · simp [h0]
  · have hne : (μ i).rowLen 2 ≠ 0 := Nat.pos_iff_ne_zero.mp hpos
    simp only [hne, ↓reduceIte]
    rw [ocneanuWeight_zD_eq_zero_of_three_rows q hq21 (μ i) hpos, zero_mul]

/-- **Normalized two-row weight sum on `H₇(q)` (`∑ d_λ w_λ = 1`).** -/
theorem h7_twoRowWeightD_sum_eq_one {R : Type*} [CommRing R] (q : R) (hq : IsUnit q)
    (hq21 : IsUnit (q ^ 2 + 1)) :
    1 * twoRowWeightD q 7 0 + 6 * twoRowWeightD q 7 1 + 14 * twoRowWeightD q 7 2 +
      14 * twoRowWeightD q 7 3 = 1 := by
  have hx := q_add_inv_mul_eq_one hq hq21
  have hsw := h7_quantum_schur_weyl_decomp q (Ring.inverse q) (Ring.mul_inverse_cancel q hq)
  unfold twoRowWeightD
  simp only [Nat.reduceMul, Nat.reduceSub, Nat.reduceAdd]
  rw [inverse_q_add_inv_pow hq hq21]
  calc
    1 * (qIntSum q (Ring.inverse q) 8 * (q * Ring.inverse (q ^ 2 + 1)) ^ 7) +
        6 * (qIntSum q (Ring.inverse q) 6 * (q * Ring.inverse (q ^ 2 + 1)) ^ 7) +
        14 * (qIntSum q (Ring.inverse q) 4 * (q * Ring.inverse (q ^ 2 + 1)) ^ 7) +
        14 * (qIntSum q (Ring.inverse q) 2 * (q * Ring.inverse (q ^ 2 + 1)) ^ 7)
      = (1 * qIntSum q (Ring.inverse q) 8 + 6 * qIntSum q (Ring.inverse q) 6 +
          14 * qIntSum q (Ring.inverse q) 4 + 14 * qIntSum q (Ring.inverse q) 2) *
          (q * Ring.inverse (q ^ 2 + 1)) ^ 7 := by ring
    _ = (q + Ring.inverse q) ^ 7 * (q * Ring.inverse (q ^ 2 + 1)) ^ 7 := by rw [hsw]
    _ = 1 := by rw [← mul_pow, hx, one_pow]

/-- **Normalized two-row weight sum on `H₈(q)` (`∑ d_λ w_λ = 1`).** -/
theorem h8_twoRowWeightD_sum_eq_one {R : Type*} [CommRing R] (q : R) (hq : IsUnit q)
    (hq21 : IsUnit (q ^ 2 + 1)) :
    1 * twoRowWeightD q 8 0 + 7 * twoRowWeightD q 8 1 + 20 * twoRowWeightD q 8 2 +
      28 * twoRowWeightD q 8 3 + 14 * twoRowWeightD q 8 4 = 1 := by
  have hx := q_add_inv_mul_eq_one hq hq21
  have hsw := h8_quantum_schur_weyl_decomp q (Ring.inverse q) (Ring.mul_inverse_cancel q hq)
  unfold twoRowWeightD
  simp only [Nat.reduceMul, Nat.reduceSub, Nat.reduceAdd]
  rw [inverse_q_add_inv_pow hq hq21]
  calc
    1 * (qIntSum q (Ring.inverse q) 9 * (q * Ring.inverse (q ^ 2 + 1)) ^ 8) +
        7 * (qIntSum q (Ring.inverse q) 7 * (q * Ring.inverse (q ^ 2 + 1)) ^ 8) +
        20 * (qIntSum q (Ring.inverse q) 5 * (q * Ring.inverse (q ^ 2 + 1)) ^ 8) +
        28 * (qIntSum q (Ring.inverse q) 3 * (q * Ring.inverse (q ^ 2 + 1)) ^ 8) +
        14 * (qIntSum q (Ring.inverse q) 1 * (q * Ring.inverse (q ^ 2 + 1)) ^ 8)
      = (1 * qIntSum q (Ring.inverse q) 9 + 7 * qIntSum q (Ring.inverse q) 7 +
          20 * qIntSum q (Ring.inverse q) 5 + 28 * qIntSum q (Ring.inverse q) 3 +
          14 * qIntSum q (Ring.inverse q) 1) * (q * Ring.inverse (q ^ 2 + 1)) ^ 8 := by ring
    _ = (q + Ring.inverse q) ^ 8 * (q * Ring.inverse (q ^ 2 + 1)) ^ 8 := by rw [hsw]
    _ = 1 := by rw [← mul_pow, hx, one_pow]

/-- **Two-row single-generator character sum on `H₇(q)` (`∑ w_λ χ^λ(σ_i) = z_D`, `σ_i⁻¹ ↦ z̄_D`).**
On the four two-row blocks `(7,0), (6,1), (5,2), (4,3)`, column-removal branching gives the
generator traces `(q, 5q - q⁻¹, 10q - 4q⁻¹, 9q - 5q⁻¹)`; their Convention-D weighted sum is
`z_D = q³ (q² + 1)⁻¹` (and `z̄_D = (q (q² + 1))⁻¹` for `σ_i⁻¹`). -/
theorem h7_twoRow_gen_trace_eq_zD {R : Type*} [CommRing R] (q : R) (hq : IsUnit q)
    (hq21 : IsUnit (q ^ 2 + 1)) :
    (twoRowWeightD q 7 0 * q +
      twoRowWeightD q 7 1 * (5 * q - Ring.inverse q) +
      twoRowWeightD q 7 2 * (10 * q - 4 * Ring.inverse q) +
      twoRowWeightD q 7 3 * (9 * q - 5 * Ring.inverse q) = zD q) ∧
    (twoRowWeightD q 7 0 * (q - (q - Ring.inverse q)) +
      twoRowWeightD q 7 1 * ((5 * q - Ring.inverse q) - 6 * (q - Ring.inverse q)) +
      twoRowWeightD q 7 2 * ((10 * q - 4 * Ring.inverse q) - 14 * (q - Ring.inverse q)) +
      twoRowWeightD q 7 3 * ((9 * q - 5 * Ring.inverse q) - 14 * (q - Ring.inverse q)) =
        zDBar q) := by
  have hqi := Ring.mul_inverse_cancel q hq
  have hs := Ring.mul_inverse_cancel _ hq21
  have hx := q_add_inv_mul_eq_one hq hq21
  have hsw7 := h7_quantum_schur_weyl_decomp q (Ring.inverse q) hqi
  have hsw5 := (h5_h6_quantum_schur_weyl_decomp q (Ring.inverse q) hqi).1
  have hpos :
      twoRowWeightD q 7 0 * q +
        twoRowWeightD q 7 1 * (5 * q - Ring.inverse q) +
        twoRowWeightD q 7 2 * (10 * q - 4 * Ring.inverse q) +
        twoRowWeightD q 7 3 * (9 * q - 5 * Ring.inverse q) = zD q := by
    unfold twoRowWeightD zD
    simp only [Nat.reduceMul, Nat.reduceSub, Nat.reduceAdd]
    rw [inverse_q_add_inv_pow hq hq21]
    set x := q + Ring.inverse q
    set t := q * Ring.inverse (q ^ 2 + 1)
    calc
      qIntSum q (Ring.inverse q) 8 * t ^ 7 * q +
          qIntSum q (Ring.inverse q) 6 * t ^ 7 * (5 * q - Ring.inverse q) +
          qIntSum q (Ring.inverse q) 4 * t ^ 7 * (10 * q - 4 * Ring.inverse q) +
          qIntSum q (Ring.inverse q) 2 * t ^ 7 * (9 * q - 5 * Ring.inverse q)
        = q * (1 * qIntSum q (Ring.inverse q) 8 + 6 * qIntSum q (Ring.inverse q) 6 +
              14 * qIntSum q (Ring.inverse q) 4 + 14 * qIntSum q (Ring.inverse q) 2) * t ^ 7 -
            x * (1 * qIntSum q (Ring.inverse q) 6 + 4 * qIntSum q (Ring.inverse q) 4 +
              5 * qIntSum q (Ring.inverse q) 2) * t ^ 7 := by ring
      _ = q * x ^ 7 * t ^ 7 - x * x ^ 5 * t ^ 7 := by rw [hsw7, hsw5]
      _ = q * (x * t) ^ 7 - (x * t) ^ 6 * t := by ring
      _ = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
        rw [hx]
        linear_combination (-q) * hs
  refine ⟨hpos, ?_⟩
  have h1 := h7_twoRowWeightD_sum_eq_one q hq hq21
  have hdiff := (zD_bar_and_skein_diff q hq hq21).2
  linear_combination hpos - (q - Ring.inverse q) * h1 + hdiff

/-- **Two-row single-generator character sum on `H₈(q)` (`∑ w_λ χ^λ(σ_i) = z_D`, `σ_i⁻¹ ↦ z̄_D`).**
On the five two-row blocks `(8,0), (7,1), (6,2), (5,3), (4,4)`, column-removal branching gives the
generator traces `(q, 6q - q⁻¹, 15q - 5q⁻¹, 19q - 9q⁻¹, 9q - 5q⁻¹)`; their Convention-D weighted
sum is `z_D` (and `z̄_D` for `σ_i⁻¹`). -/
theorem h8_twoRow_gen_trace_eq_zD {R : Type*} [CommRing R] (q : R) (hq : IsUnit q)
    (hq21 : IsUnit (q ^ 2 + 1)) :
    (twoRowWeightD q 8 0 * q +
      twoRowWeightD q 8 1 * (6 * q - Ring.inverse q) +
      twoRowWeightD q 8 2 * (15 * q - 5 * Ring.inverse q) +
      twoRowWeightD q 8 3 * (19 * q - 9 * Ring.inverse q) +
      twoRowWeightD q 8 4 * (9 * q - 5 * Ring.inverse q) = zD q) ∧
    (twoRowWeightD q 8 0 * (q - (q - Ring.inverse q)) +
      twoRowWeightD q 8 1 * ((6 * q - Ring.inverse q) - 7 * (q - Ring.inverse q)) +
      twoRowWeightD q 8 2 * ((15 * q - 5 * Ring.inverse q) - 20 * (q - Ring.inverse q)) +
      twoRowWeightD q 8 3 * ((19 * q - 9 * Ring.inverse q) - 28 * (q - Ring.inverse q)) +
      twoRowWeightD q 8 4 * ((9 * q - 5 * Ring.inverse q) - 14 * (q - Ring.inverse q)) =
        zDBar q) := by
  have hqi := Ring.mul_inverse_cancel q hq
  have hs := Ring.mul_inverse_cancel _ hq21
  have hx := q_add_inv_mul_eq_one hq hq21
  have hsw8 := h8_quantum_schur_weyl_decomp q (Ring.inverse q) hqi
  have hsw6 := (h5_h6_quantum_schur_weyl_decomp q (Ring.inverse q) hqi).2
  have hpos :
      twoRowWeightD q 8 0 * q +
        twoRowWeightD q 8 1 * (6 * q - Ring.inverse q) +
        twoRowWeightD q 8 2 * (15 * q - 5 * Ring.inverse q) +
        twoRowWeightD q 8 3 * (19 * q - 9 * Ring.inverse q) +
        twoRowWeightD q 8 4 * (9 * q - 5 * Ring.inverse q) = zD q := by
    unfold twoRowWeightD zD
    simp only [Nat.reduceMul, Nat.reduceSub, Nat.reduceAdd]
    rw [inverse_q_add_inv_pow hq hq21]
    set x := q + Ring.inverse q
    set t := q * Ring.inverse (q ^ 2 + 1)
    calc
      qIntSum q (Ring.inverse q) 9 * t ^ 8 * q +
          qIntSum q (Ring.inverse q) 7 * t ^ 8 * (6 * q - Ring.inverse q) +
          qIntSum q (Ring.inverse q) 5 * t ^ 8 * (15 * q - 5 * Ring.inverse q) +
          qIntSum q (Ring.inverse q) 3 * t ^ 8 * (19 * q - 9 * Ring.inverse q) +
          qIntSum q (Ring.inverse q) 1 * t ^ 8 * (9 * q - 5 * Ring.inverse q)
        = q * (1 * qIntSum q (Ring.inverse q) 9 + 7 * qIntSum q (Ring.inverse q) 7 +
              20 * qIntSum q (Ring.inverse q) 5 + 28 * qIntSum q (Ring.inverse q) 3 +
              14 * qIntSum q (Ring.inverse q) 1) * t ^ 8 -
            x * (1 * qIntSum q (Ring.inverse q) 7 + 5 * qIntSum q (Ring.inverse q) 5 +
              9 * qIntSum q (Ring.inverse q) 3 + 5 * qIntSum q (Ring.inverse q) 1) * t ^ 8 := by
            ring
      _ = q * x ^ 8 * t ^ 8 - x * x ^ 6 * t ^ 8 := by rw [hsw8, hsw6]
      _ = q * (x * t) ^ 8 - (x * t) ^ 7 * t := by ring
      _ = q ^ 3 * Ring.inverse (q ^ 2 + 1) := by
        rw [hx]
        linear_combination (-q) * hs
  refine ⟨hpos, ?_⟩
  have h1 := h8_twoRowWeightD_sum_eq_one q hq hq21
  have hdiff := (zD_bar_and_skein_diff q hq hq21).2
  linear_combination hpos - (q - Ring.inverse q) * h1 + hdiff

end TwoRowWedderburnAccounting

/-! ## Section 2: Extending `WeightedTraceSide` to `H₇(q), H₈(q)` & Cross-Nucleon Pair Identities -/

section WeightedTraceExtension

variable {F : Type*} [CommRing F]

/-- Closing one right spectator strand of `Ř` (`H₇(q)` layout `L7e`) and normalizing by the
unlinked spectator weight `[2]_q = q + q⁻¹` yields the exact Convention-D scalar `z_D(q)`. -/
theorem rightTrace_R_norm_eq_zD (q : F) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (x x' : Fin 2) :
    rightTrace (Kw q) (R q) x x' * Ring.inverse (q + Ring.inverse q) =
      if x = x' then zD q else 0 := by
  rw [rightTrace_R q, inverse_q_add_inv hq hq21]
  split_ifs
  · unfold zD; ring
  · simp

/-- Closing one right spectator strand of `Ř⁻¹` (`H₇(q)` layout `L7e`) and normalizing by
`q + q⁻¹` yields the exact inverse-crossing scalar `z̄_D(q) = (q (q² + 1))⁻¹`. -/
theorem rightTrace_Rinv_norm_eq_zDBar (q : F) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (x x' : Fin 2) :
    rightTrace (Kw q) (Rinv q) x x' * Ring.inverse (q + Ring.inverse q) =
      if x = x' then zDBar q else 0 := by
  have hqi := Ring.mul_inverse_cancel q hq
  rw [rightTrace_Rinv q, inverse_q_add_inv hq hq21, zDBar_eq hq hq21]
  split_ifs
  · linear_combination (Ring.inverse q * Ring.inverse (q ^ 2 + 1)) * hqi
  · simp

/-- Two-step right-spectator closure (`H₈(q)` layout `L8e`, closing strand 7 into strand 6 via `Y₂`
and strand 6 into strand 5 via `Y₁` with weight `K ⊗ K`). -/
def rightTrace2 (w : Fin 2 → F)
    (Y₁ Y₂ : Fin 2 → Fin 2 → Fin 2 → Fin 2 → F) (x x' : Fin 2) : F :=
  ∑ y, ∑ y', w y * Y₁ x y x' y' * rightTrace w Y₂ y y'

/-- **Two-step right stabilization on `H₈(q)` (`Ř₅ Ř₆`):**
normalized by `(q + q⁻¹)²`, closing two right spectators through `Ř₅ Ř₆` leaves the scalar
`z_D(q)²` on strand 5. -/
theorem rightTrace2_R_norm_eq_zD_sq (q : F) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1))
    (x x' : Fin 2) :
    rightTrace2 (Kw q) (R q) (R q) x x' * Ring.inverse ((q + Ring.inverse q) ^ 2) =
      if x = x' then (zD q) ^ 2 else 0 := by
  unfold rightTrace2
  simp only [rightTrace_R q, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]
  have hinner : ∑ y, Kw q y * R q x y x' y * q ^ 2 = rightTrace (Kw q) (R q) x x' * q ^ 2 := by
    unfold rightTrace; rw [Finset.sum_mul]
  rw [hinner, rightTrace_R q, inverse_q_add_inv_pow hq hq21]
  split_ifs
  · unfold zD; ring
  · simp

/-- **Mixed two-step right stabilization on `H₈(q)` (`Ř₅ Ř₆⁻¹`):**
normalized by `(q + q⁻¹)²`, closing two right spectators through `Ř₅ Ř₆⁻¹` leaves the bar-even
scalar `z_D(q) · z̄_D(q) = q² (q² + 1)⁻²` on strand 5. -/
theorem rightTrace2_R_Rinv_norm_eq_zD_mul_zDBar (q : F) (hq : IsUnit q)
    (hq21 : IsUnit (q ^ 2 + 1)) (x x' : Fin 2) :
    (rightTrace2 (Kw q) (R q) (Rinv q) x x' * Ring.inverse ((q + Ring.inverse q) ^ 2) =
      if x = x' then zD q * zDBar q else 0) ∧
    zD q * zDBar q = q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := by
  have hqi := Ring.mul_inverse_cancel q hq
  refine ⟨?_, ?_⟩
  · unfold rightTrace2
    simp only [rightTrace_Rinv q, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ,
      ↓reduceIte]
    have hinner :
        ∑ y, Kw q y * R q x y x' y * (Ring.inverse q) ^ 2 =
          rightTrace (Kw q) (R q) x x' * (Ring.inverse q) ^ 2 := by
      unfold rightTrace; rw [Finset.sum_mul]
    rw [hinner, rightTrace_R q, inverse_q_add_inv_pow hq hq21, zDBar_eq hq hq21]
    split_ifs
    · unfold zD
      linear_combination (q ^ 3 * Ring.inverse q * Ring.inverse (q ^ 2 + 1) ^ 2) * hqi
    · simp
  · unfold zD
    rw [zDBar_eq hq hq21]
    linear_combination (q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2) * hqi

/-- Iterated left-spectator partial-trace operator `L_m(q)` induced on the leading strand of block
`B` after tracing out a chain of `m` left spectator crossings (`m = 1` for `H₇(q)` `L7s`, `m = 2`
for `H₈(q)` `L8s`). -/
noncomputable def leftChainOp (q : F) : ℕ → Fin 2 → Fin 2 → F
  | 0, x, x' => if x = x' then 1 else 0
  | m + 1, x, x' => leftTrace (fun y => Kw q y * leftChainOp q m y y) (R q) x x'

/-- **Exact closed form of `m + 1` left spectator crossings (`H₇, H₈`, all `N = 6 + m + 1`):**
for a unit `q`, tracing out `m + 1` left spectators leaves on the first strand of the target block
the diagonal weight-counting operator `diag(1 + (q² + 1)(q^{2m} - q⁻²), 1)`. -/
theorem leftChainOp_succ_closed_form (q : F) (hq : IsUnit q) (m : ℕ) (x x' : Fin 2) :
    leftChainOp q (m + 1) x x' =
      if x = x' then
        (if x = 0 then 1 + (q ^ 2 + 1) * (q ^ (2 * m) - (Ring.inverse q) ^ 2) else 1)
      else 0 := by
  have hqi := Ring.mul_inverse_cancel q hq
  induction m generalizing x x' with
  | zero =>
    rw [leftChainOp]
    simp only [leftChainOp, ↓reduceIte, mul_one]
    rw [leftTrace_R q hq]
    fin_cases x <;> fin_cases x'
    · simp
      linear_combination (q * Ring.inverse q + 1) * hqi
    · simp
    · simp
    · simp
  | succ m ih =>
    rw [leftChainOp]
    have hdiag0 : leftChainOp q (m + 1) 0 0 =
        1 + (q ^ 2 + 1) * (q ^ (2 * m) - (Ring.inverse q) ^ 2) := by
      rw [ih]; simp
    have hdiag1 : leftChainOp q (m + 1) 1 1 = 1 := by
      rw [ih]; simp
    fin_cases x <;> fin_cases x' <;>
      simp [leftTrace, Fin.sum_univ_two, hdiag0, hdiag1, Kw, R]
    · have hexp : q ^ (2 * (m + 1)) = q ^ (2 * m) * q ^ 2 := by ring
      rw [hexp]
      linear_combination (1 - q ^ 2 * (q * Ring.inverse q + 1)) * hqi
    · linear_combination hqi

/-- **`H₈`–`H₇` left-spectator operator collapse (`L₂(q) = (q² + 1) L₁(q) - q² I₂`).** -/
theorem leftChainOp_two_linear_comb (q : F) (hq : IsUnit q) (x x' : Fin 2) :
    leftChainOp q 2 x x' =
      (q ^ 2 + 1) * leftChainOp q 1 x x' - q ^ 2 * leftChainOp q 0 x x' := by
  have hqi := Ring.mul_inverse_cancel q hq
  rw [leftChainOp_succ_closed_form q hq 1, leftChainOp_succ_closed_form q hq 0]
  unfold leftChainOp
  fin_cases x <;> fin_cases x'
  · simp
    linear_combination (1 + q ^ 2) * (q * Ring.inverse q + 1) * hqi
  · simp
  · simp
  · simp

/-- **Non-scalarity of the `m + 1` left-spectator operator:**
for units `q` and `q² + 1` with `(q²)^{m+1} ≠ 1`, the left-closed spectator chain is non-scalar
(`L_{m+1}(0,0) ≠ L_{m+1}(1,1)`). -/
theorem leftChainOp_succ_not_scalar (q : F) (hq : IsUnit q) (hq21 : IsUnit (q ^ 2 + 1)) (m : ℕ)
    (hpow : (q ^ 2) ^ (m + 1) ≠ 1) :
    leftChainOp q (m + 1) 0 0 ≠ leftChainOp q (m + 1) 1 1 := by
  have hqi := Ring.mul_inverse_cancel q hq
  have hs := Ring.inverse_mul_cancel _ hq21
  have h00 : leftChainOp q (m + 1) 0 0 =
      1 + (q ^ 2 + 1) * (q ^ (2 * m) - (Ring.inverse q) ^ 2) := by
    rw [leftChainOp_succ_closed_form q hq m]; simp
  have h11 : leftChainOp q (m + 1) 1 1 = 1 := by
    rw [leftChainOp_succ_closed_form q hq m]; simp
  rw [h00, h11]
  intro h
  apply hpow
  have hdiff : q ^ (2 * m) - (Ring.inverse q) ^ 2 = 0 := by
    linear_combination Ring.inverse (q ^ 2 + 1) * h
      - (q ^ (2 * m) - (Ring.inverse q) ^ 2) * hs
  have hexp : (q ^ 2) ^ (m + 1) = q ^ (2 * m) * q ^ 2 := by ring
  rw [hexp]
  linear_combination q ^ 2 * hdiff + (q * Ring.inverse q + 1) * hqi

/-- Full `K`-trace consistency: closing the target strand of `leftChainOp q m` with `Kw q` gives
`(q + q⁻¹) (q²)^m`, agreeing with right-closing all `m` crossings. -/
theorem full_trace_leftChainOp_eq_right (q : F) (hq : IsUnit q) (m : ℕ) :
    (∑ x, Kw q x * leftChainOp q m x x) = (q + Ring.inverse q) * (q ^ 2) ^ m := by
  have hqi := Ring.mul_inverse_cancel q hq
  cases m with
  | zero =>
    simp [leftChainOp, Fin.sum_univ_two, Kw]
  | succ k =>
    have h00 : leftChainOp q (k + 1) 0 0 =
        1 + (q ^ 2 + 1) * (q ^ (2 * k) - (Ring.inverse q) ^ 2) := by
      rw [leftChainOp_succ_closed_form q hq k]; simp
    have h11 : leftChainOp q (k + 1) 1 1 = 1 := by
      rw [leftChainOp_succ_closed_form q hq k]; simp
    rw [Fin.sum_univ_two, h00, h11]
    simp only [Kw, Matrix.cons_val_zero, Matrix.cons_val_one, mul_one]
    have hexp : (q ^ 2) ^ (k + 1) = q ^ (2 * k) * q ^ 2 := by ring
    rw [hexp]
    linear_combination (-(q * q ^ (2 * k)) - q * (q * Ring.inverse q + 1) - Ring.inverse q) * hqi

/-- Numerator of the all-`q` six-strand/pinned cross-nucleon pair parameter `α₆(q)`. -/
def alphaSixNum (q : F) : F :=
  q ^ 2 * (q ^ 12 - 3 * q ^ 10 + q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 2 * q ^ 2 + 1)

/-- Palindromic degree-14 denominator of `α₆(q)`. -/
def alphaSixDen (q : F) : F :=
  q ^ 14 - 2 * q ^ 12 - q ^ 10 - 2 * q ^ 8 - 2 * q ^ 6 - q ^ 4 - 2 * q ^ 2 + 1

/-- Exact rational pair-term parameter `α₆(q) = N(q) D(q)⁻¹` shared by `L6`, `L7e`, `L7s`, `L8e`,
`L8s`. -/
noncomputable def alphaSix (q : F) : F := alphaSixNum q * Ring.inverse (alphaSixDen q)

/-- Companion bar-involuted pair-term parameter `β₆(q) = α₆(q⁻¹)`. -/
noncomputable def betaSix (q : F) : F := alphaSix (Ring.inverse q)

/-- Palindromicity `q¹⁴ · D(q⁻¹) = D(q)` and factored `(q² + 1)` form of `alphaSixDen`. -/
theorem alphaSixDen_palindromic_and_factored (q : F) (hq : IsUnit q) :
    q ^ 14 * alphaSixDen (Ring.inverse q) = alphaSixDen q ∧
    alphaSixDen q =
      (q ^ 2 + 1) * (q ^ 12 - 3 * q ^ 10 + 2 * q ^ 8 - 4 * q ^ 6 + 2 * q ^ 4 - 3 * q ^ 2 + 1) := by
  have hqi := Ring.mul_inverse_cancel q hq
  unfold alphaSixDen
  set qi := Ring.inverse q
  constructor
  · linear_combination ((q*qi + 1)*(q^12*qi^12 - 2*q^12*qi^10 - q^12*qi^8 - 2*q^12*qi^6 - 2*q^12*qi^4 - q^12*qi^2 - 2*q^12 + q^10*qi^10 - 2*q^10*qi^8 - q^10*qi^6 - 2*q^10*qi^4 - 2*q^10*qi^2 - q^10 + q^8*qi^8 - 2*q^8*qi^6 - q^8*qi^4 - 2*q^8*qi^2 - 2*q^8 + q^6*qi^6 - 2*q^6*qi^4 - q^6*qi^2 - 2*q^6 + q^4*qi^4 - 2*q^4*qi^2 - q^4 + q^2*qi^2 - 2*q^2 + 1)) * hqi
  · ring

/-- **All-`q` cross-nucleon pair identity `α₆(q) + β₆(q) = 1`:** for a unit `q` with `D(q)` a unit,
`α₆(q) + α₆(q⁻¹) = 1`. -/
theorem alphaSix_add_betaSix (q : F) (hq : IsUnit q) (hden : IsUnit (alphaSixDen q)) :
    alphaSix q + betaSix q = 1 := by
  have hqi := Ring.mul_inverse_cancel q hq
  have hd := Ring.mul_inverse_cancel _ hden
  have hpal := (alphaSixDen_palindromic_and_factored q hq).1
  have hinv : Ring.inverse (alphaSixDen (Ring.inverse q)) =
      q ^ 14 * Ring.inverse (alphaSixDen q) := by
    apply ringInverse_eq_of_mul_eq_one
    linear_combination Ring.inverse (alphaSixDen q) * hpal + hd
  have hsum : alphaSixNum q + q ^ 14 * alphaSixNum (Ring.inverse q) = alphaSixDen q := by
    unfold alphaSixNum alphaSixDen
    set qi := Ring.inverse q
    linear_combination ((q*qi + 1)*(q^12*qi^12 - 3*q^12*qi^10 + q^12*qi^8 - 5*q^12*qi^6 + 3*q^12*qi^4 - 2*q^12*qi^2 + q^12 + q^10*qi^10 - 3*q^10*qi^8 + q^10*qi^6 - 5*q^10*qi^4 + 3*q^10*qi^2 - 2*q^10 + q^8*qi^8 - 3*q^8*qi^6 + q^8*qi^4 - 5*q^8*qi^2 + 3*q^8 + q^6*qi^6 - 3*q^6*qi^4 + q^6*qi^2 - 5*q^6 + q^4*qi^4 - 3*q^4*qi^2 + q^4 + q^2*qi^2 - 3*q^2 + 1)) * hqi
  unfold betaSix alphaSix
  rw [hinv]
  linear_combination Ring.inverse (alphaSixDen q) * hsum + hd

/-- At `q = 1`, `α₆(1) = 2⁻¹` (for `2` a unit). -/
theorem alphaSix_at_one (h2 : IsUnit (2 : F)) : alphaSix (1 : F) = Ring.inverse 2 := by
  have hi := Ring.mul_inverse_cancel _ h2
  have hden : alphaSixDen (1 : F) = -8 := by unfold alphaSixDen; norm_num
  have hnum : alphaSixNum (1 : F) = -4 := by unfold alphaSixNum; norm_num
  have hinv8 : Ring.inverse (-8 : F) = -(Ring.inverse 2) ^ 3 := by
    apply ringInverse_eq_of_mul_eq_one
    linear_combination (2 * Ring.inverse (2 : F) + 1 + 0) * (2 * Ring.inverse (2 : F)) * hi
      + hi - (0 : F) * hi
  unfold alphaSix
  rw [hden, hnum, hinv8]
  linear_combination (Ring.inverse (2 : F) * (2 * Ring.inverse (2 : F) + 1)) * hi

/-- **Cross-cluster skein dressing isovector split and zero Coulomb curvature (`qou-vudb`):**
for two Borromean nucleon cores joined across a spectator factor `μ_spec` by `pp` (`σ ↦ z_D`),
`nn` (`σ⁻¹ ↦ z̄_D`) and symmetric `pn` (`(σ + σ⁻¹)/2`), the `pp - nn` split is
`(q - q⁻¹) μ_spec t_Bor²` and the Coulomb curvature `T_pp - 2 T_pn + T_nn` is zero. -/
theorem crossCluster_skein_isovector_and_zero_coulomb (q μSpec tBor : F) (hq : IsUnit q)
    (hq21 : IsUnit (q ^ 2 + 1)) (h2 : IsUnit (2 : F)) :
    let Tpp := zD q * μSpec * tBor ^ 2
    let Tnn := zDBar q * μSpec * tBor ^ 2
    let Tpn := ((zD q + zDBar q) * Ring.inverse 2) * μSpec * tBor ^ 2
    Tpp - Tnn = (q - Ring.inverse q) * μSpec * tBor ^ 2 ∧
    Tpp - 2 * Tpn + Tnn = 0 := by
  dsimp only
  have hdiff := (zD_bar_and_skein_diff q hq hq21).2
  have hi := Ring.mul_inverse_cancel _ h2
  refine ⟨?_, ?_⟩
  · linear_combination (μSpec * tBor ^ 2) * hdiff
  · linear_combination (-((zD q + zDBar q) * μSpec * tBor ^ 2)) * hi

/-- **All-`q` Exclusion of Pure Coulomb on `H₇(q)` and `H₈(q)` (`L7e, L7s, L8e, L8s`):**
In any bar-closed reachable pair-shift span (`σ : F ≃+* F` involutive) whose `Q_B`-centre `α` is
pinned to `α₆(q)`, no pure Coulomb pair term `c + κ Q_A Q_B` (`α = 0`, `κ ≠ 0`) is reachable. -/
theorem h7_h8_pinned_alphaSix_not_coulomb [IsDomain F] (Reach : Set (F → F → F)) (σ : F ≃+* F)
    (hσ : ∀ x, σ (σ x) = x)
    (hbar : ∀ f ∈ Reach, (fun x y => σ (f (1 - σ x) (1 - σ y))) ∈ Reach) (q : F)
    (hpin : ∀ c κ α β, κ ≠ 0 → pairTerm c κ α β ∈ Reach → α = alphaSix q)
    (c κ β : F) (hκ : κ ≠ 0) :
    pairTerm c κ 0 β ∉ Reach :=
  not_coulomb_of_pinned_alpha Reach σ hσ hbar (alphaSix q) hpin c κ β hκ

end WeightedTraceExtension

/-! ## Section 3: Coideal / Split-Bundle `F = V₂ ⊕ W₃*` Killing-Norm Hypercharge Slope `1/2` -/

section SplitBundleHyperchargeSlope

/-! ### Split-bundle hypercharge in integer units (no fractions)

Owner ruling 2026-12-07 (`docs/coordination/owner-rulings.md`): no fractions in a Core
restatement. The generators are written in integer units: weak isospin in half-units
`t = 2T₃ = diag(1, −1, 0, 0, 0)` and hypercharge in third-units `y = 3Y`, so the standard
doublet unit `Y = −1, 2/3` is `y = (−3, −3, 2, 2, 2)`. The charge in sixth-units is
`6Q = 3t + a·y` with `a = 2α_Y`, so the slope `α_Y = 1/2` is `a = 1`. The field statements
`Tr_F(T₃²) = 1/2`, `Tr_F((Y/2)²) = 5/6` and `sin²θ_W⁰ = 3/8` read here as `Σ t² = 2`,
`Σ y² = 30` and `8·(9 Σ t²) = 3·(9 Σ t² + Σ y²)`. -/

variable {K : Type*} [CommRing K]

/-- Weak isospin in half-units, `2T₃ = diag(1, −1, 0, 0, 0)` on the 5-dimensional split bundle
`F = V₂ ⊕ W₃*`. -/
def splitT3 : Fin 5 → K := ![1, -1, 0, 0, 0]

/-- `SU(2) × SU(3)`-centralizer hypercharge generator `diag(y₂, y₂, y₃, y₃, y₃)` on
`F = V₂ ⊕ W₃*`. -/
def splitY (y2 y3 : K) : Fin 5 → K := ![y2, y2, y3, y3, y3]

/-- Candidate electric charge in sixth-units, `6Q = 3·(2T₃) + a·(3Y)` with `a = 2α_Y`. -/
def splitQ (a y2 y3 : K) (i : Fin 5) : K := 3 * splitT3 i + a * splitY y2 y3 i

/-- **Weak-isospin traces on `F = V₂ ⊕ W₃*`:** `Tr_F(2T₃) = 0` and `Tr_F((2T₃)²) = 2`
(that is, `Tr_F(T₃²) = 1/2`). -/
theorem splitT3_traces :
    (∑ i : Fin 5, splitT3 (K := K) i = 0) ∧ (∑ i : Fin 5, (splitT3 (K := K) i) ^ 2 = 2) := by
  refine ⟨?_, ?_⟩ <;> (simp [Fin.sum_univ_five, splitT3]; try ring)

/-- **Killing orthogonality `Tr_F(T₃ Y) = 0`.** -/
theorem splitT3_orthogonal_splitY (y2 y3 : K) :
    ∑ i : Fin 5, splitT3 i * splitY y2 y3 i = 0 := by
  simp [Fin.sum_univ_five, splitT3, splitY]

/-- **Traceless hypercharge:** `Tr_F(Y) = 0 ↔ 2y₂ + 3y₃ = 0`. -/
theorem traceless_splitY_iff (y2 y3 : K) :
    (∑ i : Fin 5, splitY y2 y3 i = 0) ↔ 2 * y2 + 3 * y3 = 0 := by
  have hsum_eq : (∑ i : Fin 5, splitY y2 y3 i) = 2 * y2 + 3 * y3 := by
    simp [Fin.sum_univ_five, splitY]
    ring
  rw [hsum_eq]

/-- **Hypercharge Killing norm:** at the doublet unit `3Y = (−3, −3, 2, 2, 2)`,
`Σ (3Y)² = 30` (that is, `Tr_F((Y/2)²) = 5/6` and `Tr_F(Y²) = 10/3`). -/
theorem splitY_half_sq_trace : ∑ i : Fin 5, (splitY (-3 : K) 2 i) ^ 2 = 30 := by
  simp [Fin.sum_univ_five, splitY]
  ring

/-- **One chiral generation (`5̄ ⊕ 10`, 15 Weyl states) and `sin²θ_W⁰ = 3/8` (`qou-fbrp`),
without fractions.** In units of `36`: on `F`, `36 Tr(T₃²) = 9·Σ(2T₃)² = 18` and
`36 Tr((Y/2)²) = Σ(3Y)² = 30`; on the generation `G` (`6 Q_L`, `3 u_R^c`, `3 d_R^c`, `2 L_L`,
`1 e_R^c`, with `2T₃ = ±1` on the doublets and `3Y = 1, −4, 2, −3, 6`),
`36 Tr_G(T₃²) = 72` and `36 Tr_G((Y/2)²) = 120 = 4·30`. The mixing ratio `3/8` is the
cross-multiplied identity `8·T = 3·(T + H)` on both. -/
theorem weinberg_trace_ratio_three_eighths :
    let trF_T3Sq : K := 9 * ∑ i : Fin 5, (splitT3 (K := K) i) ^ 2
    let trF_HalfYSq : K := ∑ i : Fin 5, (splitY (-3 : K) 2 i) ^ 2
    let trG_T3Sq : K := 9 * (6 * 1 ^ 2 + 2 * 1 ^ 2)
    let trG_HalfYSq : K :=
      6 * (1 : K) ^ 2 + 3 * (-4 : K) ^ 2 + 3 * (2 : K) ^ 2 + 2 * (-3 : K) ^ 2 + 1 * (6 : K) ^ 2
    trG_T3Sq = 72 ∧
    trG_HalfYSq = 120 ∧
    trG_HalfYSq = 4 * trF_HalfYSq ∧
    8 * trF_T3Sq = 3 * (trF_T3Sq + trF_HalfYSq) ∧
    8 * trG_T3Sq = 3 * (trG_T3Sq + trG_HalfYSq) := by
  dsimp only
  rw [splitT3_traces.2, splitY_half_sq_trace]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> ring

/-- **Chiral anomaly cancellation in third-units (`3Y`):** with `y₂ = −3`, `y₃ = 2`, the
left-handed quark doublet has `3Y(Q_L) = −y₂ − y₃ = 1`; at slope `a = 2α_Y = 1` the offset is
`6c = a·3Y(Q_L) = 1`, so the quark charges in sixth-units are `6q_u = 3 + 6c = 4` and
`6q_d = −3 + 6c = −2` (`q_u = 2/3`, `q_d = −1/3`), the nucleon charges are
`6Q_p = 2·6q_u + 6q_d = 6` and `6Q_n = 6q_u + 2·6q_d = 0`, and the gravitational, mixed
`SU(2)² U(1)_Y` and cubic anomalies of one generation cancel. -/
theorem chiral_generation_anomaly_cancellation :
    let y2 : K := -3
    let y3 : K := 2
    let a : K := 1
    let yQL : K := (-y2) + (-y3)
    let c6 : K := a * yQL
    yQL = 1 ∧
    c6 = 1 ∧
    3 + c6 = 4 ∧
    -3 + c6 = -2 ∧
    2 * (3 + c6) + (-3 + c6) = 6 ∧
    (3 + c6) + 2 * (-3 + c6) = 0 ∧
    (6 * yQL + 3 * (-2 * y3) + 3 * y3 + 2 * y2 + 1 * (-2 * y2) = 0) ∧
    (3 * yQL + 1 * y2 = 0) ∧
    (6 * yQL ^ 3 + 3 * (-2 * y3) ^ 3 + 3 * y3 ^ 3 + 2 * y2 ^ 3 + 1 * (-2 * y2) ^ 3 = 0) := by
  dsimp only
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> ring

section Domain

variable [IsDomain K] [CharZero K]

/-- **GMN slope `α_Y = 1/2` from coideal highest-weight neutrality (`qou-20sx`):** with
`3y₂ = −3`, tracelessness and neutrality of the upper weak-doublet ray
`6Q(ν_L) = 3 − a·3 = 0` hold **iff** `a = 2α_Y = 1` and `3y₃ = 2`. -/
theorem gmn_slope_half_iff (a y3 : K) :
    (∑ i : Fin 5, splitY (-3 : K) y3 i = 0) ∧ splitQ a (-3) y3 0 = 0 ↔ a = 1 ∧ y3 = 2 := by
  rw [traceless_splitY_iff (-3) y3]
  unfold splitQ splitT3 splitY
  simp only [Matrix.cons_val_zero]
  have h3 : (3 : K) ≠ 0 := by exact_mod_cast (by norm_num : (3 : ℕ) ≠ 0)
  constructor
  · rintro ⟨hy3, hQ⟩
    refine ⟨?_, ?_⟩
    · have : (3 : K) * (a - 1) = 0 := by linear_combination -hQ
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h3)
    · have : (3 : K) * (y3 - 2) = 0 := by linear_combination hy3
      exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h3)
  · rintro ⟨rfl, rfl⟩
    constructor <;> ring

/-- **GMN slope `α_Y = ±1/2` from Killing-norm closure:** by Killing orthogonality,
`Σ (6Q)² = 18 + 30a²`, so `Σ (6Q)² = 48` (that is, `Tr_F(Q²) = 4/3`) forces `a² = 1`
(`α_Y = ±1/2`), and `Q(ν_L) = 0` selects `a = 1`. -/
theorem gmn_slope_half_from_killing_norm (a : K) :
    (∑ i : Fin 5, (splitQ a (-3 : K) 2 i) ^ 2 = 48 ↔ a = 1 ∨ a = -1) ∧
    ((∑ i : Fin 5, (splitQ a (-3 : K) 2 i) ^ 2 = 48 ∧ splitQ a (-3) 2 0 = 0) ↔ a = 1) := by
  have hquad : ∑ i : Fin 5, (splitQ a (-3 : K) 2 i) ^ 2 = 18 + 30 * a ^ 2 := by
    simp [Fin.sum_univ_five, splitQ, splitT3, splitY]
    ring
  rw [hquad]
  have h30 : (30 : K) ≠ 0 := by exact_mod_cast (by norm_num : (30 : ℕ) ≠ 0)
  have h3 : (3 : K) ≠ 0 := by exact_mod_cast (by norm_num : (3 : ℕ) ≠ 0)
  have hiff : (18 : K) + 30 * a ^ 2 = 48 ↔ a = 1 ∨ a = -1 := by
    constructor
    · intro h
      have hfac : (30 : K) * ((a - 1) * (a + 1)) = 0 := by linear_combination h
      rcases mul_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_left h30) with hm | hp
      · left; exact sub_eq_zero.mp hm
      · right; linear_combination hp
    · rintro (rfl | rfl) <;> ring
  refine ⟨hiff, ?_⟩
  rw [hiff]
  unfold splitQ splitT3 splitY
  simp only [Matrix.cons_val_zero]
  constructor
  · rintro ⟨_, h0⟩
    have : (3 : K) * (a - 1) = 0 := by linear_combination -h0
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h3)
  · rintro rfl
    exact ⟨Or.inl rfl, by ring⟩

end Domain

end SplitBundleHyperchargeSlope

/-! ## Section 4: Separated-Hadron `Z`-Channel Removal (`CoulombNeedsZRemoval` Bridge & `< 10⁻²⁸⁰` Yukawa Suppression) -/

section ZChannelRemovalAlgebraic

/-! ### `Z`-channel residuals without fractions

Owner ruling 2026-12-07: no fractions. With `S = g² + g'²`, weak isospin in half-units
`t = 2T = ±1` and charge `2q = t + 1`, the cleared exchange is `exchC = 4S·exch`
(`CoulombNeedsZRemoval.exch`, `e² = g²g'²/S`, `s² = g'²/S`):
`exchC g² g'² λ t t' = g²g'²(t + 1)(t' + 1) + λ(g²t − g'²)(g²t' − g'²)`,
since `2S(T − s²q) = St − g'²(t + 1) = g²t − g'²`. No division is left. -/

variable {K : Type*} [CommRing K]

/-- The neutral exchange cleared of denominators: `4(g² + g'²)` times
`CoulombNeedsZRemoval.exch`, in half-unit isospin `t = 2T`. -/
def exchC (g2 gp2 lam t t' : K) : K :=
  g2 * gp2 * (t + 1) * (t' + 1) + lam * (g2 * t - gp2) * (g2 * t' - gp2)

/-- In the unbroken `λ = 1` limit, `exchC = S·(g² t t' + g'²)` (that is,
`exch = g² T T' + g'²/4`), and `pp = nn = S²`: no Coulomb asymmetry between proton pairs and
neutron pairs. -/
theorem exch_at_one_pp_eq_nn (g2 gp2 t t' : K) :
    exchC g2 gp2 1 t t' = (g2 + gp2) * (g2 * t * t' + gp2) ∧
    exchC g2 gp2 1 1 1 = exchC g2 gp2 1 (-1) (-1) := by
  unfold exchC
  constructor <;> ring

/-- **Exact `Z`-contamination residuals on `(pp, pn, np, nn)`, cleared:** for any surviving
`Z`-fraction `λ`, the deviations of `exchC` from pure Coulomb `(4g²g'², 0, 0, 0)` are
`λ(g² − g'²)²`, `−λS(g² − g'²)` twice, and `λS²` (that is, `exch` deviates by
`λ(g² − g'²)²/(4S)`, `−λ(g² − g'²)/4` and `λS/4`). -/
theorem exch_residuals_exact (g2 gp2 lam : K) :
    exchC g2 gp2 lam (-1) (-1) = lam * (g2 + gp2) ^ 2 ∧
    exchC g2 gp2 lam 1 (-1) = -(lam * (g2 + gp2) * (g2 - gp2)) ∧
    exchC g2 gp2 lam (-1) 1 = -(lam * (g2 + gp2) * (g2 - gp2)) ∧
    exchC g2 gp2 lam 1 1 - 4 * (g2 * gp2) = lam * (g2 - gp2) ^ 2 := by
  unfold exchC
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- **Neutral exchange at unrenormalized `SU(5)` mixing (`sin²θ_W⁰ = 3/8`), cleared:**
`5g'² = 3g²` is `g² = 5g`, `g'² = 3g` (`S = 8g`). Then `exchC(pp) = 4g²(15 + λ)`,
`exchC(pn) = −16λg²`, `exchC(nn) = 64λg²`, and at `λ = 0` the exchange is pure Coulomb
`15g²(t + 1)(t' + 1)` (that is, `e² = (3/8)g²` on the proton pair). -/
theorem exch_at_weinberg_three_eighths (g lam t t' : K) :
    exchC (5 * g) (3 * g) lam 1 1 = 4 * g ^ 2 * (15 + lam) ∧
    exchC (5 * g) (3 * g) lam 1 (-1) = -(16 * lam * g ^ 2) ∧
    exchC (5 * g) (3 * g) lam (-1) (-1) = 64 * lam * g ^ 2 ∧
    exchC (5 * g) (3 * g) 0 t t' = 15 * g ^ 2 * (t + 1) * (t' + 1) := by
  unfold exchC
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

end ZChannelRemovalAlgebraic

section YukawaZDecouplingArchimedean

end YukawaZDecouplingArchimedean

end QOU.QBeta.CrossNucleonPairWedderburnZRemoval
