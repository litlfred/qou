import Mathlib.Analysis.Calculus.FDeriv.CompCLM

/-!
# The derivative of a form composed with a fixed linear map

The overview is in `QOU.Transcendental.MathlibExt.InvariantFrames`.

Archimedean step: T3 `MathlibExt.InvariantFrames.fderiv_clm_comp_const`
-/

namespace MathlibExt.InvariantFrames

/-- **The derivative of a form composed with a fixed linear map.** -/
theorem fderiv_clm_comp_const {X Y Z : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y] [NormedAddCommGroup Z] [NormedSpace ℝ Z]
    (P : Y →L[ℝ] Z) {F : X → X →L[ℝ] Y} {x : X} (hF : DifferentiableAt ℝ F x) (h k : X) :
    fderiv ℝ (fun x => P.comp (F x)) x h k = P (fderiv ℝ F x h k) := by
  have h1 := (ContinuousLinearMap.compL ℝ X Y Z P).hasFDerivAt.comp x hF.hasFDerivAt
  exact DFunLike.congr_fun (DFunLike.congr_fun h1.fderiv h) k

end MathlibExt.InvariantFrames
