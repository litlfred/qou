import QOU.Transcendental.MathlibExt.CuspSmearing.ThickCocompact
import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.Topology.Order.LeftRightNhds

/-!
# An element with arbitrarily small displacement fixes a cusp

Let `Γ` act freely, discretely and by isometries on a proper metric space with a system of disjoint horoballs. If
an element other than `1` moves some points by arbitrarily small distances, it fixes a cusp.

**Why.** On a compact set, the displacements of the elements other than `1` are bounded below by some `ε > 0`. So a
point that the element moves by less than `ε` is deep in a horoball. The element moves this point by less than its
depth, and the horoballs are disjoint, so it fixes the horoball.

Archimedean step: T3 Horo.exists_fix_of_short
-/

set_option autoImplicit false

namespace MathlibExt.CuspChains

open Set Metric Filter Topology

/-- **An element with arbitrarily small displacement fixes a cusp.** -/
theorem Horo.exists_fix_of_short {Γ S Y : Type} [Group Γ] [MulAction Γ S] [MetricSpace Y] [ProperSpace Y]
    [MulAction Γ Y] [IsIsometricSMul Γ Y] {β : S → Y → ℝ} (H : Horo Γ β)
    (hfin : ∀ (y : Y) (r : ℝ), {g : Γ | dist y (g • y) ≤ r}.Finite)
    (hfree : ∀ (g : Γ) (y : Y), g • y = y → g = 1) {γ : Γ} (hγ : γ ≠ 1)
    (hs : ∀ ε > 0, ∃ y : Y, dist y (γ • y) < ε) : ∃ c : S, γ • c = c := by
  obtain ⟨A, hA, hAc⟩ := H.exists_isCompact 1
  obtain ⟨y₀, -⟩ := hs 1 one_pos
  obtain ⟨C, hC⟩ := hA.isBounded.subset_closedBall y₀
  have hW : {g : Γ | ∃ y ∈ A, dist y (g • y) ≤ 1}.Finite := (hfin y₀ (C + 1 + C)).subset fun g ⟨y, hy, hd⟩ => by
    have h1 := mem_closedBall.1 (hC hy)
    have h2 := dist_triangle4 y₀ y (g • y) (g • y₀)
    rw [dist_smul, dist_comm y₀ y] at h2
    exact h2.trans (add_le_add (add_le_add h1 hd) h1)
  have hev : ∀ᶠ ε : ℝ in 𝓝[>] 0, ∀ g ∈ {g : Γ | ∃ y ∈ A, dist y (g • y) ≤ 1}, g ≠ 1 →
      ∀ y ∈ A, ε < dist y (g • y) := by
    refine (eventually_all_finite hW).2 fun g _ => ?_
    by_cases hg : g = 1
    · exact Eventually.of_forall fun _ h => absurd hg h
    rcases A.eq_empty_or_nonempty with rfl | hne
    · exact Eventually.of_forall fun _ _ y hy => absurd hy (notMem_empty y)
    obtain ⟨y₁, -, hmin⟩ := hA.exists_isMinOn hne
      (continuous_id.dist (continuous_const_smul g)).continuousOn
    have hpos : 0 < dist y₁ (g • y₁) := dist_pos.2 fun e => hg (hfree g y₁ e.symm)
    filter_upwards [Ioo_mem_nhdsGT hpos] with ε hε _ y hy
    exact hε.2.trans_le (hmin hy)
  obtain ⟨ε, hε, hε0⟩ := (hev.and self_mem_nhdsWithin).exists
  obtain ⟨y, hy⟩ := hs (min ε 1) (lt_min hε0 one_pos)
  by_cases hdeep : ∃ c, β c y < -1
  · obtain ⟨c, hc⟩ := hdeep
    refine ⟨c, H.disj _ _ y ?_ (hc.trans (by norm_num))⟩
    have h1 := H.lip (γ • c) y (γ • y)
    rw [H.inv] at h1
    have h2 := hy.trans_le (min_le_right ε 1)
    linarith
  · push_neg at hdeep
    obtain ⟨g, hg⟩ := hAc y hdeep
    have e : dist (g • y) ((g * γ * g⁻¹) • g • y) = dist y (γ • y) := by
      rw [smul_smul, inv_mul_cancel_right, mul_smul, dist_smul]
    have h1 := hε (g * γ * g⁻¹) ⟨g • y, hg, e.trans_le (hy.le.trans (min_le_right _ _))⟩
      (fun h => hγ (conj_eq_one_iff.1 h)) _ hg
    rw [e] at h1
    exact absurd (hy.trans_le (min_le_left _ _)) h1.not_gt

end MathlibExt.CuspChains
