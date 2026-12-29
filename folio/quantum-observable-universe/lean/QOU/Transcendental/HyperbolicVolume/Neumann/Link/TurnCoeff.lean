import QOU.Transcendental.HyperbolicVolume.Neumann.Link.PoleField
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.SphereRotation
import QOU.BraidsAndKnots.NeumannFrames.PairVecNeg

/-!
# The 2-form near a curve, with the turning explicit

Archimedean step: T3 turnField_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The coefficient does not depend on the choice of the half.** -/
theorem turnField_neg {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) (k : SL2C) (b g : (Fin 3 → ℝ) → SL2C) (φ : Fin 3 → ℝ) {u v : Circle}
    (h : (u : ℂ) = -v) (y : Fin 3 → ℝ) : turnField ψ k b g φ u y = turnField ψ k b g φ v y := by
  have h1 : quat (k * g y * rotation u) = -quat (k * g y * rotation v) := by
    rw [quat_mul_rotation, quat_mul_rotation, h, star_neg, mul_neg, mul_neg, pairVec_neg]
  have h2 : ∀ m, turnP (fun q => k * g q) y u m = -turnP (fun q => k * g q) y v m := fun m => by
    simp only [turnP, h, star_neg, mul_neg, pairVec_neg]
  have h3 : turnQ (k * g y) u = -turnQ (k * g y) v := by simp only [turnQ, h, star_neg, mul_neg, pairVec_neg]
  have h4 : ∀ a b c d : Fin 4 → ℝ, ψ ((-d) 0) * tri (tail (-a)) (tail (-b)) (tail (-c)) = ψ (d 0) * tri (tail a) (tail b) (tail c) := fun a b c d => by
    rw [Pi.neg_apply, hodd]; simp only [tri, tail, Pi.neg_apply, vec_zero, vec_one, vec_two]; ring
  simp only [turnField, turnCoeff, turnRest, turnPart, h1, h2, h3, h4]

end QOU.HyperbolicVolume.Neumann
