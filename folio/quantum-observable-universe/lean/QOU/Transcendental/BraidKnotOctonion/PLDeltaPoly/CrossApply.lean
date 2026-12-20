import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PushDataOfPolyBody

/-!
# `PLDeltaPoly`, step 1 of 6: `crossφ_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 crossφ_apply
-/

set_option autoImplicit false

/-!
# A Δ-move is a PL ambient isotopy (issue #8902, stage 2, part 11)
-/

namespace QOU.MathlibExt.PL

open Set Metric Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

section Cross

variable {κ : Type} [Fintype κ]

/-- The coefficient of coordinate `k` in the functional of sign pattern `σ`. -/
noncomputable def crossCoef (sp sm : κ → ℝ) (σ : κ → Bool) (k : κ) : ℝ :=
  if σ k then (sp k)⁻¹ else -(sm k)⁻¹

/-- The algebraic linear functionals of the skew cross-polytope. -/
noncomputable def crossφ (B : Basis κ ℝ E) (sp sm : κ → ℝ) (σ : κ → Bool) : E →ₗ[ℝ] ℝ :=
  ∑ k, crossCoef sp sm σ k • B.coord k

variable (B : Basis κ ℝ E) (sp sm : κ → ℝ)

lemma crossφ_apply (σ : κ → Bool) (y : E) :
    crossφ B sp sm σ y = ∑ k, crossCoef sp sm σ k * B.repr y k := by
  simp [crossφ]
end Cross
end QOU.MathlibExt.PL
