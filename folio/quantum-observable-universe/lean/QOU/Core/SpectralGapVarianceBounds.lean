import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# QOU.Core.SpectralGapVarianceBounds — Kato–Temple and Weinstein, division-free

The certified H₂⁺ level bounds (issue 14736, `computations/probes/h2plus/certify_c3_lower.py`)
rest on two inequalities about a trial vector of a self-adjoint operator. Written through the
spectral measure of the trial vector, they are statements about a finite family of weights
`w i ≥ 0` with `∑ w i = 1` placed at points `lam i` (the eigenvalues), over any ordered
commutative ring:

* `η = ∑ w i · lam i` (the Rayleigh quotient) and `q₂ = ∑ w i · lam i ^ 2` (the mean of `H²`),
  so the variance is `q₂ − η²`.

## Results (no axiom, no `sorry`)

* `variance_eq_sum_sq` — `q₂ − η² = ∑ w i (lam i − η)²`.
* `gap_product_le_variance` — **Kato–Temple.** If no point lies strictly between `l` and `β`
  (`l ≤ β`), then `(β − η)(η − l) ≤ q₂ − η²`. With `l = λ_k` and `β ≤ λ_{k+1}` this is
  Temple's lower bound `λ_k ≥ η − var/(β − η)`; with `l = α ≥ λ_{k-1}` and `β = λ_k` it is
  Kato's upper bound. Stated as a product, so no division and no fraction appears.
* `kato_temple_window` — the two combined, as the certificate uses them: a window
  `[η − t, η + t] ⊂ (α, β)` with `t² ≥` variance finds the one eigenvalue allowed there, and
  Temple bounds it from below.
* `weight_far_le_variance` — the weight at distance `≥ t` from `η` is at most `var/t²`
  (eigenvector closeness).
* `exists_point_sq_dist_le_variance` — **Weinstein.** Some point carrying positive weight
  lies within the standard deviation of `η`: `(lam i − η)² ≤ q₂ − η²`. This is what pins
  the eigenvalue in a Kato–Temple window down to the one wanted.

The passage from an operator to its spectral measure is the spectral theorem (finite
dimension: `Matrix.IsHermitian.spectral_theorem`); nothing here depends on it.
-/

namespace QOU.Core.SpectralGapVarianceBounds

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {ι : Type*} (s : Finset ι) (w lam : ι → R)

/-- Mean of the points under the weights (the Rayleigh quotient). -/
def mean : R := ∑ i ∈ s, w i * lam i

/-- Second moment of the points under the weights (the mean of `H²`). -/
def secondMoment : R := ∑ i ∈ s, w i * lam i ^ 2

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The variance is the weighted sum of squared distances from the mean (any commutative
ring). -/
theorem variance_eq_sum_sq (hsum : ∑ i ∈ s, w i = 1) :
    secondMoment s w lam - mean s w lam ^ 2 = ∑ i ∈ s, w i * (lam i - mean s w lam) ^ 2 := by
  set η := mean s w lam with hη
  have h : ∀ i ∈ s, w i * (lam i - η) ^ 2 = w i * lam i ^ 2 - 2 * η * (w i * lam i) + η ^ 2 * w i :=
    fun i _ => by ring
  rw [sum_congr rfl h, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, hsum]
  simp only [secondMoment, mean] at hη ⊢
  rw [← hη]
  ring

/-- **Kato–Temple, product form.** If no point lies strictly between `l` and `β`, then
`(β − η)(η − l) ≤ q₂ − η²`. -/
theorem gap_product_le_variance (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1)
    {l β : R} (hlβ : l ≤ β) (hgap : ∀ i ∈ s, lam i ≤ l ∨ β ≤ lam i) :
    (β - mean s w lam) * (mean s w lam - l) ≤ secondMoment s w lam - mean s w lam ^ 2 := by
  set η := mean s w lam with hη
  have hterm : ∀ i ∈ s, 0 ≤ w i * ((lam i - β) * (lam i - l)) := by
    intro i hi
    refine mul_nonneg (hw i hi) ?_
    rcases hgap i hi with h | h
    · exact mul_nonneg_of_nonpos_of_nonpos (by linarith) (by linarith)
    · exact mul_nonneg (by linarith) (by linarith)
  have hsumnn := sum_nonneg hterm
  have hexp : ∀ i ∈ s, w i * ((lam i - β) * (lam i - l)) =
      w i * lam i ^ 2 - (β + l) * (w i * lam i) + β * l * w i := fun i _ => by ring
  rw [sum_congr rfl hexp, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, hsum] at hsumnn
  have : secondMoment s w lam - (β + l) * η + β * l * 1 ≥ 0 := by
    simpa [secondMoment, mean, hη] using hsumnn
  nlinarith [this]

/-- **Weinstein.** Some point of positive weight is within the standard deviation of the mean. -/
theorem exists_point_sq_dist_le_variance (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1) :
    ∃ i ∈ s, 0 < w i ∧ (lam i - mean s w lam) ^ 2 ≤ secondMoment s w lam - mean s w lam ^ 2 := by
  set V := secondMoment s w lam - mean s w lam ^ 2 with hV
  by_contra hcon
  push_neg at hcon
  have hpos : ∃ i ∈ s, 0 < w i := by
    by_contra h
    push_neg at h
    have : ∑ i ∈ s, w i ≤ 0 := sum_nonpos h
    rw [hsum] at this
    exact absurd this (by norm_num)
  obtain ⟨j, hj, hwj⟩ := hpos
  have hterm : ∀ i ∈ s, 0 ≤ w i * ((lam i - mean s w lam) ^ 2 - V) := by
    intro i hi
    rcases (hw i hi).lt_or_eq with h | h
    · exact mul_nonneg h.le (by linarith [hcon i hi h])
    · rw [← h]; simp
  have hstrict : 0 < ∑ i ∈ s, w i * ((lam i - mean s w lam) ^ 2 - V) :=
    sum_pos' hterm ⟨j, hj, mul_pos hwj (by linarith [hcon j hj hwj])⟩
  have hzero : ∑ i ∈ s, w i * ((lam i - mean s w lam) ^ 2 - V) = 0 := by
    have h1 : ∀ i ∈ s, w i * ((lam i - mean s w lam) ^ 2 - V) =
        w i * (lam i - mean s w lam) ^ 2 - V * w i := fun i _ => by ring
    rw [sum_congr rfl h1, sum_sub_distrib, ← mul_sum, hsum, ← variance_eq_sum_sq s w lam hsum]
    ring
  linarith

/-- **The Kato–Temple certificate.** Suppose every point is `≤ α`, `≥ β`, or equal to `λ`
(for H₂⁺: `α ≥ λ_{k−1}` from a Ritz upper bound, `β ≤ λ_{k+1}` from the Morse comparison, and
`λ = λ_k`). If the variance is at most `t²` and the window `[η − t, η + t]` lies inside
`(α, β)`, then `λ` really is a point of positive weight (so the window has found it) and
`(β − η)(η − λ) ≤ q₂ − η²`, i.e. Temple's lower bound for `λ`. -/
theorem kato_temple_window (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1)
    {α β l t : R} (hpts : ∀ i ∈ s, lam i ≤ α ∨ β ≤ lam i ∨ lam i = l)
    (ht : 0 ≤ t) (hvar : secondMoment s w lam - mean s w lam ^ 2 ≤ t ^ 2)
    (hα : α < mean s w lam - t) (hβ : mean s w lam + t < β) :
    (∃ i ∈ s, 0 < w i ∧ lam i = l) ∧
      (β - mean s w lam) * (mean s w lam - l) ≤ secondMoment s w lam - mean s w lam ^ 2 := by
  obtain ⟨i, hi, hwi, hsq⟩ := exists_point_sq_dist_le_variance s w lam hw hsum
  have hlo : -t ≤ lam i - mean s w lam ∧ lam i - mean s w lam ≤ t :=
    abs_le_of_sq_le_sq' (hsq.trans hvar) ht
  have hil : lam i = l := by
    rcases hpts i hi with h | h | h
    · linarith [hlo.1]
    · linarith [hlo.2]
    · exact h
  refine ⟨⟨i, hi, hwi, hil⟩, gap_product_le_variance s w lam hw hsum ?_ ?_⟩
  · linarith [hlo.2]
  · intro j hj
    rcases hpts j hj with h | h | h
    · left; linarith [hlo.1]
    · right; exact h
    · left; exact h.le

/-- **Eigenvector closeness (the weight outside the window).** The total weight on points at
distance at least `t` from the mean is at most `var / t²`, in product form:
`t² · ∑_{|lam i − η| ≥ t} w i ≤ q₂ − η²`. With `t = β − η` this bounds how much of a Ritz
vector lies on the excited states, `‖ψ̃ − Pψ̃‖² ≤ var/(β − η)²`; it is the input for bounding
expectation values (adiabatic, relativistic) of the exact eigenfunction. -/
theorem weight_far_le_variance (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1) (t : R) :
    t ^ 2 * ∑ i ∈ s.filter (fun i => t ^ 2 ≤ (lam i - mean s w lam) ^ 2), w i ≤
      secondMoment s w lam - mean s w lam ^ 2 := by
  rw [variance_eq_sum_sq s w lam hsum, mul_sum]
  calc ∑ i ∈ s.filter (fun i => t ^ 2 ≤ (lam i - mean s w lam) ^ 2), t ^ 2 * w i
      ≤ ∑ i ∈ s.filter (fun i => t ^ 2 ≤ (lam i - mean s w lam) ^ 2),
          w i * (lam i - mean s w lam) ^ 2 := by
        refine sum_le_sum fun i hi => ?_
        rw [mem_filter] at hi
        nlinarith [hw i hi.1, hi.2]
    _ ≤ ∑ i ∈ s, w i * (lam i - mean s w lam) ^ 2 :=
        sum_le_sum_of_subset_of_nonneg (filter_subset _ _)
          fun i hi _ => mul_nonneg (hw i hi) (sq_nonneg _)

end QOU.Core.SpectralGapVarianceBounds
