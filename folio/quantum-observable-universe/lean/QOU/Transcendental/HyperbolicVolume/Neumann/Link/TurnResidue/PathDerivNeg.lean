import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.BraidsAndKnots.NeumannFrames.FormHNeg

/-!
# `pathDeriv_neg`

Archimedean step: T1 pathDeriv_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem pathDeriv_neg (c : ℝ → SL2C) (x : ℝ) : pathDeriv (fun x => -c x) x = fun i j => -pathDeriv c x i j := by
  funext i j
  have hn : (fun x => (-c x) i j) = fun x => -(c x i j) := funext fun x => by simp
  rw [pathDeriv, hn, deriv.fun_neg]; rfl

end QOU.HyperbolicVolume.Neumann
