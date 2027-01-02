import QOU.Transcendental.StandardModel.LambRealStateCut.Channels

/-!
# The momentum of the pair at equal masses

Archimedean step: T3 pairMom_one

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

theorem pairMom_one {w : ℝ} (hw : 2 < w) :
    pairMom w 1 = √(w ^ 2 - 4) / 2 ∧ 0 < pairMom w 1 ∧ pairMom w 1 ^ 2 = w ^ 2 / 4 - 1 := by
  have h0 : 0 < w ^ 2 - 4 := by nlinarith
  have e : ((1 - 1 - w ^ 2) / (2 * w)) ^ 2 - 1 = (√(w ^ 2 - 4) / 2) ^ 2 := by
    rw [div_pow _ (2 : ℝ), Real.sq_sqrt h0.le]; field_simp; ring
  have h : pairMom w 1 = √(w ^ 2 - 4) / 2 := by
    rw [pairMom, e, Real.sqrt_sq (by positivity)]
  refine ⟨h, by rw [h]; positivity, ?_⟩
  rw [h, div_pow, Real.sq_sqrt h0.le]; ring

end QOU.StandardModel.LambRealStateCut
