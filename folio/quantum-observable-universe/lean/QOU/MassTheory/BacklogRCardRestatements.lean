import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.LinearCombination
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

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem ringInverse_pos_of_pos {a : K} (ha : 0 < a) (hu : IsUnit a) :
    0 < Ring.inverse a := by
  rcases lt_trichotomy (Ring.inverse a) 0 with h | h | h
  · exfalso
    have hmul : a * Ring.inverse a < 0 := mul_neg_of_pos_of_neg ha h
    rw [Ring.mul_inverse_cancel _ hu] at hmul
    exact not_lt.mpr zero_le_one hmul
  · exfalso
    have hmul : a * Ring.inverse a = 0 := by rw [h, mul_zero]
    rw [Ring.mul_inverse_cancel _ hu] at hmul
    exact one_ne_zero hmul
  · exact h

/-- The proton level-1 value `(q⁴ + 1) · (q⁴ + q² + 1)⁻¹` lies in `(0, 1)` for every `q > 0`
when `q⁴ + q² + 1` is a unit. -/
theorem level1_trace_mem (q : K) (hq : 0 < q) (hdenU : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    0 < (q ^ 4 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) ∧
      (q ^ 4 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) < 1 := by
  have hden : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  have hinv : 0 < Ring.inverse (q ^ 4 + q ^ 2 + 1) := ringInverse_pos_of_pos hden hdenU
  refine ⟨mul_pos (by positivity) hinv, ?_⟩
  have hlt : q ^ 4 + 1 < q ^ 4 + q ^ 2 + 1 := by
    have : 0 < q ^ 2 := by positivity
    linarith
  have hmul := mul_lt_mul_of_pos_right hlt hinv
  rwa [Ring.mul_inverse_cancel _ hdenU] at hmul

/-- `1 ≤ max q q⁻¹` for `q > 0` when `q` is a unit. -/
theorem one_le_max_inv (q : K) (hq : 0 < q) (hqU : IsUnit q) : 1 ≤ max q (Ring.inverse q) := by
  rcases le_total 1 q with h | h
  · exact le_trans h (le_max_left _ _)
  · have hinv : 0 < Ring.inverse q := ringInverse_pos_of_pos hq hqU
    have : 1 ≤ Ring.inverse q := by
      have hmul := mul_le_mul_of_nonneg_right h hinv.le
      rwa [Ring.mul_inverse_cancel _ hqU, one_mul] at hmul
    exact le_trans this (le_max_right _ _)

/-- The level-1 entry lies in the open interval `(0, max q q⁻¹)` on which
`x ↦ −Li₂^q(−x)` is positive. -/
theorem level1_trace_in_positivity_window (q : K) (hq : 0 < q) (hqU : IsUnit q)
    (hdenU : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    0 < (q ^ 4 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) ∧
      (q ^ 4 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) < max q (Ring.inverse q) := by
  obtain ⟨h0, h1⟩ := level1_trace_mem q hq hdenU
  exact ⟨h0, lt_of_lt_of_le h1 (one_le_max_inv q hq hqU)⟩

end PerBraid

/-! ## 2. Geometric ceiling gives exponential decay -/

section Remainder

/-- Ring-first form: `ħ^{2(N+1)} · (1 − ħ²)⁻¹ = (ħ² · (1 − ħ²)⁻¹) (ħ²)^N`. -/
theorem geometric_ceiling_eq {K : Type*} [CommRing K] (ħ : K) (N : ℕ) :
    ħ ^ (2 * (N + 1)) * Ring.inverse (1 - ħ ^ 2) =
      ħ ^ 2 * Ring.inverse (1 - ħ ^ 2) * (ħ ^ 2) ^ N := by
  rw [← pow_mul, show 2 * (N + 1) = 2 + 2 * N by ring, pow_add]
  ring

/-- `ħ^{2(N+1)}/(1 − ħ²) = C e^{−cN}` with `C = ħ²/(1 − ħ²)` and `c = −2 log ħ`. -/
theorem geometric_ceiling_eq_exp (ħ : ℝ) (h0 : 0 < ħ) (N : ℕ) :
    ħ ^ (2 * (N + 1)) / (1 - ħ ^ 2) =
      ħ ^ 2 / (1 - ħ ^ 2) * Real.exp (-(-2 * Real.log ħ) * N) := by
  have hring := geometric_ceiling_eq ħ N
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hring
  rw [hring]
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
Stated over any commutative ring with `2, 3` units and `π` a variable `p`, since only the linear
relation between the three values is used. -/
theorem clausen_pi_div_three {K : Type*} [CommRing K] (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K))
    (p : K) (Cl : K → K)
    (hdup : Cl (2 * (p * Ring.inverse 3)) =
      2 * Cl (p * Ring.inverse 3) - 2 * Cl (p - p * Ring.inverse 3)) :
    3 * Cl (2 * p * Ring.inverse 3) = 2 * Cl (p * Ring.inverse 3) ∧
      6 * (Cl (2 * (p * Ring.inverse 3)) * Ring.inverse 2) = 3 * Cl (2 * p * Ring.inverse 3) := by
  have e1 : 2 * (p * Ring.inverse 3) = 2 * p * Ring.inverse 3 := by ring
  have e2 : p - p * Ring.inverse 3 = 2 * p * Ring.inverse 3 := by
    linear_combination p * (Ring.mul_inverse_cancel (3 : K) h3).symm
  rw [e1, e2] at hdup
  rw [e1]
  constructor
  · linear_combination hdup
  · linear_combination 3 * Cl (2 * p * Ring.inverse 3) * Ring.mul_inverse_cancel (2 : K) h2

end Clausen

/-! ## 5. The imaginary part of `Li₃(ζ₅)` is a rational multiple of `π³` -/

section Trilog

/-- `π²θ/6 − πθ²/4 + θ³/12` at `θ = 2π/5` is `4π³/125` (over any commutative ring with
`2, 3, 5` units and `π` a variable). -/
theorem trilog_imag_part_at_two_pi_fifths {K : Type*} [CommRing K]
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (h5 : IsUnit (5 : K)) (p : K) :
    p ^ 2 * (2 * p * Ring.inverse 5) * Ring.inverse 6
      - p * (2 * p * Ring.inverse 5) ^ 2 * Ring.inverse 4
      + (2 * p * Ring.inverse 5) ^ 3 * Ring.inverse 12 =
      4 * p ^ 3 * Ring.inverse 125 := by
  have c2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  have c3 : (3 : K) * Ring.inverse 3 = 1 := Ring.mul_inverse_cancel _ h3
  have c5 : (5 : K) * Ring.inverse 5 = 1 := Ring.mul_inverse_cancel _ h5
  have h4 : Ring.inverse (4 : K) = Ring.inverse 2 ^ 2 := by
    have h4u : IsUnit (4 : K) := by rw [show (4 : K) = 2 ^ 2 by norm_num]; exact h2.pow 2
    have e4 := Ring.mul_inverse_cancel (4 : K) h4u
    linear_combination Ring.inverse (2 : K) ^ 2 * e4
      - (2 * Ring.inverse (2 : K) + 1) * Ring.inverse (4 : K) * c2
  have h6 : Ring.inverse (6 : K) = Ring.inverse 2 * Ring.inverse 3 := by
    have h6u : IsUnit (6 : K) := by rw [show (6 : K) = 2 * 3 by norm_num]; exact h2.mul h3
    have e6 := Ring.mul_inverse_cancel (6 : K) h6u
    linear_combination Ring.inverse (2 : K) * Ring.inverse (3 : K) * e6
      - 3 * Ring.inverse (3 : K) * Ring.inverse (6 : K) * c2
      - Ring.inverse (6 : K) * c3
  have h12 : Ring.inverse (12 : K) = Ring.inverse 2 ^ 2 * Ring.inverse 3 := by
    have h12u : IsUnit (12 : K) := by
      rw [show (12 : K) = 2 ^ 2 * 3 by norm_num]; exact (h2.pow 2).mul h3
    have e12 := Ring.mul_inverse_cancel (12 : K) h12u
    linear_combination Ring.inverse (2 : K) ^ 2 * Ring.inverse (3 : K) * e12
      - 3 * Ring.inverse (3 : K) * (2 * Ring.inverse (2 : K) + 1) * Ring.inverse (12 : K) * c2
      - Ring.inverse (12 : K) * c3
  have h125 : Ring.inverse (125 : K) = Ring.inverse 5 ^ 3 := by
    have h125u : IsUnit (125 : K) := by rw [show (125 : K) = 5 ^ 3 by norm_num]; exact h5.pow 3
    have e125 := Ring.mul_inverse_cancel (125 : K) h125u
    linear_combination Ring.inverse (5 : K) ^ 3 * e125
      - ((5 * Ring.inverse (5 : K)) ^ 2 + 5 * Ring.inverse (5 : K) + 1) * Ring.inverse (125 : K) * c5
  rw [h4, h6, h12, h125]
  have c22 : (2 : K) ^ 2 * Ring.inverse 2 ^ 2 = 1 := by rw [← mul_pow, c2, one_pow]
  have c52 : (5 : K) ^ 2 * Ring.inverse 5 ^ 2 = 1 := by rw [← mul_pow, c5, one_pow]
  have c53 : (5 : K) ^ 3 * Ring.inverse 5 ^ 3 = 1 := by rw [← mul_pow, c5, one_pow]
  have hclear : ((2 : K) ^ 2 * 3 * 5 ^ 3) * (p ^ 2 * (2 * p * Ring.inverse 5) * (Ring.inverse 2 * Ring.inverse 3)
      - p * (2 * p * Ring.inverse 5) ^ 2 * Ring.inverse 2 ^ 2
      + (2 * p * Ring.inverse 5) ^ 3 * (Ring.inverse 2 ^ 2 * Ring.inverse 3)) =
      ((2 : K) ^ 2 * 3 * 5 ^ 3) * (4 * p ^ 3 * Ring.inverse 5 ^ 3) := by
    have h1 : ((2 : K) ^ 2 * 3 * 5 ^ 3) * (p ^ 2 * (2 * p * Ring.inverse 5) * (Ring.inverse 2 * Ring.inverse 3)) =
        100 * p ^ 3 := by
      calc
        ((2 : K) ^ 2 * 3 * 5 ^ 3) * (p ^ 2 * (2 * p * Ring.inverse 5) * (Ring.inverse 2 * Ring.inverse 3))
            = 100 * p ^ 3 * ((2 * Ring.inverse 2) * (3 * Ring.inverse 3) * (5 * Ring.inverse 5)) := by ring
        _ = 100 * p ^ 3 := by rw [c2, c3, c5]; ring
    have h2' : ((2 : K) ^ 2 * 3 * 5 ^ 3) * (p * (2 * p * Ring.inverse 5) ^ 2 * Ring.inverse 2 ^ 2) =
        60 * p ^ 3 := by
      calc
        ((2 : K) ^ 2 * 3 * 5 ^ 3) * (p * (2 * p * Ring.inverse 5) ^ 2 * Ring.inverse 2 ^ 2)
            = 60 * p ^ 3 * (((2 : K) ^ 2 * Ring.inverse 2 ^ 2) * ((5 : K) ^ 2 * Ring.inverse 5 ^ 2)) := by ring
        _ = 60 * p ^ 3 := by rw [c22, c52]; ring
    have h3' : ((2 : K) ^ 2 * 3 * 5 ^ 3) * ((2 * p * Ring.inverse 5) ^ 3 * (Ring.inverse 2 ^ 2 * Ring.inverse 3)) =
        8 * p ^ 3 := by
      calc
        ((2 : K) ^ 2 * 3 * 5 ^ 3) * ((2 * p * Ring.inverse 5) ^ 3 * (Ring.inverse 2 ^ 2 * Ring.inverse 3))
            = 8 * p ^ 3 * (((2 : K) ^ 2 * Ring.inverse 2 ^ 2) * (3 * Ring.inverse 3) * ((5 : K) ^ 3 * Ring.inverse 5 ^ 3)) := by ring
        _ = 8 * p ^ 3 := by rw [c22, c3, c53]; ring
    have hr : ((2 : K) ^ 2 * 3 * 5 ^ 3) * (4 * p ^ 3 * Ring.inverse 5 ^ 3) = 48 * p ^ 3 := by
      calc
        ((2 : K) ^ 2 * 3 * 5 ^ 3) * (4 * p ^ 3 * Ring.inverse 5 ^ 3)
            = 48 * p ^ 3 * ((5 : K) ^ 3 * Ring.inverse 5 ^ 3) := by ring
        _ = 48 * p ^ 3 := by rw [c53]; ring
    rw [mul_add, mul_sub, h1, h2', h3', hr]
    ring
  have h1500u : IsUnit ((2 : K) ^ 2 * 3 * 5 ^ 3) := ((h2.pow 2).mul h3).mul (h5.pow 3)
  exact h1500u.mul_left_cancel hclear

end Trilog

end QOU.MassTheory.BacklogRCardRestatements

#print axioms QOU.MassTheory.BacklogRCardRestatements.level1_trace_in_positivity_window
#print axioms QOU.MassTheory.BacklogRCardRestatements.s3_eq_qint2_mul
#print axioms QOU.MassTheory.BacklogRCardRestatements.level1_trace_mul
#print axioms QOU.MassTheory.BacklogRCardRestatements.geometric_ceiling_eq
#print axioms QOU.MassTheory.BacklogRCardRestatements.exp_decay_of_geometric_ceiling
#print axioms QOU.MassTheory.BacklogRCardRestatements.clausen_pi_div_three
#print axioms QOU.MassTheory.BacklogRCardRestatements.trilog_imag_part_at_two_pi_fifths
