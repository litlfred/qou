/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CuspSmearing.EquivariantMap
import QOU.Transcendental.MathlibExt.CuspSmearing.LocallyFinite
import Mathlib.MeasureTheory.Constructions.BorelSpace.Real
import QOU.Transcendental.MathlibExt.Smearing.FiniteDisplacement

/-!
# Rounding points to cusps

Let `Γ` act freely by isometries on `Y`, with a system of disjoint horoballs that is cocompact outside
them (`Horo`). There is a `Γ`-equivariant Borel map `κ` from `Y` to the cusps that sends the horoball
of `c` to `c`, such that every `y` is at bounded distance from the horoball of `κ y`, and `κ` takes
finitely many values on compact sets. Inside the horoballs there is no choice; outside use an
equivariant map to `Γ`, applied to one cusp.

Archimedean step: T3 Horo.exists_cuspMap
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Metric Set MeasureTheory

/-- **An equivariant map from the points to the cusps.** -/
theorem Horo.exists_cuspMap {Γ S Y M : Type} [Group Γ] [Countable Γ] [MulAction Γ S] [Countable S]
    [Nonempty S] [MetricSpace Y] [ProperSpace Y] [Nonempty Y] [MulAction Γ Y] [IsIsometricSMul Γ Y]
    [MeasurableSpace Y] [BorelSpace Y] {β : S → Y → ℝ} (H : Horo Γ β) {p : Y → M}
    (hinj : ∀ y, ∃ r > 0, InjOn p (ball y r)) (hp : ∀ (h : Γ) y, p (h • y) = p y)
    (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1) (hβ : ∀ c, Measurable (β c)) :
    ∃ κ : Y → S, (∀ (γ : Γ) y, κ (γ • y) = γ • κ y) ∧ (∀ c y, β c y < 0 → κ y = c) ∧
      (∀ c, MeasurableSet {y | κ y = c}) ∧ (∃ C, ∀ y, β (κ y) y ≤ C) ∧
      ∀ A : Set Y, IsCompact A → (κ '' A).Finite := by
  obtain ⟨κ₀, h1, h2, h3⟩ := exists_equivariant_map hinj hp hfree
  obtain ⟨c₀⟩ := ‹Nonempty S›
  obtain ⟨x₀⟩ := ‹Nonempty Y›
  have hex : ∀ y, ∃ c, (∀ c', β c' y < 0 → c = c') ∧ ((∀ c', 0 ≤ β c' y) → c = κ₀ y • c₀) := by
    intro y
    by_cases h : ∃ c, β c y < 0
    · obtain ⟨c, hc⟩ := h
      exact ⟨c, fun c' hc' => H.disj c c' y hc hc', fun h => absurd hc (not_lt.2 (h c))⟩
    · exact ⟨κ₀ y • c₀, fun c' hc' => (h ⟨c', hc'⟩).elim, fun _ => rfl⟩
  choose κ hκ hκ' using hex
  have hcase : ∀ y, (∃ c, β c y < 0) ∨ ∀ c, 0 ≤ β c y := fun y =>
    (em (∃ c, β c y < 0)).imp id fun h c => not_lt.1 fun hc => h ⟨c, hc⟩
  have hequi : ∀ (γ : Γ) y, κ (γ • y) = γ • κ y := fun γ y => by
    rcases hcase y with ⟨c, hc⟩ | h
    · rw [hκ y c hc]
      exact hκ _ _ (by rwa [H.inv])
    · rw [hκ' y h, hκ' (γ • y) fun c => by rw [← H.inv γ⁻¹, inv_smul_smul]; exact h _, h1, mul_smul]
  refine ⟨κ, hequi, fun c y => hκ y c, fun c => ?_, ?_, fun A hA => ?_⟩
  · have e : {y | κ y = c} = {y | β c y < 0} ∪
        ((⋂ c', {y | 0 ≤ β c' y}) ∩ ⋃ (h : Γ) (_ : h • c₀ = c), {y | κ₀ y = h}) := by
      ext y
      simp only [mem_setOf_eq, mem_union, mem_inter_iff, mem_iInter, mem_iUnion, exists_prop]
      constructor
      · rintro rfl
        rcases hcase y with ⟨c, hc⟩ | h
        · exact Or.inl (by rwa [hκ y c hc])
        · exact Or.inr ⟨h, κ₀ y, (hκ' y h).symm, rfl⟩
      · rintro (h | ⟨h, g, hg, hy⟩)
        · exact hκ y c h
        · rw [hκ' y h, hy, hg]
    rw [e]
    exact (measurableSet_lt (hβ c) measurable_const).union
      ((MeasurableSet.iInter fun c' => measurableSet_le measurable_const (hβ c')).inter
        (MeasurableSet.iUnion fun h => MeasurableSet.iUnion fun _ => h2 h))
  · obtain ⟨A, hA, hAc⟩ := H.thick
    obtain ⟨C, hC⟩ := h3 A hA x₀
    refine ⟨max 0 (β c₀ x₀ + C), fun y => ?_⟩
    rcases hcase y with ⟨c, hc⟩ | h
    · rw [hκ y c hc]; exact hc.le.trans (le_max_left _ _)
    · obtain ⟨γ, hγ⟩ := hAc y h
      have h' : ∀ c, 0 ≤ β c (γ • y) := fun c => by
        rw [← H.inv γ⁻¹, inv_smul_smul]; exact h _
      rw [← H.inv γ, ← hequi, hκ' _ h']
      refine (H.lip _ _ (κ₀ (γ • y) • x₀)).trans (le_trans ?_ (le_max_right _ _))
      rw [H.inv]
      exact add_le_add le_rfl (hC _ hγ)
  · obtain ⟨C, hC⟩ := h3 A hA x₀
    obtain ⟨R, hR⟩ := hA.isBounded.subset_closedBall x₀
    refine ((H.finite_of_isCompact hA).union ((Smearing.finite_dist_le hinj hp hfree x₀
      (R + C)).image (· • c₀))).subset ?_
    rintro _ ⟨y, hy, rfl⟩
    rcases hcase y with ⟨c, hc⟩ | h
    · exact Or.inl ⟨y, hy, by rwa [hκ y c hc]⟩
    · refine Or.inr ⟨κ₀ y, ?_, (hκ' y h).symm⟩
      have := mem_closedBall.1 (hR hy)
      rw [dist_comm] at this
      exact (dist_triangle _ y _).trans (add_le_add this (hC y hy))

end MathlibExt.CuspChains
