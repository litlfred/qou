import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.InnerFieldNonpos
import QOU.Transcendental.FluidDynamics.FiniteRankFlow.NormSqLe

/-!
# The finite-mode energy inequality
-/

open Set
open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteModeQNS

open QOU.FluidDynamics.FiniteRankFlow

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable {ν : ℝ} {Λ : E →L[ℝ] E} {B : E →L[ℝ] E →L[ℝ] E}

/-- **Energy inequality (finite mode).** A solution on `[0, T]` never exceeds its
initial norm: `d/dt ‖x‖² = -2ν⟪Λ x, x⟫ ≤ 0`. -/
theorem finiteMode_energy_le (h : Hypotheses ν Λ B) {x : ℝ → E} {T : ℝ}
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (field ν Λ B (x t)) t) :
    ∀ t ∈ Icc 0 T, ‖x t‖ ≤ ‖x 0‖ := by
  intro t ht
  have := norm_sq_le (fun s hs => (hx s hs).hasDerivWithinAt) (A := fun _ => 0)
    (a := fun _ => 0) (fun s _ => hasDerivWithinAt_const _ _ _)
    (fun s _ => by simpa using inner_field_nonpos h (x s)) ht
  exact (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (by simpa using this)

end QOU.FluidDynamics.FiniteModeQNS
