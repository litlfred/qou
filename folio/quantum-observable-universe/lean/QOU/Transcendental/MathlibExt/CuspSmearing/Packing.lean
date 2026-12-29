import Mathlib.MeasureTheory.Group.Measure
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.Tactic.Group

/-!
# Disjoint translates in a quotient of finite measure

Let a countable group `Γ` act on a topological group `G` with a left invariant measure, by left multiplication
through `φ : Γ →* G`, and let a set `F` of finite measure meet every orbit. Let `T` be a set of elements `g` such that
the open set `g V` embeds in the quotient. Then finitely many of the sets `g V` meet all the others in the quotient.

**Why.** The saturations of disjoint sets `g V` each fill at least the measure of `V` in `F`. So a family of `g ∈ T`
with disjoint saturations has at most `μ F / μ V` elements. A largest family has the required property.

Archimedean step: T3 exists_finset_forall_mul_mem
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open MeasureTheory Set

/-- **Finitely many translates meet all the others.** -/
theorem exists_finset_forall_mul_mem {G Γ : Type*} [Group G] [TopologicalSpace G] [ContinuousMul G]
    [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsMulLeftInvariant] [Group Γ] [Countable Γ]
    (φ : Γ →* G) {V F T : Set G} (hV : IsOpen V) (hV0 : μ V ≠ 0) (hF : MeasurableSet F) (hFt : μ F ≠ ⊤)
    (hcov : ∀ x, ∃ γ, φ γ * x ∈ F)
    (hinj : ∀ g ∈ T, ∀ γ, ∀ v ∈ V, ∀ v' ∈ V, φ γ * g * v = g * v' → γ = 1) :
    ∃ s : Finset G, ∀ g ∈ T, ∃ γ, ∃ h ∈ s, ∃ v ∈ V, ∃ v' ∈ V, φ γ * g * v = h * v' := by
  by_contra! H
  let D : G → Set G := fun g => ⋃ γ : Γ, {x | (φ γ * g)⁻¹ * x ∈ V}
  have hDo : ∀ g, IsOpen (D g) := fun g => isOpen_iUnion fun γ => hV.preimage (continuous_const_mul _)
  have hDmem : ∀ {g x}, x ∈ D g → ∃ γ, ∃ v ∈ V, x = φ γ * g * v := fun {g x} hx => by
    obtain ⟨γ, hγ⟩ := mem_iUnion.1 hx
    exact ⟨γ, _, hγ, (mul_inv_cancel_left _ _).symm⟩
  have hle : ∀ g ∈ T, μ V ≤ μ (D g ∩ F) := fun g hg => by
    let A : Γ → Set G := fun γ => {x | (φ γ * g)⁻¹ * x ∈ V} ∩ F
    have hA : ∀ γ, MeasurableSet (A γ) := fun γ =>
      (hV.preimage (continuous_const_mul _)).measurableSet.inter hF
    have hd : Pairwise (Function.onFun Disjoint A) := fun γ γ' hne => by
      refine Set.disjoint_left.2 fun x hx hx' => hne ?_
      have := hinj g hg (γ'⁻¹ * γ) _ hx.1 _ hx'.1 (by rw [map_mul, map_inv]; group)
      exact (inv_mul_eq_one.1 this).symm
    calc μ V ≤ μ (⋃ γ, (fun x => φ γ * g * x) ⁻¹' A γ) := measure_mono fun v hv => by
          obtain ⟨γ, hγ⟩ := hcov (g * v)
          refine mem_iUnion.2 ⟨γ, ?_, ?_⟩
          · show (φ γ * g)⁻¹ * (φ γ * g * v) ∈ V
            rwa [inv_mul_cancel_left]
          · show φ γ * g * v ∈ F
            rwa [mul_assoc]
      _ ≤ ∑' γ, μ ((fun x => φ γ * g * x) ⁻¹' A γ) := measure_iUnion_le _
      _ = ∑' γ, μ (A γ) := by simp only [measure_preimage_mul]
      _ = μ (⋃ γ, A γ) := (measure_iUnion hd hA).symm
      _ ≤ μ (D g ∩ F) := measure_mono (iUnion_subset fun γ x hx => ⟨mem_iUnion.2 ⟨γ, hx.1⟩, hx.2⟩)
  obtain ⟨v₀, hv₀⟩ : V.Nonempty := nonempty_of_measure_ne_zero hV0
  have hfam : ∀ n : ℕ, ∃ s : Finset G, ↑s ⊆ T ∧ s.card = n ∧ (s : Set G).PairwiseDisjoint D := fun n => by
    induction n with
    | zero => exact ⟨∅, by simp, rfl, by simp⟩
    | succ n ih =>
      obtain ⟨s, hs, hn, hp⟩ := ih
      obtain ⟨g, hg, hne⟩ := H s
      have hgs : g ∉ s := fun h => hne 1 g h v₀ hv₀ v₀ hv₀ (by rw [map_one, one_mul])
      refine ⟨Finset.cons g s hgs, ?_, by rw [Finset.card_cons, hn], ?_⟩
      · rw [Finset.coe_cons]; exact insert_subset hg hs
      · rw [Finset.coe_cons]
        refine hp.insert fun h hh _ => Set.disjoint_left.2 fun x hx hx' => ?_
        obtain ⟨γ, v, hv, e⟩ := hDmem hx
        obtain ⟨γ', v', hv', e'⟩ := hDmem hx'
        refine hne (γ'⁻¹ * γ) h hh v hv v' hv' ?_
        rw [map_mul, map_inv, mul_assoc, mul_assoc, ← mul_assoc (φ γ), ← e, e']; group
  obtain ⟨n, hn⟩ := ENNReal.exists_nat_mul_gt hV0 hFt
  obtain ⟨s, hs, hc, hp⟩ := hfam n
  refine absurd hn (not_lt.2 ?_)
  calc (n : ENNReal) * μ V = ∑ _g ∈ s, μ V := by rw [Finset.sum_const, hc, nsmul_eq_mul]
    _ ≤ ∑ g ∈ s, μ (D g ∩ F) := Finset.sum_le_sum fun g hg => hle g (hs hg)
    _ = μ (⋃ g ∈ s, D g ∩ F) := (measure_biUnion_finset (fun g hg g' hg' hne =>
        (hp hg hg' hne).mono inter_subset_left inter_subset_left) fun g _ => (hDo g).measurableSet.inter hF).symm
    _ ≤ μ F := measure_mono (iUnion₂_subset fun g _ => inter_subset_right)

end MathlibExt.CuspChains
