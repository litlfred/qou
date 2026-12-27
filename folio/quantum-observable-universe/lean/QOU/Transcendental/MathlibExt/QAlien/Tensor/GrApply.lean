import QOU.Transcendental.MathlibExt.QAlien.Tensor.Ext

/-!
# The summation is compatible with tensor products: `gr_apply`

A step of `Tensor`.

Archimedean step: T1 gr_apply
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

namespace IsTensor

variable {A B C : QModule} {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b)

include hb

omit hb in
/-- The graded matrix of a tensor product is the tensor product of the graded matrices. -/
theorem gr_apply {A B C : QModule} {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b) (c : ℂ)
    (hc : c ≠ 0) (x : A.E) (y : B.E) : C.gr c (b x y) = b (A.gr c x) (B.gr c y) := by
  simp only [gr, ContinuousLinearMap.mul_apply]
  rw [hb.const, dg_bilinear b hb.slope (zpow_add₀ hc)]

end IsTensor

end QModule

end MathlibExt.QAlien
