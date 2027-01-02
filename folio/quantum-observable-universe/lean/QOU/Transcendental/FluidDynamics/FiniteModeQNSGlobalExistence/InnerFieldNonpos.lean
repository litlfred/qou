import QOU.Transcendental.FluidDynamics.FiniteModeQNSGlobalExistence.Field

/-!
# The finite-mode field produces no energy

`⟪F x, x⟫ = -ν ⟪Λ x, x⟫ ≤ 0`, since the advection term does no work.
-/

open scoped RealInnerProductSpace

namespace QOU.FluidDynamics.FiniteModeQNS

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

variable {ν : ℝ} {Λ : E →L[ℝ] E} {B : E →L[ℝ] E →L[ℝ] E}

/-- **No energy production.** `⟪F x, x⟫ = -ν ⟪Λ x, x⟫ ≤ 0`. -/
lemma inner_field_nonpos (h : Hypotheses ν Λ B) (x : E) : ⟪field ν Λ B x, x⟫ ≤ 0 := by
  rw [field, inner_add_left, inner_neg_left, real_inner_smul_left, h.energy, add_zero]
  exact neg_nonpos.mpr (mul_nonneg h.nu_nonneg (h.lam_nonneg x))

end QOU.FluidDynamics.FiniteModeQNS
