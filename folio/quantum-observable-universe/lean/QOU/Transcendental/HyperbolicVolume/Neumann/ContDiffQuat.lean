import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldCongr
import QOU.BraidsAndKnots.NeumannFrames.SphereFieldNeg

/-!
# The coordinates of a smooth map are smooth

Archimedean step: T3 IsLift.contDiffAt_quat
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Archimedean.HyperbolicManifoldVolume

/-- The quaternion of a lift is smooth. -/
theorem IsLift.contDiffAt_quat {u β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : IsLift u p β) (i : Fin 4) :
    ContDiffAt ℝ 2 (fun q => quat (β q) i) p := by
  fin_cases i
  exacts [Complex.reCLM.contDiff.contDiffAt.comp p (hβ.contDiffAt 0 0), Complex.imCLM.contDiff.contDiffAt.comp p (hβ.contDiffAt 0 0),
    Complex.reCLM.contDiff.contDiffAt.comp p (hβ.contDiffAt 0 1), Complex.imCLM.contDiff.contDiffAt.comp p (hβ.contDiffAt 0 1)]

end QOU.HyperbolicVolume.Neumann
