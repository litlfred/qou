/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.LinearSimplices

/-!
# The tetrahedron of half size

`half` are the vertices of the tetrahedron of half size with the same centre as the standard one, in barycentric coordinates.
The affine map onto it sends the coordinate `x` to `1/8 + x/2`, so it misses the vertices of the standard tetrahedron.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.HalfSimplex

open MathlibExt.LinearSimplices

/-- A linear combination of the vectors whose coordinates are `a`, with `b` added at one place. -/
theorem sum_mul_add_ite {R ι : Type*} [CommSemiring R] [Fintype ι] [DecidableEq ι] (c : ι → R) (a b : R) (j : ι) :
    ∑ k, c k * (a + if j = k then b else 0) = (∑ k, c k) * a + c j * b := by
  simp only [mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]

/-- The vertices of the tetrahedron of half size with the same centre. -/
def half (k : Fin 4) : Δ 3 :=
  ⟨fun j : Fin 4 => 1 / 8 + if j = k then 1 / 2 else 0, by
    show ∑ j : Fin 4, ((1 : NNReal) / 8 + if j = k then 1 / 2 else 0) = 1
    rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ k, if_pos (Finset.mem_univ _), Finset.sum_const,
      Finset.card_univ, Fintype.card_fin]
    apply NNReal.eq
    push_cast
    norm_num⟩

theorem lin_half (t : Δ 3) (j : Fin 4) : (lin half t).1 j = 1 / 8 + t.1 j / 2 := by
  rw [lin_apply]
  refine (sum_mul_add_ite t.1 _ _ j).trans ?_
  rw [sum_coord, one_mul, mul_one_div]

theorem lin_half_ne (t : Δ 3) (j : Fin 4) : (lin half t).1 j ≠ 1 := by
  have h1 : t.1 j ≤ 1 := (Finset.single_le_sum (f := t.1) (fun _ _ => zero_le _) (Finset.mem_univ j)).trans_eq (sum_coord t)
  have h2 : 1 / 8 + t.1 j / 2 < 1 := calc
    1 / 8 + t.1 j / 2 ≤ 1 / 8 + 1 / 2 := by gcongr
    _ < 1 := by rw [← NNReal.coe_lt_coe]; push_cast; norm_num
  rw [lin_half]; exact h2.ne

end MathlibExt.HalfSimplex

end
