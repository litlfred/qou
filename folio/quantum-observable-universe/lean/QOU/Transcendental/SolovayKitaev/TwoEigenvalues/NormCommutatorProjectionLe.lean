import QOU.Transcendental.SolovayKitaev.TwoEigenvalues.NormTwoSmulSubOneLe

/-!
# norm commutator projection le

The commutator with a projection does not increase the distance to a scalar.

One step of `TwoEigenvalues.lean`.

Archimedean step: T3 `norm_commutator_projection_le`
-/

namespace QOU.InformationTheory

open Filter Topology

variable {𝓡 : Type*} [CStarAlgebra 𝓡] [Nontrivial 𝓡]

/-- The commutator with a projection does not increase the distance to a scalar. -/
theorem norm_commutator_projection_le {P : 𝓡} (hP : P * P = P) (hs : star P = P) (y : 𝓡) (μ : ℂ) :
    ‖y * P - P * y‖ ≤ ‖y - μ • 1‖ := by
  have e : y * P - P * y = (1 / 2 : ℂ) • ((y - μ • 1) * ((2 : ℂ) • P - 1) -
      ((2 : ℂ) • P - 1) * (y - μ • 1)) := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
    module
  rw [e, norm_smul]
  have h := norm_two_smul_sub_one_le hP hs
  calc _ ≤ ‖(1 / 2 : ℂ)‖ * (‖y - μ • 1‖ * 1 + 1 * ‖y - μ • 1‖) := by
        gcongr
        refine (norm_sub_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_)
          ((norm_mul_le _ _).trans ?_)) <;> gcongr
    _ = _ := by norm_num; ring

end QOU.InformationTheory
