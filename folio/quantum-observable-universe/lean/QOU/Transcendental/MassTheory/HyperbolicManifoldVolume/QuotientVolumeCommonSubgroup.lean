import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeFiniteIndex

/-!
# `HyperbolicManifoldVolume`: two groups with a common subgroup of index `4` and `2`

**Theorem (`quotientVolume_ratio_of_common_subgroup`).** If `Γ₀` has index `4` in `Γ₁` and
index `2` in `Γ₂` (given by right-coset representatives) and both `Γ₁`, `Γ₂` have fundamental
domains, then `Vol(H³/Γ₂) = 2 · Vol(H³/Γ₁)`.

**Proof.** By `quotientVolume_of_le` twice, `4 · Vol(H³/Γ₁) = Vol(H³/Γ₀) = 2 · Vol(H³/Γ₂)`;
cancel the finite nonzero factor `2` in `ℝ≥0∞`. This is the cover argument behind the factor
`a = 2` of the proton pin (`N → S³∖4₁` of degree `4`, `N → M_V` of degree `2`).

Split into its own module so each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e).

Archimedean step: T3 quotientVolume_ratio_of_common_subgroup
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius

attribute [local instance] mobiusAction

/-- **The cover argument.** A common subgroup of index `4` in `Γ₁` and index `2` in `Γ₂`
forces `Vol(H³/Γ₂) = 2 · Vol(H³/Γ₁)`. -/
theorem quotientVolume_ratio_of_common_subgroup {Γ₀ Γ₁ Γ₂ : Subgroup SL2C}
    [Countable Γ₁] [Countable Γ₂] (h₁ : Γ₀ ≤ Γ₁) (h₂ : Γ₀ ≤ Γ₂)
    {D₁ D₂ : Set (Fin 3 → ℝ)} (hD₁ : IsFundamentalDomain Γ₁ D₁ hypVolume)
    (hD₂ : IsFundamentalDomain Γ₂ D₂ hypVolume)
    (g₁ : Fin 4 → Γ₁) (hc₁ : ∀ γ : Γ₁, ∃! i, (γ : SL2C) * ((g₁ i : SL2C))⁻¹ ∈ Γ₀)
    (g₂ : Fin 2 → Γ₂) (hc₂ : ∀ γ : Γ₂, ∃! i, (γ : SL2C) * ((g₂ i : SL2C))⁻¹ ∈ Γ₀) :
    quotientVolume Γ₂ = 2 * quotientVolume Γ₁ := by
  have e₁ := quotientVolume_of_le h₁ hD₁ g₁ hc₁
  have e₂ := quotientVolume_of_le h₂ hD₂ g₂ hc₂
  simp only [Fintype.card_fin, Nat.cast_ofNat] at e₁ e₂
  rw [e₁] at e₂
  have : (2 : ENNReal) * quotientVolume Γ₂ = 2 * (2 * quotientVolume Γ₁) := by
    rw [← e₂, ← mul_assoc]; norm_num
  exact (ENNReal.mul_right_inj two_ne_zero ENNReal.ofNat_ne_top).mp this

end QOU.Archimedean.HyperbolicManifoldVolume
