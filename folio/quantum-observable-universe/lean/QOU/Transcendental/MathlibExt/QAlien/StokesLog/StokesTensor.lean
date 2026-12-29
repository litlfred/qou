import QOU.Transcendental.MathlibExt.QAlien.StokesLog.StokesIntertwine

/-!
# Stokes operators and their logarithms: `stokes_tensor`

A step of `StokesLog`.

Archimedean step: T1 stokes_tensor
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

theorem stokes_tensor {b : A.E →ₗ[ℂ] B.E →ₗ[ℂ] C.E} (hb : IsTensor A B C b)
    {F F' : A.E →L[ℂ] A.E} {H H' : B.E →L[ℂ] B.E} {K K' : C.E →L[ℂ] C.E}
    (hF : Up A.σ A.σ 1 (F - 1)) (hH : Up B.σ B.σ 1 (H - 1)) (hK : Up C.σ C.σ 1 (K - 1))
    (h : ∀ x y, K (b x y) = b (F x) (H y)) (h' : ∀ x y, K' (b x y) = b (F' x) (H' y))
    (x : A.E) (y : B.E) : stokes K K' (b x y) = b (stokes F F' x) (stokes H H' y) := by
  obtain ⟨L, hL, -, -⟩ := hb.exists_map
  rw [stokes_unique (u := L (stokes F F') (stokes H H')) hK, hL]
  refine hb.ext fun x y => ?_
  rw [ContinuousLinearMap.mul_apply, hL, h, h']
  exact congrArg₂ (fun u v => b u v) (DFunLike.congr_fun (mul_stokes F' hF) x)
    (DFunLike.congr_fun (mul_stokes H' hH) y)

end QModule

end MathlibExt.QAlien
