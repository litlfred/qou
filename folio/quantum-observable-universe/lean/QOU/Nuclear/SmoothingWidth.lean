import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Polynomial.HasseDeriv
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# What the smoothing in the shell term leaves undetermined

A Strutinsky average replaces a level density `p` by its convolution with a fixed weight of
width `w`. On polynomials it is the finite sum `∑ M k * w ^ k * (k-th divided derivative of p)`,
where `M k` are the moments of the weight.

* `smooth_of_natDegree_lt`: if the moments `1, ..., d - 1` vanish and `M 0 = 1`, every width
  returns a polynomial of degree below `d` unchanged, so such a density cannot select a width.
* `smooth_X_pow`: on `X ^ d` the average adds the constant `M d * w ^ d`.
* `width_eq_of_smooth_X_pow_eq`: so on `X ^ d` two widths agree only if they are equal.

The last section is about the spin-orbit term with a coupling that does not fall off outside the
well. A channel of orbital number `l` holds `2l + 2` states shifted by `l / 2` and `2l` states
shifted by `-(l + 1) / 2`, in units of the coupling.

* `shift_sum_eq_zero`, `four_mul_shift_sq_sum`: the first moment of the shifts is zero and the
  second is `l (l + 1) (2l + 1) / 2`. A free spectrum without the shift therefore
  does not cancel the continuum of the well at second order.
* `exists_threshold_lt`: the lowest channel threshold has no lower bound, so the unbounded
  operator has no lowest level.
-/

namespace QOU.Nuclear.SmoothingWidth

open Polynomial Finset

section Width

variable {R : Type*} [CommRing R]

/-- The average of a polynomial density with moments `M` and width `w`. -/
noncomputable def smooth (M : ℕ → R) (w : R) (p : R[X]) : R[X] :=
  ∑ k ∈ range (p.natDegree + 1), C (M k * w ^ k) * hasseDeriv k p

/-- Every width leaves a polynomial of degree below `d` unchanged. -/
theorem smooth_of_natDegree_lt {M : ℕ → R} {d : ℕ} (h0 : M 0 = 1)
    (hM : ∀ k, 0 < k → k < d → M k = 0) (w : R) {p : R[X]} (hp : p.natDegree < d) :
    smooth M w p = p := by
  unfold smooth
  rw [sum_eq_single 0]
  · simp [h0]
  · intro k hk hk0
    rw [hM k (Nat.pos_of_ne_zero hk0) (by have := mem_range.1 hk; omega)]
    simp
  · simp

/-- On `X ^ d` the average adds the constant `M d * w ^ d`. -/
theorem smooth_X_pow [Nontrivial R] {M : ℕ → R} {d : ℕ} (hd : 0 < d) (h0 : M 0 = 1)
    (hM : ∀ k, 0 < k → k < d → M k = 0) (w : R) :
    smooth M w (X ^ d) = X ^ d + C (M d * w ^ d) := by
  unfold smooth
  rw [natDegree_X_pow, sum_range_succ, sum_eq_single 0]
  · have h : hasseDeriv d (X ^ d : R[X]) = 1 := by
      rw [← monomial_one_right_eq_X_pow, hasseDeriv_monomial]
      simp
    simp [h0, h]
  · intro k hk hk0
    rw [hM k (Nat.pos_of_ne_zero hk0) (mem_range.1 hk)]
    simp
  · intro h
    exact absurd (mem_range.2 hd) h

/-- On `X ^ d` two nonnegative widths give the same average only if they are equal. -/
theorem width_eq_of_smooth_X_pow_eq [LinearOrder R] [IsStrictOrderedRing R] {M : ℕ → R} {d : ℕ}
    (hd : 0 < d) (h0 : M 0 = 1) (hM : ∀ k, 0 < k → k < d → M k = 0) (hMd : M d ≠ 0)
    {w₁ w₂ : R} (h₁ : 0 ≤ w₁) (h₂ : 0 ≤ w₂)
    (h : smooth M w₁ (X ^ d) = smooth M w₂ (X ^ d)) : w₁ = w₂ := by
  rw [smooth_X_pow hd h0 hM, smooth_X_pow hd h0 hM] at h
  have h' := mul_left_cancel₀ hMd (C_injective (add_left_cancel h))
  exact (pow_left_inj₀ h₁ h₂ hd.ne').1 h'

end Width

section SpinOrbit

/-- Twice the first moment of the spin-orbit shifts of a channel is zero. -/
theorem shift_sum_eq_zero {R : Type*} [CommRing R] (l : R) :
    (2 * l + 2) * l + 2 * l * (-(l + 1)) = 0 := by ring

/-- Four times the second moment of the shifts of a channel is `2 l (l + 1) (2 l + 1)`. -/
theorem four_mul_shift_sq_sum {R : Type*} [CommRing R] (l : R) :
    (2 * l + 2) * l ^ 2 + 2 * l * (-(l + 1)) ^ 2 = 2 * l * (l + 1) * (2 * l + 1) := by ring

/-- With coupling `-κ`, `κ > 0`, the thresholds `-κ l / 2` have no lower bound (cleared of `2`). -/
theorem exists_threshold_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Archimedean R] {κ : R} (hκ : 0 < κ) (E : R) : ∃ l : ℕ, -(κ * l) < 2 * E := by
  obtain ⟨n, hn⟩ := Archimedean.arch (-(2 * E) + 1) hκ
  refine ⟨n, ?_⟩
  rw [nsmul_eq_mul] at hn
  linarith [mul_comm κ (n : R)]

end SpinOrbit

end QOU.Nuclear.SmoothingWidth
