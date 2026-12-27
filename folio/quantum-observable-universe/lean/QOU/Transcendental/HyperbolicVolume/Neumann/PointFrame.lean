import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.PointFrame.PointFrameSmulOrigin

/-!
# A smooth map from `ℍ³` to `SL(2, ℂ)` with `pointFrame p • origin = p`

The upper triangular matrix with the diagonal `(e^{l/2}, e^{-l/2})`, where `l` is the logarithm of the height.

Archimedean step: T1 contDiffAt_pointFrame
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.SlTwoEntries
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.PoincareOrigin

attribute [local instance] mobiusAction

noncomputable section

/-- **The entries are smooth.** -/
theorem contDiffAt_pointFrame {n : WithTop ℕ∞} {p : Fin 3 → ℝ} (hp : p ∈ upperHalfSpace) (i j : Fin 2) : ContDiffAt ℝ n (fun q => pointFrame q i j) p := by
  have h2 : ∀ k, ContDiffAt ℝ n (fun q : Fin 3 → ℝ => q k) p := fun k => (contDiff_apply ℝ ℝ k).contDiffAt
  have hl : ContDiffAt ℝ n (fun q : Fin 3 → ℝ => Real.log (q 2) / 2) p := ((h2 2).log (show (0 : ℝ) < p 2 from hp).ne').div_const 2
  have ho : ∀ {f : (Fin 3 → ℝ) → ℝ}, ContDiffAt ℝ n f p → ContDiffAt ℝ n (fun q => (f q : ℂ)) p := fun hf =>
    Complex.ofRealCLM.contDiff.contDiffAt.comp p hf
  have e := fun q => pointFrame_entries q
  fin_cases i <;> fin_cases j
  · exact (ho hl.exp).congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).1)
  · exact (((ho (h2 0)).add ((ho (h2 1)).mul contDiffAt_const)).mul (ho hl.neg.exp)).congr_of_eventuallyEq
      (Filter.Eventually.of_forall fun q => (e q).2.1)
  · exact contDiffAt_const.congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).2.2.1)
  · exact (ho hl.neg.exp).congr_of_eventuallyEq (Filter.Eventually.of_forall fun q => (e q).2.2.2)

end

end QOU.HyperbolicVolume.Neumann
