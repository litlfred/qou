import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField

/-!
# The logarithmic derivative of a constant

Archimedean step: T3 logDeriv_const
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm
open QOU.Core.SlTwoEntries

theorem logDeriv_const (e : SL2C) (p : Fin 3 → ℝ) : logDeriv (fun _ => e) p = 0 := by
  funext k i
  fin_cases i <;> simp [logDeriv, formH, formE, formF, partialDeriv]

end QOU.HyperbolicVolume.Neumann
