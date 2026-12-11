import QOU.Transcendental.MassTheory.HyperbolicManifoldVolume.QuotientVolumeEq

/-!
# `HyperbolicManifoldVolume`: a sign twist keeps fundamental domains

**Theorem (`isFundamentalDomain_of_sign_twist`).** Let `Γ, Γ' ≤ SL(2, ℂ)` have the same image
in `PSL(2, ℂ)`: every `g ∈ Γ'` has `g ∈ Γ` or `-g ∈ Γ`, and every `g ∈ Γ` has `g ∈ Γ'` or
`-g ∈ Γ'`. If `-1 ∉ Γ'`, then every fundamental domain for `Γ` is one for `Γ'`.

**Why it matters.** A lift of a Kleinian group to `SL(2, ℂ)` is fixed only up to a sign
character. The `SL(2, ℂ)` lift of `π₁(M_V)` restricts on the common cover `N` to a sign twist
of the subgroup of Riley's `4₁` group, not to that subgroup itself (`τ² = −w` with `w ∈ Γ₀`).
Volume does not see the sign, because `-I` acts trivially on `H³` (`neg_smul_eq`).

**Proof.** *Cover:* if `γ x ∈ D` with `γ ∈ Γ`, then `±γ ∈ Γ'` and `(±γ) x = γ x`.
*Disjoint:* for `a ≠ b` in `Γ'` pick `a₀ = ±a`, `b₀ = ±b` in `Γ`; they act as `a`, `b`. If
`a₀ = b₀` then `a b⁻¹ = -1 ∈ Γ'`, which is excluded; so `a₀ D` and `b₀ D` are a.e. disjoint.

Archimedean step: T3 isFundamentalDomain_of_sign_twist

-- Ref: [ratcliffe] §6.6 (fundamental domains); [culler1986] (lifting Kleinian groups to SL(2,ℂ))
-/

namespace QOU.Archimedean.HyperbolicManifoldVolume

open MeasureTheory Set
open scoped Pointwise
open QOU.Core.MobiusDivisionRing QOU.Core.QuaternionPoincare
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicMobius

attribute [local instance] mobiusAction

/-- **A fundamental domain survives a sign twist of the group.** -/
theorem isFundamentalDomain_of_sign_twist {Γ Γ' : Subgroup SL2C}
    (h' : ∀ g ∈ Γ', g ∈ Γ ∨ -g ∈ Γ) (h : ∀ g ∈ Γ, g ∈ Γ' ∨ -g ∈ Γ')
    (hneg : (-1 : SL2C) ∉ Γ') {D : Set (Fin 3 → ℝ)}
    (hD : IsFundamentalDomain Γ D hypVolume) : IsFundamentalDomain Γ' D hypVolume := by
  -- each element of `Γ'` acts like an element of `Γ`
  have rep : ∀ a : Γ', ∃ a₀ : Γ, ((a₀ : SL2C) = a ∨ (a₀ : SL2C) = -a) ∧
      ∀ x : Fin 3 → ℝ, (a₀ : SL2C) • x = (a : SL2C) • x := by
    intro a
    rcases h' a a.2 with ha | ha
    · exact ⟨⟨a, ha⟩, Or.inl rfl, fun _ => rfl⟩
    · exact ⟨⟨-a, ha⟩, Or.inr rfl, fun x => neg_smul_eq _ x⟩
  refine ⟨hD.nullMeasurableSet, ?_, ?_⟩
  · filter_upwards [hD.ae_covers] with x ⟨γ, hγ⟩
    rcases h γ γ.2 with hm | hm
    · exact ⟨⟨γ, hm⟩, hγ⟩
    · refine ⟨⟨-γ, hm⟩, ?_⟩
      show (-(γ : SL2C)) • x ∈ D
      rw [neg_smul_eq]; exact hγ
  · intro a b hab
    obtain ⟨a₀, ha₀, hsa⟩ := rep a
    obtain ⟨b₀, hb₀, hsb⟩ := rep b
    have hset : ∀ (c : Γ') (c₀ : Γ), (∀ x : Fin 3 → ℝ, (c₀ : SL2C) • x = (c : SL2C) • x) →
        c • D = c₀ • D := by
      intro c c₀ hc
      ext x
      rw [mem_smul_set, mem_smul_set]
      exact ⟨fun ⟨y, hy, e⟩ => ⟨y, hy, (hc y).trans e⟩,
        fun ⟨y, hy, e⟩ => ⟨y, hy, (hc y).symm.trans e⟩⟩
    show AEDisjoint hypVolume (a • D) (b • D)
    rw [hset a a₀ hsa, hset b b₀ hsb]
    apply hD.aedisjoint
    intro he
    have he' : (a₀ : SL2C) = b₀ := congrArg Subtype.val he
    apply hneg
    have hab' : (a : SL2C) ≠ b := fun e => hab (Subtype.ext e)
    rcases ha₀ with ha₀ | ha₀ <;> rcases hb₀ with hb₀ | hb₀
    · exact absurd (ha₀.symm.trans (he'.trans hb₀)) hab'
    · have : (a : SL2C) = -b := ha₀.symm.trans (he'.trans hb₀)
      have hm : (a : SL2C) * (b : SL2C)⁻¹ ∈ Γ' := Γ'.mul_mem a.2 (Γ'.inv_mem b.2)
      rwa [this, neg_mul, mul_inv_cancel] at hm
    · have : (a : SL2C) = -b := by
        rw [← neg_neg (a : SL2C), ← ha₀, he', hb₀]
      have hm : (a : SL2C) * (b : SL2C)⁻¹ ∈ Γ' := Γ'.mul_mem a.2 (Γ'.inv_mem b.2)
      rwa [this, neg_mul, mul_inv_cancel] at hm
    · have : (a : SL2C) = b := by
        rw [← neg_neg (a : SL2C), ← ha₀, he', hb₀, neg_neg]
      exact absurd this hab'

end QOU.Archimedean.HyperbolicManifoldVolume
