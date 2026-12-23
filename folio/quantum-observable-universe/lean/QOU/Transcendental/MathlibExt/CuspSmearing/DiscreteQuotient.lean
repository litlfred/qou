/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QuotientCovering
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.IsometricSMul

/-!
# The quotient by a free discrete group of isometries is a covering

Let `Γ` act freely by isometries on a proper metric space, such that only finitely many elements move a
base point by at most `r`, for each `r`. Then the quotient is a Hausdorff space and the orbit map is a
covering.

Archimedean step: T3 isCoveringMap_of_finite_dist_le
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Metric Set

/-- **The orbit map of a free discrete group of isometries is a covering with Hausdorff quotient.** -/
theorem isCoveringMap_of_finite_dist_le {Γ Y : Type} [Group Γ] [MetricSpace Y] [ProperSpace Y]
    [MulAction Γ Y] [IsIsometricSMul Γ Y] (hfree : ∀ (γ : Γ) (y : Y), γ • y = y → γ = 1) {y₀ : Y}
    (hd : ∀ r : ℝ, {γ : Γ | dist y₀ (γ • y₀) ≤ r}.Finite) :
    T2Space (Quotient (MulAction.orbitRel Γ Y)) ∧
      IsCoveringMap (Quotient.mk (MulAction.orbitRel Γ Y)) := by
  have hd' : ∀ (R r : ℝ), {γ : Γ | ∃ y ∈ closedBall y₀ R, γ • y ∈ closedBall y₀ r}.Finite :=
    fun R r => (hd (r + R)).subset fun γ ⟨y, hy, hy'⟩ => by
      rw [mem_closedBall] at hy hy'
      have h1 := dist_triangle y₀ (γ • y) (γ • y₀)
      rw [dist_smul, dist_comm y₀ (γ • y)] at h1
      show dist y₀ (γ • y₀) ≤ _
      linarith
  haveI : ProperlyDiscontinuousSMul Γ Y := ⟨fun {K L} hK hL => by
    obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall y₀
    obtain ⟨r, hr⟩ := hL.isBounded.subset_closedBall y₀
    refine (hd' R r).subset fun γ hγ => ?_
    obtain ⟨_, ⟨y, hy, rfl⟩, hy'⟩ := nonempty_iff_ne_empty.2 hγ
    exact ⟨y, hR hy, hr hy'⟩⟩
  refine ⟨inferInstance, FreeQuotientCovering.isCoveringMap_quotient_of_disjoint fun e => ?_⟩
  -- the translates of `e` within distance `1`
  let E : Set Y := (fun γ : Γ => γ • e) '' {γ | γ ≠ 1 ∧ dist (γ • e) e ≤ 1}
  have hE : E.Finite := ((hd' (dist e y₀) (1 + dist e y₀)).subset fun γ hγ =>
    ⟨e, mem_closedBall.2 le_rfl, mem_closedBall.2 ((dist_triangle _ e _).trans
      (add_le_add_right hγ.2 _))⟩).image _
  have he : e ∈ Eᶜ := by
    rintro ⟨γ, ⟨h1, -⟩, h⟩
    exact h1 (hfree γ e h)
  obtain ⟨δ, hδ, hb⟩ := Metric.isOpen_iff.1 hE.isClosed.isOpen_compl e he
  refine ⟨ball e (min δ 1 / 2), isOpen_ball, mem_ball_self (by positivity), fun γ u hu hγu => ?_⟩
  by_contra hγ
  rw [mem_ball] at hu hγu
  have h1 : dist (γ • e) e < min δ 1 := by
    have h2 := dist_triangle (γ • e) (γ • u) e
    rw [dist_smul, dist_comm e u] at h2
    linarith
  exact hb (mem_ball.2 (h1.trans_le (min_le_left _ _)))
    ⟨γ, ⟨hγ, (h1.trans_le (min_le_right _ _)).le⟩, rfl⟩

end MathlibExt.CuspChains
