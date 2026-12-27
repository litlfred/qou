import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.DensityQuat
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftFunction
import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldCongr
import QOU.BraidsAndKnots.NeumannFrames.SphereFieldNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.ContDiffQuat

/-!
# The radial field of a smooth map is smooth

Archimedean step: T3 IsLift.contDiffAt_sphereField
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SphereForm QOU.Core.SlTwoForm QOU.Archimedean.HyperbolicManifoldVolume

/-- The radial field of the quaternion of a lift is smooth. -/
theorem IsLift.contDiffAt_sphereField {ψ : ℝ → ℝ} (hψ : ContDiff ℝ 1 ψ) {u β : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : IsLift u p β)
    (i : Fin 3) : ContDiffAt ℝ 1 (fun q => sphereField ψ (fun q => quat (β q)) q i) p := by
  let X : (Fin 3 → ℝ) → Fin 4 → ℝ := fun q => quat (β q)
  have h : ∀ i, ContDiffAt ℝ 2 (fun q => X q i) p := hβ.contDiffAt_quat
  have h1 : ∀ i, ContDiffAt ℝ 1 (fun q => X q i) p := fun i => (h i).of_le (by norm_num)
  have h2 : ∀ k i, ContDiffAt ℝ 1 (fun q => dX X q k i) p := fun k i =>
    ((h i).fderiv_right (m := 1) (by norm_num)).clm_apply contDiffAt_const
  have h3 : ∀ k l, ContDiffAt ℝ 1 (fun q => (sphereCoeff ψ X k l q : ℂ)) p := fun k l => by
    refine Complex.ofRealCLM.contDiff.contDiffAt.comp p ((hψ.contDiffAt.comp p (h1 0)).mul ?_)
    exact (((h1 1).mul (((h2 k 2).mul (h2 l 3)).sub ((h2 k 3).mul (h2 l 2)))).sub
      ((h2 k 1).mul (((h1 2).mul (h2 l 3)).sub ((h1 3).mul (h2 l 2))))).add
        ((h2 l 1).mul (((h1 2).mul (h2 k 3)).sub ((h1 3).mul (h2 k 2))))
  fin_cases i
  exacts [h3 1 2, h3 2 0, h3 0 1]

end QOU.HyperbolicVolume.Neumann
