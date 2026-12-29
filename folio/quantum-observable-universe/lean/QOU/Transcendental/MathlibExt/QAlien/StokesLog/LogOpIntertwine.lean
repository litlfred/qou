import QOU.Transcendental.MathlibExt.QAlien.StokesLog.LogOpUp

/-!
# Stokes operators and their logarithms: `logOp_intertwine`

A step of `StokesLog`.

Archimedean step: T1 logOp_intertwine
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

attribute [local instance] ratAlgebra

namespace QModule

variable {A B C : QModule}

/-- The logarithm commutes with intertwiners. -/
theorem logOp_intertwine {u : A.E →L[ℂ] A.E} {v : B.E →L[ℂ] B.E} (hu : Up A.σ A.σ 1 (u - 1))
    (hv : Up B.σ B.σ 1 (v - 1)) {X : A.E →L[ℂ] B.E} (h : v.comp X = X.comp u) :
    (B.logOp v).comp X = X.comp (A.logOp u) := by
  rw [logOp_eq hu (le_max_left _ (Module.finrank ℂ B.E)),
    logOp_eq hv (le_max_right (Module.finrank ℂ A.E) _)]
  have hp : ∀ n : ℕ, ∀ x, ((v - 1) ^ n) (X x) = X (((u - 1) ^ n) x) := fun n => by
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [pow_succ, pow_succ, ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply, ← ih]
      congr 1
      have h1 := DFunLike.congr_fun h x
      simp only [ContinuousLinearMap.comp_apply] at h1
      simp only [ContinuousLinearMap.sub_apply, ContinuousLinearMap.one_apply, map_sub, h1]
  ext x
  simp only [logU, ContinuousLinearMap.comp_apply, ContinuousLinearMap.sum_apply, qsmul_apply, hp,
    map_sum, map_smul]

end QModule

end MathlibExt.QAlien
