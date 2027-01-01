import Mathlib.Algebra.Lie.Basic
import QOU.Transcendental.MathlibExt.ExistsMaurerCartanForm.Normed

/-!
# A Lie algebra of elements of an algebra has a Maurer-Cartan form

Let `𝔤` be a real Lie algebra with an injective map to a finite-dimensional algebra that takes the
bracket to the commutator. Then there is a smooth form `ϑ` on a normed space `W ≃ 𝔤`, with values in
`W`, with `ϑ 0 = 1` and `dϑ(h, k) = -[ϑ h, ϑ k]` (`exists_maurerCartan_form`). It is the
logarithmic derivative of the exponential.

Archimedean step: T3 `MathlibExt.exists_maurerCartan_form`
-/

namespace MathlibExt

open scoped ContDiff

/-- **A Lie algebra of elements of an algebra has a Maurer-Cartan form.** -/
theorem exists_maurerCartan_form {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]
    [FiniteDimensional ℝ 𝔸] {𝔤 : Type*} [LieRing 𝔤] [LieAlgebra ℝ 𝔤] (i : 𝔤 →ₗ[ℝ] 𝔸)
    (hi : Function.Injective i) (br : ∀ a b, i ⁅a, b⁆ = i a * i b - i b * i a) :
    ∃ (W : Submodule ℝ 𝔸) (e : W ≃ₗ[ℝ] 𝔤) (ϑ : W → W →L[ℝ] W),
      ContDiff ℝ ∞ ϑ ∧ ϑ 0 = ContinuousLinearMap.id ℝ W ∧
        ∀ a h k, e (fderiv ℝ ϑ a h k - fderiv ℝ ϑ a k h) = -⁅e (ϑ a h), e (ϑ a k)⁆ := by
  let W := LinearMap.range i
  let e : W ≃ₗ[ℝ] 𝔤 := (LinearEquiv.ofInjective i hi).symm
  have he (a : W) : i (e a) = W.subtypeL a :=
    congrArg Subtype.val ((LinearEquiv.ofInjective i hi).apply_symm_apply a)
  obtain ⟨ϑ, h1, h2, -, h3⟩ := exists_maurerCartan_form_normed W.subtypeL Subtype.val_injective (by
    rintro ⟨_, a, rfl⟩ ⟨_, b, rfl⟩
    exact ⟨⟨_, ⁅a, b⁆, rfl⟩, br a b⟩)
  exact ⟨W, e, ϑ, h1, h2, fun a h k => hi (by
    rw [he, map_neg, br, he, he, h3])⟩

end MathlibExt
