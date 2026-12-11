import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEq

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

theorem countable_of_le (hle : Γ' ≤ Γ) [Countable Γ] : Countable Γ' :=
  (Subgroup.inclusion_injective hle).countable

/-- A subgroup element acts as its image in `SL(2, ℂ)`, on points. -/
theorem sub_smul_eq (γ : Γ) (x : Fin 3 → ℝ) : γ • x = (γ : SL2C) • x := rfl

/-- Membership in a translate, read in `SL(2, ℂ)`. -/
theorem mem_sub_smul_set (γ : Γ) (D : Set (Fin 3 → ℝ)) (x : Fin 3 → ℝ) :
    x ∈ γ • D ↔ ((γ : SL2C)⁻¹ • x) ∈ D := by
  rw [mem_smul_set_iff_inv_smul_mem, sub_smul_eq]; rfl

/-- `a • (g • D) = (a g) • D`, with `a ∈ Γ'`, `g ∈ Γ`, read in `Γ`. -/
theorem smul_smul_set (hle : Γ' ≤ Γ) (a : Γ') (g : Γ) (D : Set (Fin 3 → ℝ)) :
    a • (g • D) = (Subgroup.inclusion hle a * g) • D := by
  ext x
  rw [mem_sub_smul_set, mem_sub_smul_set, mem_sub_smul_set]
  simp only [Subgroup.coe_mul, Subgroup.coe_inclusion, mul_inv_rev, mul_smul]

/-- **The union of the coset translates of a fundamental domain for `Γ` is a fundamental
domain for `Γ'`.** -/
theorem isFundamentalDomain_iUnion_cosetReps (hle : Γ' ≤ Γ) [Countable Γ]
    {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    {ι : Type*} [Finite ι] (g : ι → Γ)
    (hcos : ∀ γ : Γ, ∃! i, (γ : SL2C) * ((g i : SL2C))⁻¹ ∈ Γ') :
    IsFundamentalDomain Γ' (⋃ i, g i • D) hypVolume where
  nullMeasurableSet := NullMeasurableSet.iUnion fun i => hD.nullMeasurableSet_smul (g i)
  ae_covers := by
    filter_upwards [hD.ae_covers] with x ⟨γ, hγ⟩
    obtain ⟨i, hi, -⟩ := hcos γ⁻¹
    refine ⟨(⟨_, hi⟩ : Γ')⁻¹, mem_iUnion.2 ⟨i, ?_⟩⟩
    rw [mem_sub_smul_set, sub_smul_eq]
    simp only [InvMemClass.coe_inv, mul_inv_rev, inv_inv, smul_smul]
    rw [sub_smul_eq] at hγ
    convert hγ using 2
    group
  aedisjoint := by
    intro a b hab
    change AEDisjoint hypVolume (a • ⋃ i, g i • D) (b • ⋃ i, g i • D)
    rw [smul_set_iUnion, smul_set_iUnion, AEDisjoint.iUnion_left_iff]
    intro i
    rw [AEDisjoint.iUnion_right_iff]
    intro j
    rw [smul_smul_set hle, smul_smul_set hle]
    apply hD.aedisjoint
    intro hEq
    apply hab
    have hi : ((Subgroup.inclusion hle a * g i : Γ) : SL2C) * ((g i : SL2C))⁻¹ ∈ Γ' := by
      simpa using a.2
    have hj : ((Subgroup.inclusion hle a * g i : Γ) : SL2C) * ((g j : SL2C))⁻¹ ∈ Γ' := by
      rw [hEq]; simpa using b.2
    have hij : i = j := (hcos _).unique hi hj
    subst hij
    have := congrArg (fun γ : Γ => γ * (g i)⁻¹) hEq
    simp only [mul_inv_cancel_right] at this
    exact Subgroup.inclusion_injective hle this

/-- **Volume of a finite-index subgroup.** `Vol(H³/Γ') = d · Vol(H³/Γ)` for `d` right-coset
representatives. -/
theorem quotientVolume_of_le (hle : Γ' ≤ Γ) [Countable Γ]
    {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    {ι : Type*} [Fintype ι] (g : ι → Γ)
    (hcos : ∀ γ : Γ, ∃! i, (γ : SL2C) * ((g i : SL2C))⁻¹ ∈ Γ') :
    quotientVolume Γ' = (Fintype.card ι : ENNReal) * quotientVolume Γ := by
  haveI := countable_of_le hle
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
