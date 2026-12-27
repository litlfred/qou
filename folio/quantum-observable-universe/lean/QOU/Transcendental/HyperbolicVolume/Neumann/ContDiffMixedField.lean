import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField
import QOU.BraidsAndKnots.NeumannFrames.LogDerivConst
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffLogDeriv
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftOfContDiff

/-!
# The mixed field of smooth maps is smooth

Archimedean step: T3 contDiffAt_mixedField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm
open QOU.Core.SlTwoEntries

theorem contDiffAt_mixedField {β u : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p)
    (h' : ∀ i j, ContDiffAt ℝ 2 (fun q => u q i j) p) (i : Fin 3) : ContDiffAt ℝ 1 (fun q => mixedField β u q i) p := by
  have a := (IsLift.of_contDiffAt h).contDiffAt_logDeriv
  have b := (IsLift.of_contDiffAt h').contDiffAt_logDeriv
  have t : ∀ k l, ContDiffAt ℝ 1 (fun q => tr (logDeriv β q k) (logDeriv u q l)) p := fun k l =>
    ((contDiffAt_const.mul ((a k 0).mul (b l 0))).add ((a k 1).mul (b l 2))).add ((a k 2).mul (b l 1))
  fin_cases i
  exacts [(t 1 2).sub (t 2 1), (t 2 0).sub (t 0 2), (t 0 1).sub (t 1 0)]

end QOU.HyperbolicVolume.Neumann
