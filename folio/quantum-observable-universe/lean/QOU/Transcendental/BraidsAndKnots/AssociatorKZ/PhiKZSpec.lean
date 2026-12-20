import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.KzAssociator

/-!
# `AssociatorKZ`, step 11 of 13: `phiKZ_spec`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `phiKZ_spec`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

theorem phiKZ_spec (A B : R) (H₀ H₁ : ℕ → R) (h₀ : H₀ 0 = 1)
    (hH₀ : IsFormalGauge (kzM0 A B) H₀) (h₁ : H₁ 0 = 1) (hH₁ : IsFormalGauge (kzM0 B A) H₁) :
    IsUnit (phiKZ A B H₀ H₁ h₀ hH₀ h₁ hH₁) ∧
      ∀ t ∈ Ioo (0 : ℝ) 1, G₀ A H₀ t = G₁ B H₁ t * phiKZ A B H₀ H₁ h₀ hH₀ h₁ hH₁ :=
  (kz_associator A B H₀ H₁ h₀ hH₀ h₁ hH₁).exists.choose_spec

end QOU.KZ.AssociatorKZ
