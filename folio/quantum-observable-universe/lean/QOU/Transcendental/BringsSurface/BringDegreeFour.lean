/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannHurwitzHolomorphic.DegreeFourCover
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.BringFixedPoints
import QOU.Transcendental.MathlibExt.RiemannSurfaceQuotient.RiemannHurwitzQuotient
import BraidKnotOctonion.BringEulerEveryItem

set_option autoImplicit false

/-!
# A cover of degree four of the line by Bring's curve

`bring_degree_four`: let the group `{1, (0 1), (2 3), (0 1)(2 3)}` act on Bring's curve. The projection to the quotient is a holomorphic
map of degree `4` to a surface of genus `0`.

*Proof.* The permutations `(0 1)` and `(2 3)` have `6` fixed points each, so `∑ (|Stab p| - 1) ≥ 12`. The formula of Riemann and Hurwitz for
the quotient is `6 = 4 (2 g - 2) + ∑ (|Stab p| - 1)`, so `g = 0`. Outside a finite set the fibres have four points of multiplicity one, so
the degree is `4`. ∎

Archimedean step: T3 `bring_degree_four`
-/

namespace RiemannSurfaceField

open Set Topology Manifold ContDiff MulAction Equiv MathlibExt.RiemannHurwitzHolomorphic
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

theorem bring_degree_four (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) : ∃ (Y : CompactRiemannSurface) (π : X.X → Y.X)
    (F : X.X → X.X → Fin 5 → ℂ) (Φ : Perm (Fin 5) ≃* biholo X.X),
    genus Y = 0 ∧ MDifferentiable 𝓘(ℂ) 𝓘(ℂ) π ∧ (∀ y, ∑ᶠ x ∈ π ⁻¹' {y}, mult π x = 4) ∧ IsEmbedding F ∧
      (∀ τ p, ∃ a : ℂ, a ≠ 0 ∧ ∀ i, F (Φ τ • p) (Φ τ • p) (τ i) = a * F p p i) ∧
      ∀ x y, π x = π y ↔ ∃ τ ∈ QOU.BraidKnotOctonion.BringCover.four, x = Φ τ • y := by
  have hg : genus X = 4 := (QOU.BraidKnotOctonion.BringEuler.bring_surface_euler.2 X hX).1
  obtain ⟨F, Φ, _, hF, -, hΦ, -, hfix, -⟩ := bring_fixed_points X hX
  let G := QOU.BraidKnotOctonion.BringCover.four
  let e : G ≃* G.map Φ.toMonoidHom := G.equivMapOfInjective Φ.toMonoidHom Φ.injective
  have he : ∀ (π : G) (p : X.X), e π • p = Φ π • p := fun _ _ => rfl
  haveI : Finite (G.map Φ.toMonoidHom) := Finite.of_equiv G e.toEquiv
  have hG : Nat.card (G.map Φ.toMonoidHom) = 4 := by
    rw [← Nat.card_congr e.toEquiv]
    exact QOU.BraidKnotOctonion.BringCover.card_four
  obtain ⟨Y, q, T, h1, h2, h3, h4, h5⟩ := RiemannSurfaceQuotient.riemann_hurwitz_quotient X (G.map Φ.toMonoidHom)
  have hs : ∀ a b : Fin 5, a ≠ b → (fixedBy X.X (Φ (swap a b))).ncard = 6 := fun a b hab => by
    obtain ⟨-, -, b2, -⟩ := hfix (swap a b) ({2}, 10, 6, 2, 1) (by simp) (Perm.isSwap_iff_cycleType.1 ⟨a, b, hab, rfl⟩)
    exact b2
  let a : G := ⟨swap 0 1, QOU.BraidKnotOctonion.BringCover.mem_four.2 (by decide)⟩
  let b : G := ⟨swap 2 3, QOU.BraidKnotOctonion.BringCover.mem_four.2 (by decide)⟩
  have hab : a ≠ b := by decide
  have ha1 : a ≠ 1 := by decide
  have hb1 : b ≠ 1 := by decide
  -- the fixed points lie in `T`
  have hT : ∀ (g : G), g ≠ 1 → ∀ p, Φ g • p = p → p ∈ T := fun g hg p hp => by
    by_contra hn
    have h6 : e g ∈ stabilizer (G.map Φ.toMonoidHom) p := hp
    rw [h4 p hn, Subgroup.mem_bot] at h6
    exact hg ((map_eq_one_iff e e.injective).1 h6)
  have hcard : ∀ (s : Set (G.map Φ.toMonoidHom)) (p : X.X), (∀ x ∈ s, x • p = p) →
      s.ncard ≤ Nat.card (stabilizer (G.map Φ.toMonoidHom) p) :=
    fun s p hs => (Set.ncard_le_ncard (fun x hx => hs x hx) (Set.toFinite _)).trans_eq (Nat.card_coe_set_eq _).symm
  have hae : e a ≠ 1 := fun h => ha1 ((map_eq_one_iff e e.injective).1 h)
  have hbe : e b ≠ 1 := fun h => hb1 ((map_eq_one_iff e e.injective).1 h)
  have habe : e a ≠ e b := fun h => hab (e.injective h)
  have hst : ∀ p, (fixedBy X.X (Φ (a : Perm (Fin 5)))).indicator (fun _ => 1) p +
      (fixedBy X.X (Φ (b : Perm (Fin 5)))).indicator (fun _ => 1) p ≤ Nat.card (stabilizer (G.map Φ.toMonoidHom) p) - 1 := fun p => by
    by_cases h6 : p ∈ fixedBy X.X (Φ (a : Perm (Fin 5))) <;> by_cases h7 : p ∈ fixedBy X.X (Φ (b : Perm (Fin 5)))
    · rw [Set.indicator_of_mem h6, Set.indicator_of_mem h7]
      have := hcard {1, e a, e b} p (by rintro x (rfl | rfl | rfl); exacts [one_smul _ p, h6, h7])
      rw [Set.ncard_eq_three.2 ⟨1, e a, e b, hae.symm, hbe.symm, habe, rfl⟩] at this
      omega
    · rw [Set.indicator_of_mem h6, Set.indicator_of_notMem h7]
      have := hcard {1, e a} p (by rintro x (rfl | rfl); exacts [one_smul _ p, h6])
      rw [Set.ncard_pair hae.symm] at this
      omega
    · rw [Set.indicator_of_notMem h6, Set.indicator_of_mem h7]
      have := hcard {1, e b} p (by rintro x (rfl | rfl); exacts [one_smul _ p, h7])
      rw [Set.ncard_pair hbe.symm] at this
      omega
    · rw [Set.indicator_of_notMem h6, Set.indicator_of_notMem h7]
      exact Nat.zero_le _
  have hsum : ∀ g : G, g ≠ 1 →
      ∑ p ∈ T, (fixedBy X.X (Φ (g : Perm (Fin 5)))).indicator (fun _ => 1) p =
        (fixedBy X.X (Φ (g : Perm (Fin 5)))).ncard := fun g hg => by
    have hf : (fixedBy X.X (Φ (g : Perm (Fin 5)))).Finite := T.finite_toSet.subset fun p hp => hT g hg p hp
    have h6 := Finset.sum_indicator_subset (fun _ : X.X => 1) (s := hf.toFinset) (t := T) fun p hp =>
      hT g hg p ((Set.Finite.mem_toFinset hf).1 hp)
    rw [Set.Finite.coe_toFinset] at h6
    rw [h6, Set.ncard_eq_toFinset_card _ hf, Finset.card_eq_sum_ones]
  have h12 : 12 ≤ ∑ p ∈ T, (Nat.card (stabilizer (G.map Φ.toMonoidHom) p) - 1) := by
    refine le_trans ?_ (Finset.sum_le_sum fun p _ => hst p)
    rw [Finset.sum_add_distrib, hsum a ha1, hsum b hb1]
    exact (congrArg₂ (· + ·) (hs 0 1 (by decide)) (hs 2 3 (by decide))).ge
  have hY : genus Y = 0 := by
    rw [hG, hg] at h5
    push_cast at h5
    have : ((∑ p ∈ T, (Nat.card (stabilizer (G.map Φ.toMonoidHom) p) - 1) : ℕ) : ℤ) ≥ 12 := by exact_mod_cast h12
    push_cast at this
    omega
  haveI : Infinite X.X := by
    obtain ⟨x⟩ : Nonempty X.X := inferInstance
    refine Set.infinite_univ_iff.1 (Set.Infinite.mono (Set.subset_univ _) (Set.Infinite.image (chartAt ℂ x).symm.injOn ?_))
    exact infinite_of_mem_nhds _ ((chartAt ℂ x).open_target.mem_nhds (mem_chart_target ℂ x))
  have horb : ∀ x, q ⁻¹' {q x} = orbit (G.map Φ.toMonoidHom) x := fun x => Set.ext fun p => h3 p x
  have hof : ∀ x, (q ⁻¹' {q x}).Finite := fun x => by rw [horb]; exact Set.finite_range _
  have hne : ∃ x y, q x ≠ q y := by
    by_contra hc
    push_neg at hc
    obtain ⟨x⟩ : Nonempty X.X := inferInstance
    exact Set.infinite_univ ((hof x).subset fun y _ => hc y x)
  obtain ⟨d, -, h6, h7, h8, -⟩ := genus_formula h1 hne
  obtain ⟨x, hx⟩ : ∃ x, x ∉ ⋃ y ∈ (T : Set X.X) ∪ Function.support (fun x => mult q x - 1), q ⁻¹' {q y} := by
    by_contra hc
    push_neg at hc
    exact Set.infinite_univ (((T.finite_toSet.union h8).biUnion fun y _ => hof y).subset fun y _ => hc y)
  simp only [Set.mem_iUnion, not_exists] at hx
  have hx1 : ∀ p, q p = q x → p ∉ T ∧ mult q p = 1 := fun p hp => by
    refine ⟨fun h => hx p (Or.inl h) hp.symm, ?_⟩
    by_contra h9
    refine hx p (Or.inr ?_) hp.symm
    have := h7 p
    rw [Function.mem_support]
    omega
  have hd : d = 4 := by
    have h9 : ∑ᶠ p ∈ q ⁻¹' {q x}, mult q p = ∑ᶠ p ∈ q ⁻¹' {q x}, 1 := finsum_mem_congr rfl fun p hp => (hx1 p hp).2
    rw [← (h6 (q x)).2, h9, finsum_mem_eq_finite_toFinset_sum _ (hof x), ← Finset.card_eq_sum_ones,
      ← Set.ncard_eq_toFinset_card _ (hof x), horb, ← index_stabilizer,
      h4 x (hx1 x rfl).1, Subgroup.index_bot, hG]
  refine ⟨Y, q, F, Φ, hY, h1, fun y => (h6 y).2.trans hd, hF, hΦ, fun x y => (h3 x y).trans ⟨?_, ?_⟩⟩
  · rintro ⟨⟨_, τ, hτ, rfl⟩, h9⟩
    exact ⟨τ, hτ, h9.symm⟩
  · rintro ⟨τ, hτ, h9⟩
    exact ⟨e ⟨τ, hτ⟩, h9.symm⟩

end RiemannSurfaceField
