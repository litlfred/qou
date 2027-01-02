import QOU.Transcendental.StandardModel.LambRealStateCut.PairMomentum

/-!
# The derivative of the pair momentum in the squared mass

Archimedean step: T3 hasDerivAt_pairMom

LaTeX label: `thm:lamb-real-state-cut`
-/

set_option autoImplicit false

open Complex intervalIntegral

namespace QOU.StandardModel.LambRealStateCut

theorem hasDerivAt_pairMom {w : ℝ} (hw : 2 < w) :
    HasDerivAt (pairMom w) (-(1 / (4 * pairMom w 1))) 1 := by
  obtain ⟨-, h1, h2⟩ := pairMom_one hw
  have hw0 : w ≠ 0 := by linarith
  have e0 : HasDerivAt (fun M : ℝ => (1 - M - w ^ 2) / (2 * w)) (-1 / (2 * w)) 1 := by
    simpa using (((hasDerivAt_id (1 : ℝ)).const_sub 1).sub_const (w ^ 2)).div_const (2 * w)
  have e1 := (e0.pow 2).sub (hasDerivAt_id (1 : ℝ))
  have hne : ((1 - 1 - w ^ 2) / (2 * w)) ^ 2 - 1 ≠ 0 := fun h => by
    rw [pairMom, h, Real.sqrt_zero] at h1; exact lt_irrefl _ h1
  have e2 := e1.sqrt (by simpa using hne)
  refine HasDerivAt.congr_deriv (f' := _) e2 ?_
  have : √(((1 - 1 - w ^ 2) / (2 * w)) ^ 2 - 1) = pairMom w 1 := rfl
  simp only [Pi.sub_apply, Pi.pow_apply, id, this]
  have : (2 : ℕ) * ((1 - 1 - w ^ 2) / (2 * w)) ^ (2 - 1) * (-1 / (2 * w)) - 1 = -(1 / 2) := by
    rw [show (1 - 1 - w ^ 2) / (2 * w) = -(w / 2) by field_simp; ring]
    push_cast
    norm_num
    field_simp
    norm_num
  rw [this]
  field_simp
  ring

end QOU.StandardModel.LambRealStateCut
