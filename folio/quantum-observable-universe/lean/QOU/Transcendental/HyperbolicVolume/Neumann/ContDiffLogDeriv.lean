import QOU.Transcendental.HyperbolicVolume.Neumann.DensityLift
import QOU.Transcendental.HyperbolicVolume.Neumann.MixedField
import QOU.Transcendental.HyperbolicVolume.Neumann.LogDerivConst

/-!
# The logarithmic derivative of a smooth map is smooth

Archimedean step: T3 contDiffAt_logDeriv
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.SlTwoForm
open QOU.Core.SlTwoEntries

theorem contDiffAt_logDeriv {β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (h : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) (k i : Fin 3) :
    ContDiffAt ℝ 1 (fun q => logDeriv β q k i) p := by
  have h1 : ∀ i j, ContDiffAt ℝ 1 (fun q => β q i j) p := fun i j => (h i j).of_le (by norm_num)
  have h2 : ∀ k i j, ContDiffAt ℝ 1 (fun q => partialDeriv β q k i j) p := fun k i j =>
    ((h i j).fderiv_right (m := 1) (by norm_num)).clm_apply contDiffAt_const
  fin_cases i
  exacts [((h1 1 1).mul (h2 k 0 0)).sub ((h1 0 1).mul (h2 k 1 0)), ((h1 1 1).mul (h2 k 0 1)).sub ((h1 0 1).mul (h2 k 1 1)),
    ((h1 0 0).mul (h2 k 1 0)).sub ((h1 1 0).mul (h2 k 0 0))]

end QOU.HyperbolicVolume.Neumann
