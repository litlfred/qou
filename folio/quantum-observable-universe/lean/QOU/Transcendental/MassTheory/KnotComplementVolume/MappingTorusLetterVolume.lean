import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterGroups
import QOU.Transcendental.MassTheory.KnotComplementVolume.MappingTorusLetterCoverVolume

/-!
# `Vol(M_V) = 2 · Vol(4₁)` for the explicit group of `M_V`

**Theorem (`quotientVolume_ΓVℂ`).** For the explicit lift `ΓVℂ ≤ SL(2, ℂ)` of `π₁(M_V)`
(`MappingTorusLetterGroups`),

    Vol(H³/ΓVℂ) = 2 · VOL_4_1 = 4 Cl₂(π/3),

assuming only fundamental domains for Riley's `4₁` group (`FigureEightFundamentalDomain`) and
for `ΓVℂ` (`MappingTorusLetterFundamentalDomain`). Both are instances of Poincaré's polyhedron
theorem; neither is formalized.

**Proof.** The cover data is that of `QOU.Core.RileyFigureEightCover`, exact over `ℤ[ω]`
(basis-free, norm-one split quaternions), carried into `SL(2, ℂ)` by `φC`: `Γ₀` has index `4` in Riley's group (congruence mod `1 − ω`), `τ` normalizes
`Γ₀` (Schreier's lemma), `τ² ∈ −Γ₀`, `±τ ∉ Γ₁` (the image of
`Γ₁` in `SL(2, ℤ[ω]/4)` has `320` elements and misses `±τ`), and the sign twist
`Γ₀' = ±Γ₀ ∩ Γ₁(1 − ω)` has index `2` in `ΓV`. These give the `MappingTorusLetterCover`
instance, and `quotientVolume_mappingTorusLetter` gives the volume.

**What is not proved.** That `H³/ΓVℂ` is `m203 = M_V`: `ΓVℂ` is torsion-free (it lies in
`Γ₁(1 − ω)`, so contains no `-1`, and an elliptic element of `τΓ₀` would have a power squaring
to `-1`), `N` cannot swap its two cusps (shapes `2i/√3`, `2√3 i`), and among the census
manifolds of volume `4.0597…` with two cusps only `m203` has `N` as a double cover (SnapPy).
This is the reading "`ΓVℂ` is the group of `M_V`".

Archimedean step: T3 quotientVolume_ΓVℂ

-- Ref: [thurston1978] Ch. 4, 6; [ratcliffe] §11.2
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory
open QOU.Core.RileyFigureEightCover QOU.Core.QuaternionPoincare
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

attribute [local instance] mobiusAction

/-- **Named hypothesis (no instance): `ΓVℂ` has a fundamental domain** (Poincaré's polyhedron
theorem for `m203`, as `FigureEightFundamentalDomain` is for `4₁`). -/
class MappingTorusLetterFundamentalDomain : Prop where
  exists_fd : ∃ D : Set (Fin 3 → ℝ), IsFundamentalDomain ΓVℂ D hypVolume

instance [hF : MappingTorusLetterFundamentalDomain] : MappingTorusLetterCover ΓVℂ := by
  obtain ⟨hφ, hn, hR⟩ := mappingTorusLetter_groups
  have hneg : ∀ {H L : Subgroup SQ}, (∀ g ∈ L, g ∈ H ∨ -g ∈ H) →
      ∀ g ∈ L.map φC, g ∈ H.map φC ∨ -g ∈ H.map φC := fun h g hg => by
    simpa [neg_one_mul] using QOU.Core.SignTwistCosets.map_or_mul φC hn
      (fun g hg => by simpa [neg_one_mul] using h g hg) g hg
  have hc₁ := QOU.Core.SignTwistCosets.existsUnique_map hφ (fun i => (g₁ i : SQ))
    (H := Γ₀) (L := Γ₁) (fun γ hγ => index_four ⟨γ, hγ⟩)
  have hc₂ := QOU.Core.SignTwistCosets.existsUnique_map hφ (fun i => (g₂ i : SQ))
    (H := Γ₀') (L := ΓV) (fun γ hγ => index_two ⟨γ, hγ⟩)
  refine ⟨?_, ?_⟩
  · -- `ΓVℂ` is the image of the countable group `SQ`.
    have hsub : (ΓVℂ : Set SL2C) ⊆ Set.range φC := by
      rintro _ ⟨a, -, rfl⟩; exact ⟨a, rfl⟩
    exact ((Set.countable_range φC).mono hsub).to_subtype
  · obtain ⟨D, hD⟩ := hF.exists_fd
    have hmem₁ : ∀ i, φC (g₁ i) ∈ rileyGroup₄₁ := fun i => by
      rw [hR]; exact Subgroup.mem_map_of_mem _ (g₁ i).2
    have hmem₂ : ∀ i, φC (g₂ i) ∈ ΓVℂ := fun i => Subgroup.mem_map_of_mem _ (g₂ i).2
    refine ⟨Γ₀ℂ, Γ₀'ℂ, D, hD, hR ▸ Subgroup.map_mono inf_le_left,
      Subgroup.map_mono Γ₀'_le_ΓV, hneg Γ₀'_pm, hneg Γ₀_pm', ?_,
      fun i => ⟨_, hmem₁ i⟩, fun i => ⟨_, hmem₂ i⟩, fun γ => hc₁ γ (hR ▸ γ.2),
      fun γ => hc₂ γ γ.2⟩
    rw [← hn]
    exact QOU.Core.SignTwistCosets.not_mem_map hφ neg_one_not_mem_Γ₀'

/-- **`Vol(H³/ΓVℂ) = 2 · Vol(4₁)`**, for the explicit group `ΓVℂ` of `M_V`. -/
theorem quotientVolume_ΓVℂ [FigureEightFundamentalDomain] [MappingTorusLetterFundamentalDomain] :
    quotientVolume ΓVℂ = 2 * ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 :=
  quotientVolume_mappingTorusLetter ΓVℂ

end QOU.Archimedean.KnotComplementVolume
