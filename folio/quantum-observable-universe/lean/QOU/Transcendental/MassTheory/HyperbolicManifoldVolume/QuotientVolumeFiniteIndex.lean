import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.IsFundamentalDomainCosetReps

/-!
# `HyperbolicManifoldVolume`: volume is multiplicative in the index of a subgroup

**Theorem (`quotientVolume_of_le`).** Let `Γ' ≤ Γ` be subgroups of `SL(2, ℂ)`, `Γ` countable,
and let `D` be a fundamental domain for `Γ`. If `g₁, …, g_d ∈ Γ` are representatives of the
right cosets `Γ' gᵢ` (every `γ ∈ Γ` has exactly one `i` with `γ gᵢ⁻¹ ∈ Γ'`), then
`D' = ⋃ᵢ gᵢ D` is a fundamental domain for `Γ'` (`isFundamentalDomain_iUnion_cosetReps`),
and so

    Vol(H³/Γ') = d · Vol(H³/Γ).

Geometrically: `H³/Γ' → H³/Γ` is a `d`-sheeted cover, and a cover multiplies volume by its
degree. Here it is proved for the definition `quotientVolume` (Mathlib's covolume), with no
appeal to Riemannian geometry: the translates `gᵢ D` tile `D'` up to null sets, and each has
the volume of `D` because `SL(2, ℂ)` preserves `hypVolume`.

**Proof.** *Cover:* for almost every `x` some `γ ∈ Γ` has `γ x ∈ D`; write `γ⁻¹ = γ' gᵢ` with
`γ' ∈ Γ'`; then `γ'⁻¹ x = gᵢ γ x ∈ gᵢ D`. *Disjoint:* `a D' ∩ b D'` is the union of
`(a gᵢ) D ∩ (b gⱼ) D`; if `a gᵢ = b gⱼ` then `i = j` by uniqueness of the coset and `a = b`;
otherwise the two translates are a.e. disjoint because `D` is a fundamental domain for `Γ`.
*Volume:* the `gᵢ` are distinct, so `D'` is an a.e. disjoint union of `d` translates of `D`.

Archimedean (Lebesgue measure on `ℝ³`, fundamental domains), §7c/§7e: one step.

Archimedean step: T3 quotientVolume_of_le

No `sorry`, no axiom, no empirical input.

-- Ref: [ratcliffe] §6.6 (fundamental domains), Thm 6.6.? (index formula for covolumes)
-- Ref: [thurston1978] Ch. 6 (volume of a finite cover)
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius

attribute [local instance] mobiusAction

variable {Γ Γ' : Subgroup SL2C}

/-- **Volume of a finite-index subgroup.** `Vol(H³/Γ') = d · Vol(H³/Γ)` for `d` right-coset
representatives. -/
theorem quotientVolume_of_le (hle : Γ' ≤ Γ) [Countable Γ]
    {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    {ι : Type*} [Fintype ι] (g : ι → Γ)
    (hcos : ∀ γ : Γ, ∃! i, (γ : SL2C) * ((g i : SL2C))⁻¹ ∈ Γ') :
    quotientVolume Γ' = (Fintype.card ι : ENNReal) * quotientVolume Γ := by
  haveI : Countable Γ' := (Subgroup.inclusion_injective hle).countable
  have hD' := isFundamentalDomain_iUnion_cosetReps hle hD g hcos
  rw [quotientVolume_eq Γ' hD', quotientVolume_eq Γ hD]
  have hinj : Function.Injective g := by
    intro i j hij
    have hi : ((g i : Γ) : SL2C) * ((g i : SL2C))⁻¹ ∈ Γ' := by simp [Γ'.one_mem]
    have hj : ((g i : Γ) : SL2C) * ((g j : SL2C))⁻¹ ∈ Γ' := by rw [hij]; simp [Γ'.one_mem]
    exact (hcos _).unique hi hj
  have hdisj : Pairwise (Function.onFun (AEDisjoint hypVolume) fun i => g i • D) :=
    fun i j hij => hD.aedisjoint (hinj.ne hij)
  rw [measure_iUnion₀ hdisj (fun i => hD.nullMeasurableSet_smul (g i)), tsum_fintype]
  simp only [measure_smul, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]

end QOU.Archimedean.HyperbolicManifoldVolume
