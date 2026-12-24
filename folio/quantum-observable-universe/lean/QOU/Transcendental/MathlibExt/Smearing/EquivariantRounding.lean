/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Topology.MetricSpace.IsometricSMul
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

/-!
# Rounding the points of a cocompact cover to the group

Archimedean step: T3 exists_equivariant_map

Let `Γ` act freely by isometries on `Y` with compact quotient `p : Y → M`, `p` locally injective. Then there is a
`Γ`-equivariant map `κ : Y → Γ` with Borel level sets such that every `y` is at bounded distance from `κ y • x₀`.

**Why.** Finitely many small balls `B₀, …, B_m`, on each of which `p` is injective, have images that cover `M`. For a
point `y` take the first ball that meets its orbit. It contains exactly one point `h⁻¹ y` of the orbit, and `κ y = h`.
This rule is equivariant, and the set where `κ = h` is made of finitely many open and closed sets.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open Metric Set

variable {Γ Y M : Type*} [Group Γ] [MetricSpace Y] [MulAction Γ Y]
  [IsIsometricSMul Γ Y] [TopologicalSpace M] {p : Y → M}

/-- **An equivariant map to the group, at bounded distance from an orbit.** -/
theorem exists_equivariant_map [CompactSpace M] [Nonempty Y] (hpo : IsOpenMap p)
    (hsurj : Function.Surjective p) (hinj : ∀ y, ∃ r > 0, InjOn p (ball y r))
    (hp : ∀ y y', p y = p y' ↔ ∃ h : Γ, h • y = y')
    (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1) [MeasurableSpace Y] [BorelSpace Y] :
    ∃ κ : Y → Γ, (∀ (h : Γ) y, κ (h • y) = h * κ y) ∧ (∀ h, MeasurableSet {y | κ y = h}) ∧
      ∀ x₀ : Y, ∃ C, ∀ y, dist y (κ y • x₀) ≤ C := by
  choose r hr hi using hinj
  -- finitely many balls whose images cover `M`
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun y : Y => p '' ball y (r y))
    (fun y => hpo _ isOpen_ball) fun m _ => by
      obtain ⟨y, rfl⟩ := hsurj m
      exact mem_iUnion.2 ⟨y, y, mem_ball_self (hr y), rfl⟩
  let c : Fin t.card → Y := fun i => t.equivFin.symm i
  let B : Fin t.card → Set Y := fun i => ball (c i) (r (c i))
  have hcov : ∀ y, ∃ i, ∃ h : Γ, h⁻¹ • y ∈ B i := by
    intro y
    obtain ⟨z, hz, w, hw, e⟩ := mem_iUnion₂.1 (ht (mem_univ (p y)))
    obtain ⟨h, rfl⟩ := (hp w y).1 e
    refine ⟨t.equivFin ⟨z, hz⟩, h, ?_⟩
    simpa [B, c] using hw
  -- the first ball that meets the orbit
  let Rel : Y → Γ → Prop := fun y h => ∃ i, h⁻¹ • y ∈ B i ∧ ∀ j < i, ∀ h' : Γ, h'⁻¹ • y ∉ B j
  have hex : ∀ y, ∃ h, Rel y h := by
    intro y
    obtain ⟨i, ⟨h, hh⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Fin t.card))
      {i | ∃ h : Γ, h⁻¹ • y ∈ B i} (hcov y)
    exact ⟨h, i, hh, fun j hj h' hm => hmin j ⟨h', hm⟩ hj⟩
  have huniq : ∀ y h h', Rel y h → Rel y h' → h = h' := by
    rintro y h h' ⟨i, hi1, hi2⟩ ⟨j, hj1, hj2⟩
    obtain rfl : i = j := le_antisymm (not_lt.1 fun hl => hi2 j hl h' hj1)
      (not_lt.1 fun hl => hj2 i hl h hi1)
    have e : h⁻¹ • y = h'⁻¹ • y := hi _ hi1 hj1
      ((hp _ _).2 ⟨h'⁻¹ * h, by rw [mul_smul, smul_inv_smul]⟩)
    have h1 : (h * h'⁻¹) • y = y := by rw [mul_smul, ← e, smul_inv_smul]
    exact mul_inv_eq_one.1 (hfree _ _ h1)
  have hequi : ∀ y h g, Rel y h → Rel (g • y) (g * h) := by
    rintro y h g ⟨i, hi1, hi2⟩
    refine ⟨i, by rwa [mul_inv_rev, mul_smul, inv_smul_smul], fun j hj h' hm => ?_⟩
    refine hi2 j hj (g⁻¹ * h') ?_
    rwa [mul_inv_rev, inv_inv, mul_smul]
  choose κ hκ using hex
  refine ⟨κ, fun h y => huniq _ _ _ (hκ _) (hequi _ _ _ (hκ y)), fun h => ?_, fun x₀ => ?_⟩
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
  · refine ⟨∑ i, (r (c i) + dist (c i) x₀), fun y => ?_⟩
    obtain ⟨i, h1, -⟩ := hκ y
    have h2 : dist y (κ y • x₀) = dist ((κ y)⁻¹ • y) x₀ := by
      rw [← dist_smul (κ y)⁻¹ y, inv_smul_smul]
    rw [h2]
    refine le_trans ?_ (Finset.single_le_sum (f := fun i => r (c i) + dist (c i) x₀)
      (fun j _ => add_nonneg (hr _).le dist_nonneg) (Finset.mem_univ i))
    exact (dist_triangle _ (c i) _).trans (add_le_add_right (mem_ball.1 h1).le _)

end MathlibExt.Smearing
