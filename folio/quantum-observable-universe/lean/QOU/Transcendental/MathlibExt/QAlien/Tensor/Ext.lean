import QOU.Transcendental.MathlibExt.QAlien.Unique
import QOU.Transcendental.MathlibExt.QAlien.MeroTools
import Mathlib.RingTheory.IsTensorProduct


/-!
# The summation is compatible with tensor products: `ext`

A step of `Tensor`.

Archimedean step: T1 ext
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

/-- `C` is a tensor product of the modules `A` and `B`: the space of `C` is a tensor product, slopes
add, and the graded parts and the matrices are tensor products of operators. -/
structure IsTensor (A B C : QModule) (b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E) : Prop where
  isTensor : IsTensorProduct b
  slope : ∀ μ ν x y, C.σ.P (μ + ν) (b (A.σ.P μ x) (B.σ.P ν y)) = b (A.σ.P μ x) (B.σ.P ν y)
  const : ∀ x y, C.G.1 (b x y) = b (A.G.1 x) (B.G.1 y)
  mat : ∀ z, z ≠ 0 → ∀ x y, C.mat z (b x y) = b (A.mat z x) (B.mat z y)

end QModule

end MathlibExt.QAlien

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

namespace IsTensor

variable {A B C : QModule} {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b)

include hb

/-- Two operators which agree on the pure tensors are equal. -/
theorem ext {F : Type*} [NormedAddCommGroup F] [NormedSpace ℂ F] {X Y : C.E →L[ℂ] F}
    (h : ∀ x y, X (b x y) = Y (b x y)) : X = Y := by
  ext c
  refine hb.isTensor.inductionOn c (by simp) h fun x y hx hy => ?_
  rw [map_add, map_add, hx, hy]

end IsTensor

end QModule

end MathlibExt.QAlien
