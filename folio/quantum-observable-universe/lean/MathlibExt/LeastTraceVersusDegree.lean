import MathlibExt.PositiveWordTraceDegree
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Least trace is not least degree, and the place `q⁴ + 1`

Companions of `PositiveWordTraceDegree`.

* `least_trace_ne_least_degree`: for real-type `q > 0` with `q³ < q² + 1`, the two-crossing word
  `σ₀ σ₁` has smaller trace than the one-crossing word `σ₀`, although its degree is larger. So
  selecting the word of least trace and selecting the word of least degree are different rules.
* `no_common_cone`: if `x = η y` with `η⁴ = -1`, no positive cone contains `x` and `y` up to a
  common regular factor.
* `phi8_cancelling`: at a root `q⁴ = -1` the initial coefficients of the traces of `σ` and `σ²`
  are in the ratio `q³`. So the place `q⁴ + 1` is cancelling on every set of words that contains
  both.
-/

set_option autoImplicit false

namespace PositiveWordTraceDegree

section Trace

variable {R H : Type*} [CommRing R] [Ring H] [Algebra R H] {T : ℕ → H} {h z : R}
  {τ : H →ₗ[R] R}

theorem trace_single (hT : HeckeMarkov T h z τ) : τ (ev T [0]) = z := by
  have := hT.markov 0 [] [] (by simp [Below]) (by simp [Below])
  simpa [hT.trace_one] using this

theorem trace_two (hT : HeckeMarkov T h z τ) : τ (ev T [0, 1]) = z * z := by
  have := hT.markov 1 [0] [] (by simp [Below]) (by simp [Below])
  have h0 := trace_single hT
  simp only [ev_cons, ev_nil, mul_one] at h0 this ⊢
  rw [this, h0]

theorem trace_square (hT : HeckeMarkov T h z τ) : τ (ev T [0, 0]) = h * z + 1 := by
  have h0 := trace_single hT
  simp only [ev_cons, ev_nil, mul_one] at h0 ⊢
  rw [hT.quad, map_add, map_smul, h0, hT.trace_one, smul_eq_mul]

/-- **Least trace and least degree select different words.** -/
theorem least_trace_ne_least_degree [LinearOrder R] [IsStrictOrderedRing R] {q : R}
    (hT : HeckeMarkov T h z τ) (hq : 0 < q) (hq' : q ^ 3 < q ^ 2 + 1)
    (hh : q * h = q ^ 2 - 1) (hz : (q ^ 2 + 1) * z = q ^ 3) :
    0 < τ (ev T [0, 1]) ∧ τ (ev T [0, 1]) < τ (ev T [0]) ∧
      HasDegree q 1 (τ (ev T [0])) ∧ HasDegree q 2 (τ (ev T [0, 1])) := by
  have hs : 0 < q ^ 2 + 1 := by positivity
  have hz0 : 0 < z := pos_of_mul_pos_right (by rw [hz]; positivity) hs.le
  have hz1 : z < 1 := by
    refine lt_of_mul_lt_mul_left (a := q ^ 2 + 1) ?_ hs.le
    rw [hz, mul_one]; exact hq'
  refine ⟨?_, ?_, trace_degree hT (hasDegree_rules hh hz) [0],
    trace_degree hT (hasDegree_rules hh hz) [0, 1]⟩
  · rw [trace_two hT]; positivity
  · rw [trace_single hT, trace_two hT]
    calc z * z < z * 1 := mul_lt_mul_of_pos_left hz1 hz0
      _ = z := mul_one z

end Trace

section Places

variable {R : Type*} [CommRing R]

/-- A set closed under addition and multiplication that does not contain `0`. -/
structure Cone (C : Set R) : Prop where
  add : ∀ {x y}, x ∈ C → y ∈ C → x + y ∈ C
  mul : ∀ {x y}, x ∈ C → y ∈ C → x * y ∈ C
  zero : (0 : R) ∉ C

theorem no_common_cone {C : Set R} (hC : Cone C) {u x y η a b : R} (hu : IsUnit u)
    (ha : a ∈ C) (hb : b ∈ C) (hx : x = u * a) (hy : y = u * b) (hxy : x = η * y)
    (hη : η ^ 4 = -1) : False := by
  have hab : a = η * b := by
    refine hu.mul_left_cancel ?_
    rw [← hx, hxy, hy]; ring
  have h4 : (a * a) * (a * a) + (b * b) * (b * b) = 0 := by
    rw [hab]; linear_combination b ^ 4 * hη
  exact hC.zero (h4 ▸ hC.add (hC.mul (hC.mul ha ha) (hC.mul ha ha))
    (hC.mul (hC.mul hb hb) (hC.mul hb hb)))

/-- At a root of `q⁴ + 1` the trace `z` of `σ` has the value `q³ / (q² + 1)`, and the trace
`(q⁴ + 1) / (q² + 1)` of `σ²` has the initial coefficient `1 / (q² + 1)` at the place `q⁴ + 1`.
These never lie in one positive cone up to a common unit. -/
theorem phi8_cancelling {C : Set R} (hC : Cone C) {q s u a b : R} (hq : q ^ 4 = -1)
    (hu : IsUnit u) (ha : a ∈ C) (hb : b ∈ C) (hσ : q ^ 3 * s = u * a) (hσσ : s = u * b) : False :=
  no_common_cone hC hu ha hb hσ hσσ rfl (by linear_combination (q ^ 8 - q ^ 4 + 1) * hq)

/-- The trace of `σ²`, cleared: `(q² + 1) (h z + 1) = q⁴ + 1`. -/
theorem square_trace_cleared {q h z : R} (hh : q * h = q ^ 2 - 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3) : (q ^ 2 + 1) * (h * z + 1) = q ^ 4 + 1 := by
  linear_combination h * hz + q ^ 2 * hh

end Places

end PositiveWordTraceDegree
