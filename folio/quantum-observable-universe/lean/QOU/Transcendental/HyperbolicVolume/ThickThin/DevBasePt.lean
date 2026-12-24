import QOU.Transcendental.HyperbolicVolume.ThickThin.Dev
import QOU.Transcendental.HyperbolicVolume.Cusped.Covolume

/-!
# The deviation at the base point

Archimedean step: T3 dev_basePt
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics ComplexConjugate

/-- The sum of the squares of the entries of `g - 1`. -/
def devE (g : Mat2 ℂ) : ℝ := ‖e00 g - 1‖ ^ 2 + ‖e01 g‖ ^ 2 + ‖e10 g‖ ^ 2 + ‖e11 g - 1‖ ^ 2

/-- **At `(0, 1)` the deviation is the sum of the squares of the entries of `g - 1`.** -/
theorem dev_basePt (g : SL2) : dev g basePt = devE (ent g) := by
  have hb : hypVec basePt = (1, 0, 1) := by
    simp [hypVec, basePt, liftH]
  rw [dev, ← Bf_hypVec, hyp_smulH, hb]
  simp only [Bf, hermAct, A00, A11, trE, devE, Complex.sq_norm, Complex.normSq_apply]
  simp
  ring

end QOU.HyperbolicVolume
