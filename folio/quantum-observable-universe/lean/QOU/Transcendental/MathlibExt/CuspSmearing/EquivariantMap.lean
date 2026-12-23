/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# Equivariant maps to a group acting freely

Let `Γ` act freely by isometries on a proper metric space `Y`, and let `p` be a locally injective map
whose fibres are the orbits. Then there is a `Γ`-equivariant map `κ : Y → Γ` with Borel level sets such
that on every compact set `y` is at bounded distance from `κ y • x₀`. The quotient need not be compact;
the compact case is `MathlibExt.Smearing.exists_equivariant_map`.

**Why.** Countably many balls `B₀, B₁, …`, on each of which `p` is injective, cover `Y`. For a point `y`
take the first ball that meets its orbit. It contains exactly one point `h⁻¹ y` of the orbit, and
`κ y = h`. On a compact set only finitely many balls are needed.

Archimedean step: T3 exists_equivariant_map
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Metric Set

/-- **An equivariant map to the group, at bounded distance from an orbit on compact sets.** -/
theorem exists_equivariant_map {Γ Y M : Type*} [Group Γ] [MetricSpace Y] [ProperSpace Y]
    [MulAction Γ Y] [IsIsometricSMul Γ Y] {p : Y → M} [Nonempty Y]
    (hinj : ∀ y, ∃ r > 0, InjOn p (ball y r)) (hp : ∀ (h : Γ) y, p (h • y) = p y)
    (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1) [MeasurableSpace Y] [BorelSpace Y] :
    ∃ κ : Y → Γ, (∀ (h : Γ) y, κ (h • y) = h * κ y) ∧ (∀ h, MeasurableSet {y | κ y = h}) ∧
      ∀ A : Set Y, IsCompact A → ∀ x₀ : Y, ∃ C, ∀ y ∈ A, dist y (κ y • x₀) ≤ C := by
  choose r hr hi using hinj
  obtain ⟨t, htc, ht⟩ := TopologicalSpace.countable_cover_nhds fun y : Y => ball_mem_nhds y (hr y)
  have htn : t.Nonempty := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    obtain ⟨z, hz, -⟩ := mem_iUnion₂.1 (ht.ge (mem_univ y))
    exact ⟨z, hz⟩
  obtain ⟨c, rfl⟩ := htc.exists_eq_range htn
  let B : ℕ → Set Y := fun i => ball (c i) (r (c i))
  have hB : ∀ y, ∃ i, y ∈ B i := fun y => by
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := mem_iUnion₂.1 (ht.ge (mem_univ y))
    exact ⟨i, h⟩
  let Rel : Y → Γ → Prop := fun y h => ∃ i, h⁻¹ • y ∈ B i ∧ ∀ j < i, ∀ h' : Γ, h'⁻¹ • y ∉ B j
  have hex : ∀ y, ∃ h, Rel y h := by
    intro y
    obtain ⟨i, ⟨h, hh⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := ℕ))
      {i | ∃ h : Γ, h⁻¹ • y ∈ B i} ((hB y).imp fun i hi => ⟨1, by simpa using hi⟩)
    exact ⟨h, i, hh, fun j hj h' hm => hmin j ⟨h', hm⟩ hj⟩
  have huniq : ∀ y h h', Rel y h → Rel y h' → h = h' := by
    rintro y h h' ⟨i, hi1, hi2⟩ ⟨j, hj1, hj2⟩
    obtain rfl : i = j := le_antisymm (not_lt.1 fun hl => hi2 j hl h' hj1)
      (not_lt.1 fun hl => hj2 i hl h hi1)
    have e : h⁻¹ • y = h'⁻¹ • y := hi _ hi1 hj1 ((hp _ _).trans (hp _ _).symm)
    have h1 : (h * h'⁻¹) • y = y := by rw [mul_smul, ← e, smul_inv_smul]
    exact mul_inv_eq_one.1 (hfree _ _ h1)
  have hequi : ∀ y h g, Rel y h → Rel (g • y) (g * h) := by
    rintro y h g ⟨i, hi1, hi2⟩
    refine ⟨i, by rwa [mul_inv_rev, mul_smul, inv_smul_smul], fun j hj h' hm => ?_⟩
    refine hi2 j hj (g⁻¹ * h') ?_
    rwa [mul_inv_rev, inv_inv, mul_smul]
  choose κ hκ using hex
  refine ⟨κ, fun h y => huniq _ _ _ (hκ _) (hequi _ _ _ (hκ y)), fun h => ?_,
    fun A hA x₀ => ?_⟩
  · have e : {y | κ y = h} = ⋃ i, ((h⁻¹ • ·) ⁻¹' B i) ∩ ⋂ j, ⋂ (_ : j < i),
        (⋃ h' : Γ, (h'⁻¹ • ·) ⁻¹' B j)ᶜ := by
      ext y
      have : κ y = h ↔ Rel y h := ⟨fun e => e ▸ hκ y, huniq _ _ _ (hκ y)⟩
      simp only [mem_setOf_eq, this, Rel, mem_iUnion, mem_inter_iff, mem_preimage, mem_iInter,
        mem_compl_iff, not_exists]
    rw [e]
    have ho : ∀ (g : Γ) i, IsOpen ((g⁻¹ • · : Y → Y) ⁻¹' B i) := fun g i =>
      isOpen_ball.preimage (isometry_smul Y g⁻¹).continuous
    exact MeasurableSet.iUnion fun i => (ho h i).measurableSet.inter <| MeasurableSet.iInter fun j =>
      MeasurableSet.iInter fun _ => (isOpen_iUnion fun g => ho g j).measurableSet.compl
  · obtain ⟨s, hs⟩ := hA.elim_finite_subcover B (fun _ => isOpen_ball) fun y _ => mem_iUnion.2 (hB y)
    obtain ⟨N, hN⟩ := s.exists_nat_subset_range
    refine ⟨∑ i ∈ Finset.range N, (r (c i) + dist (c i) x₀), fun y hy => ?_⟩
    obtain ⟨i, h1, h3⟩ := hκ y
    have hiN : i ∈ Finset.range N := by
      obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.1 (hs hy)
      refine Finset.mem_range.2 (lt_of_le_of_lt (not_lt.1 fun hl => h3 j hl 1 ?_)
        (Finset.mem_range.1 (hN hj)))
      simpa using hyj
    have h2 : dist y (κ y • x₀) = dist ((κ y)⁻¹ • y) x₀ := by
      rw [← dist_smul (κ y)⁻¹ y, inv_smul_smul]
    rw [h2]
    refine le_trans ?_ (Finset.single_le_sum (f := fun i => r (c i) + dist (c i) x₀)
      (fun j _ => add_nonneg (hr _).le dist_nonneg) hiN)
    exact (dist_triangle _ (c i) _).trans (add_le_add_right (mem_ball.1 h1).le _)

end MathlibExt.CuspChains
