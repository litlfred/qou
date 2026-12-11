import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeFiniteIndex
import QOU.Transcendental.MassTheory.KnotComplementVolume.QuotientVolumeFigureEight

/-!
# The volume half of `Vol(M_V) = 2 · Vol(4₁)` (the factor `a = 2` of the proton pin)

Front H (Dec 4 2026) and review lead B3 (Dec 11 2026). `M_V` is the mapping torus of the
letter `V = σ₁σ₂⁻¹ ∈ B₃` with its braid axis drilled out (SnapPy `m203 = 6²₂`); `4₁ = cl(V²)`.
The algebraic half is on main: `QOU.MassTheory.MappingTorusLetterVolume` (PR 11608) proves
the gluing equations of the four-tetrahedron triangulation of `m203` with every shape `ζ₆`.
Carl's tap (Dec 4, "Yes, as a named reading") records `a = 2` as a theorem plus a named
reading; this file supplies the **volume** half of the theorem.

**Why the ratio is `2`.** Both manifolds are covered by one manifold `N` (the fibre is the
four-punctured torus `T² ∖ {2-torsion}`): `N → S³ ∖ 4₁` has degree `4` (the `×2` isogeny of
the fibre) and `N → M_V` has degree `2` (the hyperelliptic quotient). Volume multiplies by the
degree of a cover, so `4 · Vol(4₁) = Vol(N) = 2 · Vol(M_V)`.

**Proved here (no `sorry`, no empirical input).**
* `quotientVolume_ratio_of_common_subgroup`: for subgroups `Γ₀ ≤ Γ₁` of index `4` and
  `Γ₀ ≤ Γ₂` of index `2` of `SL(2, ℂ)` (each with right-coset representatives), with
  fundamental domains for `Γ₁` and `Γ₂`: `Vol(H³/Γ₂) = 2 · Vol(H³/Γ₁)`. This is the cover
  argument, made exact by `quotientVolume_of_le` (volume is multiplicative in the index).
* `quotientVolume_mappingTorusLetter`: under the named hypothesis class
  `MappingTorusLetterCover` (the cover data for Riley's `4₁` group and a group of `M_V`) and
  `FigureEightFundamentalDomain`: `Vol(M_V) = 2 · VOL_4_1 = 4 Cl₂(π/3)`.

**Named hypothesis, not proved.** `MappingTorusLetterCover` is a `Prop` class with **no
instance**: that specific Kleinian groups for `m203` and `4₁` share a subgroup of indices
`2` and `4` is the topology of the fibrations (checked in SnapPy to 60 digits, which is not
used here), and that `M_V` has a fundamental domain is Poincaré's polyhedron theorem, as for
`4₁`. The class asks for exactly the group-theoretic data the volume argument consumes.

Archimedean step: T3 quotientVolume_ratio_of_common_subgroup

-- Ref: [thurston1978] Ch. 4 (figure-eight complement), Ch. 6 (volume of covers)
-- Ref: [ratcliffe] §6.6, §11.2 (fundamental domains, Poincaré's theorem)
-/

namespace QOU.Archimedean.KnotComplementVolume

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius
open QOU.Archimedean.HyperbolicManifoldVolume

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

/-- **Named hypothesis (no instance): `ΓV` is a holonomy group of the letter mapping torus
`M_V = m203`, with a fundamental domain, sharing with Riley's `4₁` group a subgroup `Γ₀` of
index `4` in `rileyGroup₄₁` and index `2` in `ΓV`** (the covers `N → S³ ∖ 4₁`, degree `4`, and
`N → M_V`, degree `2`), given by right-coset representatives. -/
class MappingTorusLetterCover (ΓV : Subgroup SL2C) : Prop where
  countable : Countable ΓV
  cover : ∃ (Γ₀ : Subgroup SL2C) (D : Set (Fin 3 → ℝ))
    (_ : IsFundamentalDomain ΓV D hypVolume) (_ : Γ₀ ≤ rileyGroup₄₁) (_ : Γ₀ ≤ ΓV)
    (g₁ : Fin 4 → rileyGroup₄₁) (g₂ : Fin 2 → ΓV),
    (∀ γ : rileyGroup₄₁, ∃! i, (γ : SL2C) * ((g₁ i : SL2C))⁻¹ ∈ Γ₀) ∧
    (∀ γ : ΓV, ∃! i, (γ : SL2C) * ((g₂ i : SL2C))⁻¹ ∈ Γ₀)

/-- **`Vol(M_V) = 2 · Vol(4₁)`, conditional on the named cover data and the named
fundamental domain of `4₁`.** -/
theorem quotientVolume_mappingTorusLetter (ΓV : Subgroup SL2C)
    [hF : FigureEightFundamentalDomain] [hC : MappingTorusLetterCover ΓV] :
    quotientVolume ΓV = 2 * ENNReal.ofReal QOU.Knot.FigureEightVolume.VOL_4_1 := by
  haveI := hC.countable
  obtain ⟨Γ₀, D, hD, h₁, h₂, g₁, g₂, hc₁, hc₂⟩ := hC.cover
  rw [← quotientVolume_figureEight]
  exact quotientVolume_ratio_of_common_subgroup h₁ h₂ hF.isFundamentalDomain hD g₁ hc₁ g₂ hc₂

end QOU.Archimedean.KnotComplementVolume
