import QOU.Transcendental.MassTheory.BlockMeasureBindingFormArchimedean.BindingFormEqZeroOfEntangledSuppEmpty

/-!
# `BlockMeasureBindingFormArchimedean`, step 2 of 3: `bindingForm_self_eq_zero`

Split from `QOU.Transcendental.MassTheory.BlockMeasureBindingFormArchimedean` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlockMeasureBindingFormArchimedean.lean`.

Archimedean step: T1 bindingForm_self_eq_zero
-/

namespace QOU.MassTheory.BlockMeasure
namespace FrobeniusPairingData
variable {A : Type*} [Ring A] {Λ : Type*} [Fintype Λ]
variable (D : FrobeniusPairingData ℝ A Λ)

/-- **Self-reference normalization (`qou-jfx8`).** Evaluating the logarithmic
binding form `D.bindingForm α a a` of any state `a` with non-vanishing trace
`D.trM a ≠ 0` against itself yields zero. -/
theorem bindingForm_self_eq_zero (α : ℝ) {a : A} (ha : D.trM a ≠ 0) :
    D.bindingForm α a a = 0 := by
  dsimp [bindingForm]
  rw [div_self ha, Real.log_one, mul_zero]

end FrobeniusPairingData

end QOU.MassTheory.BlockMeasure
