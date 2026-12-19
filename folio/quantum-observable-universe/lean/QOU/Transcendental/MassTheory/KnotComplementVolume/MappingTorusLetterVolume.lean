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

**Proof.** The cover data is the theorem `cover_data` of `QOU.Core.RileyFigureEightCover`,
exact over `ℤ[ω]`: `Γ₀` has index `4` in Riley's group (congruence mod `1 − ω`), `τ` normalizes
`Γ₀` (Schreier's lemma, `16` exact matrix identities), `τ² ∈ −Γ₀`, `±τ ∉ Γ₁` (the image of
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
  obtain ⟨hι, hR⟩ := mappingTorusLetter_groups
  obtain ⟨h₁, h₂, hpm', hpm, hneg, hc₁, hc₂⟩ := cover_data ιC hι
  refine ⟨?_, ?_⟩
  · -- `ΓVℂ ⊆ ±Γ₄₁ · φ(g₂ i)`: the image of `Γ₄₁ × Fin 2 × Bool`, and `Γ₄₁` is countable
    -- as the image of the finitely presented knot group.
    let F : rileyGroup₄₁ × Fin 2 × Bool → SL2C := fun x =>
      (if x.2.2 then -(x.1 : SL2C) else x.1) * φK ιC (g₂ x.2.1)
    have hsub : (ΓVℂ : Set SL2C) ⊆ Set.range F := by
      intro γ hγ
      obtain ⟨i, hi, -⟩ := hc₂ γ hγ
      rcases hpm' _ hi with h | h
      · exact ⟨(⟨_, hR ▸ h₁ h⟩, i, false), by simp [F]⟩
      · exact ⟨(⟨_, hR ▸ h₁ h⟩, i, true), by simp [F]⟩
    exact ((Set.countable_range F).mono hsub).to_subtype
  · obtain ⟨D, hD⟩ := hF.exists_fd
    have hmem₁ : ∀ i, φK ιC (g₁ i) ∈ rileyGroup₄₁ := fun i => by
      rw [hR]; exact Subgroup.mem_map_of_mem _ (g₁ i).2
    have hmem₂ : ∀ i, φK ιC (g₂ i) ∈ ΓVℂ := fun i => Subgroup.mem_map_of_mem _ (g₂ i).2
    refine ⟨Γ₀ℂ, Γ₀'ℂ, D, hD, hR ▸ h₁, h₂, hpm', hpm, hneg, fun i => ⟨_, hmem₁ i⟩,
      fun i => ⟨_, hmem₂ i⟩, fun γ => hc₁ γ (hR ▸ γ.2), fun γ => hc₂ γ γ.2⟩

/-- **`Vol(H³/ΓVℂ) = 2 · Vol(4₁)`**, for the explicit group `ΓVℂ` of `M_V`. -/
theorem quotientVolume_ΓVℂ [FigureEightFundamentalDomain] [MappingTorusLetterFundamentalDomain] :
    quotientVolume ΓVℂ = 2 * ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 :=
  quotientVolume_mappingTorusLetter ΓVℂ

end QOU.Archimedean.KnotComplementVolume
