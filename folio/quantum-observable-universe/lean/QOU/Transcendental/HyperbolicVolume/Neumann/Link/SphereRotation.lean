import QOU.Transcendental.HyperbolicVolume.Neumann.SphereFieldDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation
import QOU.BraidsAndKnots.NeumannFrames.Quat
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation.DXMulRotation

/-!
# The radial 2-form of a rotation that turns around an axis

Archimedean step: T3 sphereCoeff_mul_rotation
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The radial form.** -/
theorem sphereCoeff_mul_rotation {ψ : ℝ → ℝ} {g : (Fin 3 → ℝ) → SL2C} {ε : (Fin 3 → ℝ) → Circle} {y : Fin 3 → ℝ} {φ : Fin 3 → ℝ}
    (hg : ∀ i j, DifferentiableAt ℝ (fun q => g q i j) y) (hε : HasHalfAngle ε y φ) (k l : Fin 3) :
    sphereCoeff ψ (fun q => quat (g q * rotation (ε q))) k l y = ψ (quat (g y * rotation (ε y)) 0) *
      (tri (tail (quat (g y * rotation (ε y)))) (tail (turnP g y (ε y) k)) (tail (turnP g y (ε y) l)) +
        φ l * tri (tail (quat (g y * rotation (ε y)))) (tail (turnP g y (ε y) k)) (tail (turnQ (g y) (ε y))) -
          φ k * tri (tail (quat (g y * rotation (ε y)))) (tail (turnP g y (ε y) l)) (tail (turnQ (g y) (ε y)))) := by
  simp only [sphereCoeff, tri, tail, dX_mul_rotation hg hε, vec_zero, vec_one, vec_two]
  ring

end QOU.HyperbolicVolume.Neumann
