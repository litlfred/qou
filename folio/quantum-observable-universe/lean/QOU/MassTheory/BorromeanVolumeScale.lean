import QOU.MassTheory.PoincareCenteringOfQ3
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The Borromean trace is not the Borromean volume at any `q` near `1`

Bean `qou-asae`. The scale of `def:binding-scale-catalan` is `m_e · 8G`, with `8G` the hyperbolic volume of
the complement of the Borromean rings. It is not `m_e |Vol_q(B)|` for any `q` in `[1/2, 2]`. The definition
`def:algebraic-quantum-volume` makes `Vol_q(B)` the Markov trace `V` of `B = (σ₀σ₁⁻¹)³`. With `h = q - q⁻¹`,

  `V (h² + 4) = 4 + h² - 3 h⁴ - h⁶`     (`trMBorromeanR`).

* `one_sub`: `(1 - V)(h² + 4) = h⁴ (h² + 3)`. So `V ≤ 1` for every `q` (`trace_le_one`), and `V = 1` only
  when `h = 0` (`trace_eq_one_iff`).
* `abs_trace_le_four`: `|V| ≤ 4` for `1/2 ≤ q ≤ 2`.
* `scale_ne`: so `m |V| ≠ m v` for every `m ≠ 0` and every `v > 4`. The volume `8G` is such a `v`
  (`abs_Vol_Borromean_sub_lt`: it lies within `2/5` of `7.3277`).

No measured value enters. The range of `q` is an assumption of the statement.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BorromeanVolumeScale

open QOU.MassTheory.PoincareCentering

/-- The defining relation of the trace, when `h² + 4` is a unit. -/
theorem trace_rel {R : Type*} [CommRing R] {q : R} (hu : IsUnit ((q - Ring.inverse q) ^ 2 + 4)) :
    trMBorromeanR q * ((q - Ring.inverse q) ^ 2 + 4) =
      4 + (q - Ring.inverse q) ^ 2 - 3 * (q - Ring.inverse q) ^ 4 - (q - Ring.inverse q) ^ 6 := by
  have e := Ring.inverse_mul_cancel _ hu
  unfold trMBorromeanR
  dsimp only
  linear_combination (4 + (q - Ring.inverse q) ^ 2 - 3 * (q - Ring.inverse q) ^ 4
    - (q - Ring.inverse q) ^ 6) * e

theorem one_sub {R : Type*} [CommRing R] {h V : R}
    (hV : V * (h ^ 2 + 4) = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) :
    (1 - V) * (h ^ 2 + 4) = h ^ 4 * (h ^ 2 + 3) := by
  linear_combination -hV

section Order

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] {h V : K}

/-- **The trace never exceeds `1`.** -/
theorem trace_le_one (hV : V * (h ^ 2 + 4) = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) : V ≤ 1 := by
  have h1 := one_sub hV
  have h2 : 0 ≤ h ^ 4 * (h ^ 2 + 3) := by positivity
  by_contra hc
  have h3 : 0 < (V - 1) * (h ^ 2 + 4) := mul_pos (by linarith) (by positivity)
  linarith

theorem trace_eq_one_iff (hV : V * (h ^ 2 + 4) = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6) :
    V = 1 ↔ h = 0 := by
  have h1 := one_sub hV
  constructor
  · intro e
    rw [e, sub_self, zero_mul] at h1
    have h3 : h ^ 2 + 3 ≠ 0 := by positivity
    exact pow_eq_zero_iff (by norm_num) |>.mp ((mul_eq_zero.mp h1.symm).resolve_right h3)
  · intro e
    subst e
    linarith

/-- For `1/2 ≤ q ≤ 2` one has `4 h² ≤ 9`. -/
theorem sq_le {q r : K} (hqr : q * r = 1) (h1 : 1 ≤ 2 * q) (h2 : q ≤ 2) :
    4 * (q - r) ^ 2 ≤ 9 := by
  have hq : 0 < q := by linarith
  have hr : 0 < r := pos_of_mul_pos_right (by rw [hqr]; exact one_pos) hq.le
  have hr2 : r ≤ 2 := by nlinarith
  have hr1 : 1 ≤ 2 * r := by nlinarith
  have a : 2 * (q - r) ≤ 3 := by linarith
  have b : -3 ≤ 2 * (q - r) := by linarith
  nlinarith

/-- **For `4 h² ≤ 9` the trace has absolute value at most `4`.** -/
theorem abs_trace_le_four (hV : V * (h ^ 2 + 4) = 4 + h ^ 2 - 3 * h ^ 4 - h ^ 6)
    (hh : 4 * h ^ 2 ≤ 9) : |V| ≤ 4 := by
  rw [abs_le]
  refine ⟨?_, (trace_le_one hV).trans (by norm_num)⟩
  by_contra hc
  have hx : 0 ≤ h ^ 2 := sq_nonneg h
  have h3 : 0 < (-4 - V) * (h ^ 2 + 4) := mul_pos (by linarith) (by positivity)
  have h4 : 16 * h ^ 4 ≤ 36 * h ^ 2 := by nlinarith
  have h6 : 64 * h ^ 6 ≤ 324 * h ^ 2 := by nlinarith
  nlinarith

/-- **The algebraic volume does not give the scale.** -/
theorem scale_ne {q m v : K} (hq : IsUnit q) (hu : IsUnit ((q - Ring.inverse q) ^ 2 + 4))
    (h1 : 1 ≤ 2 * q) (h2 : q ≤ 2) (hm : m ≠ 0) (hv : 4 < v) :
    m * |trMBorromeanR q| ≠ m * v := by
  intro e
  have h := abs_trace_le_four (trace_rel hu) (sq_le (Ring.mul_inverse_cancel _ hq) h1 h2)
  rw [mul_left_cancel₀ hm e] at h
  linarith

end Order

#print axioms scale_ne
#print axioms trace_eq_one_iff
end QOU.MassTheory.BorromeanVolumeScale
