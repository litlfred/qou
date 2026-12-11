import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEq

/-!
# `HyperbolicManifoldVolume`: a fundamental domain for a finite-index subgroup

**Theorem (`isFundamentalDomain_iUnion_cosetReps`).** Let `Γ' ≤ Γ` be subgroups of
`SL(2, ℂ)`, `Γ` countable, `D` a fundamental domain for `Γ`, and `g₁, …, g_d ∈ Γ`
representatives of the right cosets `Γ' gᵢ` (every `γ ∈ Γ` has exactly one `i` with
`γ gᵢ⁻¹ ∈ Γ'`). Then `⋃ᵢ gᵢ D` is a fundamental domain for `Γ'`.

**Proof.** *Cover:* for almost every `x` some `γ ∈ Γ` has `γ x ∈ D`; write `γ⁻¹ = γ' gᵢ` with
`γ' ∈ Γ'`; then `γ'⁻¹ x = gᵢ γ x ∈ gᵢ D`. *Disjoint:* `a D' ∩ b D'` is the union of
`(a gᵢ) D ∩ (b gⱼ) D`; if `a gᵢ = b gⱼ` then `i = j` by uniqueness of the coset and `a = b`;
otherwise the two translates are a.e. disjoint because `D` is a fundamental domain for `Γ`.

Split from `QuotientVolumeFiniteIndex` so each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`, `qou-lean-rules` §7e).

Archimedean step: T3 isFundamentalDomain_iUnion_cosetReps

-- Ref: [ratcliffe] §6.6 (fundamental domains)
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius

attribute [local instance] mobiusAction

variable {Γ Γ' : Subgroup SL2C}

/-- **The union of the coset translates of a fundamental domain for `Γ` is a fundamental
domain for `Γ'`.** -/
theorem isFundamentalDomain_iUnion_cosetReps (hle : Γ' ≤ Γ) [Countable Γ]
    {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    {ι : Type*} [Finite ι] (g : ι → Γ)
    (hcos : ∀ γ : Γ, ∃! i, (γ : SL2C) * ((g i : SL2C))⁻¹ ∈ Γ') :
    IsFundamentalDomain Γ' (⋃ i, g i • D) hypVolume := by
  -- a subgroup element acts as its image in `SL(2, ℂ)`
  have sub_smul_eq : ∀ {H : Subgroup SL2C} (γ : H) (x : Fin 3 → ℝ), γ • x = (γ : SL2C) • x :=
    fun _ _ => rfl
  have mem_sub_smul_set : ∀ {H : Subgroup SL2C} (γ : H) (E : Set (Fin 3 → ℝ)) (x : Fin 3 → ℝ),
      x ∈ γ • E ↔ ((γ : SL2C)⁻¹ • x) ∈ E := fun γ E x => by
    rw [mem_smul_set_iff_inv_smul_mem]; rfl
  -- `a • (g • D) = (a g) • D`, read in `Γ`
  have smul_smul_set : ∀ (a : Γ') (g : Γ) (E : Set (Fin 3 → ℝ)),
      a • (g • E) = (Subgroup.inclusion hle a * g) • E := fun a g E => by
    ext x
    rw [mem_sub_smul_set, mem_sub_smul_set, mem_sub_smul_set]
    simp only [Subgroup.coe_mul, Subgroup.coe_inclusion, mul_inv_rev, mul_smul]
  refine ⟨NullMeasurableSet.iUnion fun i => hD.nullMeasurableSet_smul (g i), ?_, ?_⟩
  · filter_upwards [hD.ae_covers] with x ⟨γ, hγ⟩
    obtain ⟨i, hi, -⟩ := hcos γ⁻¹
    refine ⟨(⟨_, hi⟩ : Γ')⁻¹, mem_iUnion.2 ⟨i, ?_⟩⟩
    rw [mem_sub_smul_set, sub_smul_eq]
    simp only [InvMemClass.coe_inv, mul_inv_rev, inv_inv, smul_smul]
    rw [sub_smul_eq] at hγ
    convert hγ using 2
    group
  · intro a b hab
    change AEDisjoint hypVolume (a • ⋃ i, g i • D) (b • ⋃ i, g i • D)
    rw [smul_set_iUnion, smul_set_iUnion, AEDisjoint.iUnion_left_iff]
    intro i
    rw [AEDisjoint.iUnion_right_iff]
    intro j
    rw [smul_smul_set, smul_smul_set]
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

end QOU.Archimedean.HyperbolicManifoldVolume
