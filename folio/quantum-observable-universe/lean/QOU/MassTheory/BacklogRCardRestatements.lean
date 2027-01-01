import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-!
# Strongest true restatements for five backlog conjectures

Companion to `docs/audits/2027-01-01-backlog-r-card-restatements.md`. Each section proves the
restatement proposed for one content block. No content block imports this file, and no content
block is changed by it. Mathlib only. No `sorry`, no `axiom`, no class carrying a conclusion.

1. `conj:per-braid-mass-tower`. The producer of the per-braid witness
   (`docs/audits/scripts/audit_2026_05_01_per_braid_tower.py`, via
   `computations/schur_weyl_mpmath.py::markov_trace_mpmath`) takes the level-1 set of a nucleus
   to be its per-nucleon sub-braids. The proton sub-braid is `σ₁⁷σ₂⁴` on three strands; its
   permutation has cycle type `(2,1)`, so among the partitions of 3 with at most two rows only
   `(3)` contributes (`χ^(3) = 1`, `χ^(2,1) = 0`) and the value is the Schur–Weyl weight
   `w_(3) = s_(3)(q, q⁻¹) / ([1]_q [2]_q [3]_q) = [4]_q / ([2]_q [3]_q)`.
   `s3_eq_qint2_mul` and `level1_trace_mul` reduce it to `(q⁴ + 1)/(q⁴ + q² + 1)`, and
   `level1_trace_mem` shows it lies in `(0, 1)`, hence in `(0, max q q⁻¹)`, for every `q > 0`.
   That is the hypothesis `hpos` of `PerBraidMassTowerNotMass.not_mass_of_pos_entry` (PR #22390)
   once `−Li₂^q(−x) > 0` on that interval is supplied by `NegLi2qPositive.neg_Li2q_neg_pos`.
2. `conj:archimedean-remainder-exponential-decay`. `geometric_ceiling_eq_exp` and
   `exp_decay_of_geometric_ceiling`: a sequence under the geometric ceiling
   `ħ^{2(N+1)}/(1 − ħ²)`, `0 < ħ < 1`, is exponentially bounded with `c = −2 log ħ > 0` and
   `C = ħ²/(1 − ħ²) > 0`. The ring-first form is `geometric_ceiling_eq`.
3. `conj:borromean-bloch-group-element` (now `prop:`). With the Jones polynomial of the Borromean rings
   `V(t) = −t³ + 3t² − 2t + 4 − 2t⁻¹ + 3t⁻² − t⁻³` (so `V(1) = 4`), `t = q²` and
   `h = q − q⁻¹`: `V(q²) = 4 + h² − 3h⁴ − h⁶`. Proved in the block's own sibling Lean,
   `QOU.MassTheory.BorromeanJonesExpansion.borromean_jones_h_expansion`, not here.
4. `conj:bring-figure-eight-depth-2-witness`. Mathlib has no Clausen function. `clausen_pi_div_three`
   derives `3 Cl₂(2π/3) = 2 Cl₂(π/3)` and `6 Λ(π/3) = 2 Cl₂(π/3)`, with `Λ(θ) = Cl₂(2θ)/2`, from
   the duplication formula `Cl₂(2θ) = 2 Cl₂(θ) − 2 Cl₂(π − θ)` at `θ = π/3` (Lewin 1981, (4.15)),
   taken as a hypothesis on an arbitrary function. The duplication formula itself is cited.
5. `conj:bring-trilog-depth-3-witness`. For `0 ≤ θ ≤ 2π`,
   `Im Li₃(e^{iθ}) = Σ sin(kθ)/k³ = π²θ/6 − πθ²/4 + θ³/12` (Lewin 1981, (6.12)).
   `trilog_imag_part_at_two_pi_fifths` evaluates this polynomial at `θ = 2π/5`:
   it is `4π³/125`, a rational multiple of `π³`.
-/

namespace QOU.MassTheory.BacklogRCardRestatements

/-! ## 1. The level-1 entry of the per-braid tower -/

section PerBraid

/-- `s_(3)(q, q⁻¹) = [4]_q = [2]_q (q² + q⁻²)`, ring-first (`q * qi = 1`). -/
theorem s3_eq_qint2_mul {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) :
    q ^ 3 + q + qi + qi ^ 3 = (q + qi) * (q ^ 2 + qi ^ 2) := by
  linear_combination (-q - qi) * hqi

/-- Clearing `q²`: `(q² + q⁻²) q² = q⁴ + 1` and `[3]_q q² = q⁴ + q² + 1`. -/
theorem level1_trace_mul {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1) :
    (q ^ 2 + qi ^ 2) * q ^ 2 = q ^ 4 + 1 ∧
      (q ^ 2 + 1 + qi ^ 2) * q ^ 2 = q ^ 4 + q ^ 2 + 1 := by
  constructor
  · linear_combination (q * qi + 1) * hqi
  · linear_combination (q * qi + 1) * hqi

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The proton level-1 value `(q⁴ + 1)/(q⁴ + q² + 1)` lies in `(0, 1)` for every `q > 0`. -/
theorem level1_trace_mem (q : K) (hq : 0 < q) :
    0 < (q ^ 4 + 1) / (q ^ 4 + q ^ 2 + 1) ∧ (q ^ 4 + 1) / (q ^ 4 + q ^ 2 + 1) < 1 := by
  have hden : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  refine ⟨by positivity, ?_⟩
  rw [div_lt_one hden]
  have : 0 < q ^ 2 := by positivity
  linarith

/-- `1 ≤ max q q⁻¹` for `q > 0`. -/
theorem one_le_max_inv (q : K) (hq : 0 < q) : 1 ≤ max q q⁻¹ := by
  rcases le_total 1 q with h | h
  · exact le_trans h (le_max_left _ _)
  · have : 1 ≤ q⁻¹ := by rw [le_inv_comm₀ one_pos hq, inv_one]; exact h
    exact le_trans this (le_max_right _ _)

/-- The level-1 entry lies in the open interval `(0, max q q⁻¹)` on which
`x ↦ −Li₂^q(−x)` is positive. -/
theorem level1_trace_in_positivity_window (q : K) (hq : 0 < q) :
    0 < (q ^ 4 + 1) / (q ^ 4 + q ^ 2 + 1) ∧
      (q ^ 4 + 1) / (q ^ 4 + q ^ 2 + 1) < max q q⁻¹ := by
  obtain ⟨h0, h1⟩ := level1_trace_mem q hq
  exact ⟨h0, lt_of_lt_of_le h1 (one_le_max_inv q hq)⟩

end PerBraid

/-! ## 2. Geometric ceiling gives exponential decay -/

section Remainder

/-- Ring-first form: `ħ^{2(N+1)}/(1 − ħ²) = (ħ²/(1 − ħ²)) (ħ²)^N`. -/
theorem geometric_ceiling_eq {K : Type*} [Field K] (ħ : K) (N : ℕ) :
    ħ ^ (2 * (N + 1)) / (1 - ħ ^ 2) = ħ ^ 2 / (1 - ħ ^ 2) * (ħ ^ 2) ^ N := by
  rw [← pow_mul, show 2 * (N + 1) = 2 + 2 * N by ring, pow_add, mul_div_right_comm]

/-- `ħ^{2(N+1)}/(1 − ħ²) = C e^{−cN}` with `C = ħ²/(1 − ħ²)` and `c = −2 log ħ`. -/
theorem geometric_ceiling_eq_exp (ħ : ℝ) (h0 : 0 < ħ) (N : ℕ) :
    ħ ^ (2 * (N + 1)) / (1 - ħ ^ 2) =
      ħ ^ 2 / (1 - ħ ^ 2) * Real.exp (-(-2 * Real.log ħ) * N) := by
  rw [geometric_ceiling_eq]
  congr 1
  have : -(-2 * Real.log ħ) * (N : ℝ) = (N : ℝ) * (2 * Real.log ħ) := by ring
  rw [this, Real.exp_nat_mul, show (2 : ℝ) * Real.log ħ = (2 : ℕ) * Real.log ħ by norm_num,
    Real.exp_nat_mul, Real.exp_log h0]

/-- A sequence under the geometric ceiling is exponentially bounded, with explicit positive
constants. The sequence `R` is arbitrary; the content is in the hypothesis `hR`. -/
theorem exp_decay_of_geometric_ceiling (ħ : ℝ) (h0 : 0 < ħ) (h1 : ħ < 1) (R : ℕ → ℝ)
    (hR : ∀ N, |R N| ≤ ħ ^ (2 * (N + 1)) / (1 - ħ ^ 2)) :
    0 < ħ ^ 2 / (1 - ħ ^ 2) ∧ 0 < -2 * Real.log ħ ∧
      ∀ N : ℕ, |R N| ≤ ħ ^ 2 / (1 - ħ ^ 2) * Real.exp (-(-2 * Real.log ħ) * N) := by
  have hsq : ħ ^ 2 < 1 := by nlinarith
  refine ⟨div_pos (by positivity) (by linarith), ?_, fun N => ?_⟩
  · have := Real.log_neg h0 h1; linarith
  · rw [← geometric_ceiling_eq_exp ħ h0 N]; exact hR N

end Remainder

/-! ## 3. The Borromean Jones polynomial: see the block's sibling
`folio/meqou-standard-model/mass-archimedean-realisation/borromean-bloch-group-element.lean`
(`QOU.MassTheory.BorromeanJonesExpansion`). -/

/-! ## 4. Clausen values at `π/3` and `2π/3` from the duplication formula -/

section Clausen

/-- From `Cl(2θ) = 2 Cl(θ) − 2 Cl(π − θ)` at `θ = π/3`:
`3 Cl(2π/3) = 2 Cl(π/3)` and, with `Λ(θ) = Cl(2θ)/2`, `6 Λ(π/3) = 3 Cl(2π/3)`.
Stated over any field of characteristic `0` with `π` a variable `p`, since only the linear
relation between the three values is used. -/
theorem clausen_pi_div_three {K : Type*} [Field K] [CharZero K] (p : K) (Cl : K → K)
    (hdup : Cl (2 * (p / 3)) = 2 * Cl (p / 3) - 2 * Cl (p - p / 3)) :
    3 * Cl (2 * p / 3) = 2 * Cl (p / 3) ∧
      6 * (Cl (2 * (p / 3)) / 2) = 3 * Cl (2 * p / 3) := by
  have e1 : 2 * (p / 3) = 2 * p / 3 := by ring
  have e2 : p - p / 3 = 2 * p / 3 := by ring
  rw [e1, e2] at hdup
  rw [e1]
  constructor
  · linear_combination hdup
  · ring

end Clausen

/-! ## 5. The imaginary part of `Li₃(ζ₅)` is a rational multiple of `π³` -/

section Trilog

/-- `π²θ/6 − πθ²/4 + θ³/12` at `θ = 2π/5` is `4π³/125` (with `π` a variable). -/
theorem trilog_imag_part_at_two_pi_fifths {K : Type*} [Field K] [CharZero K] (p : K) :
    p ^ 2 * (2 * p / 5) / 6 - p * (2 * p / 5) ^ 2 / 4 + (2 * p / 5) ^ 3 / 12 =
      4 * p ^ 3 / 125 := by
  ring

end Trilog

end QOU.MassTheory.BacklogRCardRestatements

#print axioms QOU.MassTheory.BacklogRCardRestatements.level1_trace_in_positivity_window
#print axioms QOU.MassTheory.BacklogRCardRestatements.s3_eq_qint2_mul
#print axioms QOU.MassTheory.BacklogRCardRestatements.level1_trace_mul
#print axioms QOU.MassTheory.BacklogRCardRestatements.geometric_ceiling_eq
#print axioms QOU.MassTheory.BacklogRCardRestatements.exp_decay_of_geometric_ceiling
#print axioms QOU.MassTheory.BacklogRCardRestatements.clausen_pi_div_three
#print axioms QOU.MassTheory.BacklogRCardRestatements.trilog_imag_part_at_two_pi_fifths
