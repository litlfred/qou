import QOU.Transcendental.MathlibExt.QAlien.Tensor.ExistsMap

/-!
# The summation is compatible with tensor products: `up`

A step of `Tensor`.

Archimedean step: T1 up
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

namespace IsTensor

variable {A B C : QModule} {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b)

include hb

/-- A tensor product of operators which lower the slope lowers the slope. -/
theorem up {k l : ℤ} {X : A.E →L[ℂ] A.E} {Y : B.E →L[ℂ] B.E} {Z : C.E →L[ℂ] C.E}
    (h : ∀ x y, Z (b x y) = b (X x) (Y y)) (hX : Up A.σ A.σ k X) (hY : Up B.σ B.σ l Y) :
    Up C.σ C.σ (k + l) Z := by
  intro μ ν hν c
  refine hb.isTensor.inductionOn c (by simp) (fun x y => ?_) fun x y hx hy => by
    rw [map_add, map_add, map_add, hx, hy, add_zero]
  have hP : ∀ (κ α β : ℤ) (x : A.E) (y : B.E), C.σ.P κ (b (A.σ.P α x) (B.σ.P β y)) =
      if κ = α + β then b (A.σ.P α x) (B.σ.P β y) else 0 := fun κ α β x y => by
    rw [← hb.slope, P_apply]
    split_ifs with h
    · rw [h]
    · rfl
  rw [← A.σ.sum_apply x, ← B.σ.sum_apply y]
  simp only [map_sum, LinearMap.sum_apply]
  refine Finset.sum_eq_zero fun α _ => Finset.sum_eq_zero fun β _ => ?_
  rw [hP]
  split_ifs with h1
  · rw [h, ← A.σ.sum_apply (X _), ← B.σ.sum_apply (Y _)]
    simp only [map_sum, LinearMap.sum_apply]
    refine Finset.sum_eq_zero fun α' _ => Finset.sum_eq_zero fun β' _ => ?_
    rw [hP]
    split_ifs with h2
    · by_cases h3 : α < α' + l
      · rw [hY α' α h3, map_zero]
      · rw [hX β' β (by linarith), map_zero, LinearMap.zero_apply]
    · rfl
  · rw [map_zero, map_zero]

end IsTensor

end QModule

end MathlibExt.QAlien
