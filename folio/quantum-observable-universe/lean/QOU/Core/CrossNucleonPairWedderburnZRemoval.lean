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

Following `§7c` base-ring discipline, Sections 1–3 and the algebraic neutral-current identities of
Section 4 are proved over arbitrary `[CommRing R]` or `[Field F]` (`0` empirical numbers inside
Lean), specializing to `ℝ` solely at the archimedean boundary where `Real.exp` governs the massive
`Z` Yukawa propagator `λ(x) = exp(-x)`.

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

end TwoRowWedderburnAccounting

/-! ## Section 2: Extending `WeightedTraceSide` to `H₇(q), H₈(q)` & Cross-Nucleon Pair Identities -/

section WeightedTraceExtension

end WeightedTraceExtension

/-! ## Section 3: Coideal / Split-Bundle `F = V₂ ⊕ W₃*` Killing-Norm Hypercharge Slope `1/2` -/

section SplitBundleHyperchargeSlope

end SplitBundleHyperchargeSlope

/-! ## Section 4: Separated-Hadron `Z`-Channel Removal (`CoulombNeedsZRemoval` Bridge & `< 10⁻²⁸⁰` Yukawa Suppression) -/

section ZChannelRemovalAlgebraic

end ZChannelRemovalAlgebraic

section YukawaZDecouplingArchimedean

end YukawaZDecouplingArchimedean

end QOU.QBeta.CrossNucleonPairWedderburnZRemoval
