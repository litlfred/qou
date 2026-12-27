import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit
import QOU.Transcendental.HyperbolicVolume.Neumann.LiftInvMul
import QOU.Transcendental.HyperbolicVolume.Neumann.RegularValue
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.RegularAvoid.ContDiffRotation

/-!
# `rotation_halfCircle_neg`

The inverse of a rotation.

Archimedean step: T1 rotation_halfCircle_neg
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The inverse of a rotation. -/
theorem rotation_halfCircle_neg (θ : ℝ) : rotation (halfCircle (-θ)) = (rotation (halfCircle θ))⁻¹ := by
  refine eq_inv_of_mul_eq_one_left ?_
  obtain ⟨a1, a2, a3, a4⟩ := rotation_entries (halfCircle (-θ))
  have h3 : (halfCircle (-θ) : ℂ) * halfCircle θ = 1 := by
    rw [coe_halfCircle, coe_halfCircle, halfTurn, halfTurn, ← Complex.exp_add]
    rw [show ((-θ / 2 : ℝ) : ℂ) * Complex.I + ((θ / 2 : ℝ) : ℂ) * Complex.I = 0 by push_cast; ring, Complex.exp_zero]
  have h4 := fun i => mul_rotation_entry (rotation (halfCircle (-θ))) (halfCircle θ) i
  apply Subtype.ext
  ext i j
  fin_cases i <;> fin_cases j
  · exact ((h4 0).1.trans (by rw [a1, h3])).trans (by simp)
  · exact ((h4 0).2.trans (by rw [a2, zero_mul])).trans (by simp)
  · exact ((h4 1).1.trans (by rw [a3, zero_mul])).trans (by simp)
  · exact ((h4 1).2.trans (by rw [a4, ← star_mul', h3, star_one])).trans (by simp)

end QOU.HyperbolicVolume.Neumann
