import QOU.Transcendental.MathlibExt.GeneralLinearCohomology.FinrankUnitaryInvariants

/-!
# The number of real and of complex places

Archimedean step: T1 `GeneralLinear.counts_placeField`
-/

namespace MathlibExt.GeneralLinear

open LieCohomology

/-- In the family `PlaceField` the real and the complex places are counted by the two summands. -/
theorem counts_placeField (α β : Type) [Fintype α] [Fintype β] :
    realCount (fun w : α ⊕ β => PlaceField w) = Fintype.card α ∧
      complexCount (fun w : α ⊕ β => PlaceField w) = Fintype.card β := by
  have h₁ : ∀ a : α, Module.finrank ℝ (PlaceField (Sum.inl a : α ⊕ β)) = 1 := fun _ =>
    Module.finrank_self ℝ
  have h₂ : ∀ b : β, Module.finrank ℝ (PlaceField (Sum.inr b : α ⊕ β)) = 2 := fun _ =>
    Complex.finrank_real_complex
  constructor
  · rw [realCount, Finset.card_filter, Fintype.sum_sum_type]
    simp [h₁, h₂]
  · rw [complexCount, Finset.card_filter, Fintype.sum_sum_type]
    simp [h₁, h₂]

end MathlibExt.GeneralLinear
