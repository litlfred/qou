import QOU.Transcendental.HyperbolicVolume.ThickThin.Commute

/-!
# The deviations at a point are bounded below

Archimedean step: T3 Kleinian.exists_le_dev
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **No element other than the identity is arbitrarily near the identity at a given point.** -/
theorem Kleinian.exists_le_dev {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) (y : H3) :
    ∃ m : ℝ, 0 < m ∧ ∀ γ ≠ 1, m ≤ dev (φ γ) y := by
  obtain ⟨k, hky, hk⟩ := exists_frame y
  have hpos : ∀ γ ≠ 1, 0 < dev (φ γ) y := fun γ hγ => by
    rw [hk]
    set u := k⁻¹ * φ γ * k with hu
    refine lt_of_le_of_ne (by rw [devE]; positivity) fun h0 => hγ (h.free γ y ?_)
    have e : u = 1 := by
      rw [devE] at h0
      have p0 := sq_nonneg ‖e00 (ent u) - 1‖
      have p1 := sq_nonneg ‖e01 (ent u)‖
      have p2 := sq_nonneg ‖e10 (ent u)‖
      have p3 := sq_nonneg ‖e11 (ent u) - 1‖
      have z : ∀ w : ℂ, ‖w‖ ^ 2 ≤ 0 → w = 0 := fun w hw =>
        norm_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 (le_antisymm hw (sq_nonneg _)))
      exact SL_ext (sub_eq_zero.1 (z (e00 (ent u) - 1) (by linarith))) (z (e01 (ent u)) (by linarith))
        (z (e10 (ent u)) (by linarith)) (sub_eq_zero.1 (z (e11 (ent u) - 1) (by linarith)))
    have : φ γ = k * u * k⁻¹ := by rw [hu]; group
    rw [this, e, mul_one, mul_inv_cancel, smulH_one]
  have hN : {γ | γ ≠ 1 ∧ dev (φ γ) y ≤ 1}.Finite :=
    (h.finite_dist_le (Bornology.isBounded_singleton (x := y)) 4).subset fun γ hγ =>
      ⟨y, rfl, dist_le_of_dev_le hγ.2⟩
  rcases Set.eq_empty_or_nonempty {γ | γ ≠ 1 ∧ dev (φ γ) y ≤ 1} with h0 | h0
  · refine ⟨1, one_pos, fun γ hγ => ?_⟩
    by_contra hlt
    exact (h0 ▸ (show γ ∈ {γ | γ ≠ 1 ∧ dev (φ γ) y ≤ 1} from ⟨hγ, (not_le.1 hlt).le⟩) : γ ∈ (∅ : Set Γ))
  · obtain ⟨g, hg, hmin⟩ := Set.exists_min_image _ (fun γ => dev (φ γ) y) hN h0
    refine ⟨dev (φ g) y, hpos g hg.1, fun γ hγ => ?_⟩
    rcases le_total (dev (φ γ) y) 1 with h1 | h1
    · exact hmin γ ⟨hγ, h1⟩
    · exact hg.2.trans h1

end QOU.HyperbolicVolume
