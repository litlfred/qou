import MathlibExt.TorusJones.Morton

/-!
# The coloured Jones polynomial of a torus knot in the trivial colour

Morton's polynomial `J_N` of `T(s,t)` is `1` for `N = 1`: the two exponents of the only term are `1` and `0`.
-/

set_option autoImplicit false

open Finset

namespace MathlibExt.TorusJones

variable {s t : ℕ}

/-- `J_1 = 1`. -/
theorem Good.torusJones_one (h : Good s t) : torusJones s t 1 = 1 := by
  have h1 := h.sub_one_mul_torusJones one_pos
  have e1 : exp₁ s t (1 : ℕ) (0 : ℕ) = 1 := by rw [exp₁]; push_cast; ring
  have e2 : exp₂ s t (1 : ℕ) (0 : ℕ) = 0 := by rw [exp₂]; push_cast; ring
  rw [sum_range_one, e1, e2, LaurentPolynomial.T_zero, Nat.cast_one] at h1
  refine mul_left_cancel₀ (fun h2 => ?_) (h1.trans (mul_one _).symm)
  have h3 := AddMonoidAlgebra.single_left_injective (one_ne_zero (α := ℤ)) (sub_eq_zero.1 h2)
  exact one_ne_zero h3

end MathlibExt.TorusJones
