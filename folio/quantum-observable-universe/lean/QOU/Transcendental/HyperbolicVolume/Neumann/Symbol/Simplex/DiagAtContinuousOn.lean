import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.DiagAt
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-!
# The diagonal form is continuous

Archimedean step: T3 continuousOn_diagAt
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

theorem continuousOn_diagAt {B : (Fin 2 → ℝ) → SL2C} {V : Set (Fin 2 → ℝ)} (hV : IsOpen V) (hB : ∀ i j, ContDiffOn ℝ 2 (fun q => B q i j) V)
    (v : Fin 2 → ℝ) : ContinuousOn (fun r => diagAt B r v) V := by
  have h : ∀ i j, ContinuousOn (fun r => fderiv ℝ (fun q => B q i j) r v) V := fun i j =>
    ((hB i j).continuousOn_fderiv_of_isOpen hV (by norm_num)).clm_apply continuousOn_const
  exact ((hB 1 1).continuousOn.mul (h 0 0)).sub ((hB 0 1).continuousOn.mul (h 1 0))

end QOU.HyperbolicVolume.Neumann
