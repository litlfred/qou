import QOU.Transcendental.MathlibExt.QAlien.Rigid.GrApplyP

/-!
# There is no strictly triangular intertwiner of the rescaled graded modules: `gr_weight`

A step of `Rigid`.

Archimedean step: T1 gr_weight
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes MathlibExt.QDiffSummation

namespace QModule

variable {A B : QModule}

/-- The weights of `A₀(c)` are the numbers `c^μ l`, for the weights `(l, μ)` of the module. -/
theorem gr_weight {c : ℂ} (hc : c ≠ 0) {l : ℂ} {μ : ℤ} (h : IsWeight A.σ (A.gr c) l μ) :
    ∃ l₀, IsWeight A.σ A.G l₀ μ ∧ c ^ μ * l₀ = l := by
  obtain ⟨x, h1, h2, h3⟩ := h
  refine ⟨(c ^ μ)⁻¹ * l, ⟨x, h1, h2, ?_⟩, mul_inv_cancel_left₀ (zpow_ne_zero μ hc) l⟩
  have h4 : A.gr c x = c ^ μ • A.G.1 x := by
    rw [gr, ContinuousLinearMap.mul_apply, ← h2, ← A.G_comm, dg_P]
  rw [mul_smul, ← h3, h4, smul_smul, inv_mul_cancel₀ (zpow_ne_zero μ hc), one_smul]

end QModule

end MathlibExt.QAlien
