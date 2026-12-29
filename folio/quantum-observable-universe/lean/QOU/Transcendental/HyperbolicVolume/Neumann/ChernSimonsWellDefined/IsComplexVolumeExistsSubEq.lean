import QOU.Transcendental.HyperbolicVolume.Neumann.Link.FrameIndependence
import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEq

/-!
# `IsComplexVolume.exists_sub_eq`

The complex volume is defined modulo `π² i`.

Archimedean step: T1 IsComplexVolume.exists_sub_eq
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

variable {Γ : Subgroup SL2C} [Countable Γ]

/-- **The complex volume is defined modulo `π² i`.** -/
theorem IsComplexVolume.exists_sub_eq (hfree : ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, mobiusSMul γ p = p → γ = 1) (hvol : quotientVolume Γ ≠ ⊤)
    {V V' : ℂ} (h : IsComplexVolume Γ V) (h' : IsComplexVolume Γ V') : ∃ n : ℤ, V - V' = n * (Real.pi ^ 2 * Complex.I) := by
  obtain ⟨S, κ, D, hκ, hD, hf, hi, rfl⟩ := h
  obtain ⟨S', κ', D', hκ', hD', hf', -, rfl⟩ := h'
  exact (FrameField.exists_sub_eq hfree hκ hκ' hD hD' hf hf' (quotientVolume_eq Γ hf ▸ hvol) hi).2

end QOU.HyperbolicVolume.Neumann
