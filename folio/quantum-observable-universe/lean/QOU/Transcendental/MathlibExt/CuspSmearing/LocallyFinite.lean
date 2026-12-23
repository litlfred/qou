/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CuspSmearing.Horo

/-!
# Disjoint horoballs are locally finite

A compact set meets only finitely many of the horoballs of a disjoint system. Each horoball that meets
the set has a point of depth `1` within distance `1` of it, and two such points of different horoballs
are at distance at least `1`.

Archimedean step: T3 Horo.finite_of_isCompact
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Metric Set

/-- **A compact set meets finitely many horoballs.** -/
theorem Horo.finite_of_isCompact {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y]
    [ProperSpace Y] [MulAction Γ Y] {β : S → Y → ℝ} (H : Horo Γ β) {A : Set Y} (hA : IsCompact A) :
    {c | ∃ y ∈ A, β c y < 0}.Finite := by
  obtain ⟨t, -, ht⟩ := (hA.cthickening (r := 1)).elim_nhds_subcover (fun y => ball y (1 / 2))
    fun y _ => ball_mem_nhds y (by norm_num)
  refine (t.finite_toSet.biUnion (t := fun z => {c | ∃ y ∈ ball z (1 / 2 : ℝ), β c y < -1})
    fun z _ => Set.Subsingleton.finite ?_).subset ?_
  · rintro c ⟨y, hy, hc⟩ c' ⟨y', hy', hc'⟩
    refine H.disj c c' y (hc.trans (by norm_num)) ?_
    have h1 := H.lip c' y y'
    have h2 := dist_triangle_right y y' z
    rw [mem_ball] at hy hy'
    linarith
  · rintro c ⟨y, hy, hc⟩
    obtain ⟨y', hd, hy'⟩ := H.ray c y (-1)
    have : y' ∈ cthickening 1 A := mem_cthickening_of_dist_le _ y _ _ hy (by
      rw [dist_comm]; simpa using hd)
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.1 (ht this)
    exact mem_iUnion₂.2 ⟨z, hz, y', h, by linarith⟩

end MathlibExt.CuspChains
