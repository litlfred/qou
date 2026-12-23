import QOU.Transcendental.HyperbolicVolume.Smearing.Near
import QOU.Transcendental.HyperbolicVolume.Smearing.Action
import QOU.Transcendental.HyperbolicVolume.Smearing.SL2Topology

/-!
# The action of `SL₂(ℂ)` on `H³` is proper

The elements of `SL₂(ℂ)` that move a given point into a given ball lie in a compact set, so their Haar
measure is finite.

Archimedean step: T3 exists_compact_smulH
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex Set QOU.FluidDynamics

/-- **The elements that move `y` into a given ball lie in a compact set.** -/
theorem exists_compact_smulH (y z : H3) (r : ℝ) :
    ∃ K : Set SL2, IsCompact K ∧ {g : SL2 | dist (g • y) z ≤ r} ⊆ K := by
  have hy := y.pos
  set a := ‖y.z‖ ^ 2 + y.t ^ 2 with ha
  have ha0 : 0 < a := by positivity
  -- bounds for the coordinates of `g y`
  set c := 2 * Real.cosh r
  have hc : 0 < c := by have := Real.cosh_pos r; positivity
  set B₁ := y.t * c / z.t
  set B₀ := B₁ * ((‖z.z‖ + c * z.t) ^ 2 + (c * z.t) ^ 2)
  set B := max B₀ B₁
  set D := Real.sqrt (a * B) / y.t
  set E := (Real.sqrt (a * B) + D * ‖y.z‖) / a
  have hzt := z.pos
  -- one row at a time
  have row : ∀ u w : ℂ, Complex.normSq (a * u + w * (starRingEnd ℂ) y.z) + Complex.normSq w * y.t ^ 2
      ≤ a * B → ‖u‖ ≤ max D E ∧ ‖w‖ ≤ max D E := by
    intro u w h
    rw [Complex.normSq_eq_norm_sq, Complex.normSq_eq_norm_sq] at h
    have h1 : ‖w‖ ≤ D := by
      rw [le_div_iff₀ hy]
      refine Real.le_sqrt_of_sq_le ?_
      nlinarith [sq_nonneg ‖(a : ℂ) * u + w * (starRingEnd ℂ) y.z‖]
    have h2 : ‖(a : ℂ) * u + w * (starRingEnd ℂ) y.z‖ ≤ Real.sqrt (a * B) :=
      Real.le_sqrt_of_sq_le (by nlinarith [mul_nonneg (sq_nonneg ‖w‖) (sq_nonneg y.t)])
    refine ⟨le_max_of_le_right ?_, le_max_of_le_left h1⟩
    rw [le_div_iff₀ ha0]
    have h3 : ‖(a : ℂ) * u‖ ≤ ‖(a : ℂ) * u + w * (starRingEnd ℂ) y.z‖ + ‖w * (starRingEnd ℂ) y.z‖ := by
      simpa using norm_sub_le ((a : ℂ) * u + w * (starRingEnd ℂ) y.z) (w * (starRingEnd ℂ) y.z)
    rw [norm_mul, norm_mul, RCLike.norm_conj, Complex.norm_real, Real.norm_of_nonneg ha0.le] at h3
    have h4 := mul_le_mul_of_nonneg_right h1 (norm_nonneg y.z)
    linarith
  have hKc : IsCompact (Metric.closedBall (0 : ℂ × ℂ × ℂ × ℂ) (max D E)) := isCompact_closedBall _ _
  refine ⟨_, (Topology.IsClosedEmbedding.mk ⟨⟨rfl⟩, entries_injective⟩
    isClosed_range_entries).isCompact_preimage hKc, fun g hg => ?_⟩
  obtain ⟨s, hs, h⟩ := liftH_smulH g y
  have h1 := near hg
  have h2 := near (p := z) (q := g • y) (C := r) (by rw [dist_comm]; exact hg)
  have ht := t_smulH g y hs h
  have hw : 0 < (g • y).t := (g • y).pos
  -- the last coordinate of `g (lift y) g*`
  have h11 : (hermAct (ent g) (liftH y)).2.2 = s⁻¹ := by
    have := congrArg (fun X : ℝ × ℂ × ℝ => X.2.2) h
    exact eq_inv_of_mul_eq_one_right this.symm
  have h00 : (hermAct (ent g) (liftH y)).1 = s⁻¹ * (‖(g • y).z‖ ^ 2 + (g • y).t ^ 2) := by
    have : ‖(g • y).z‖ ^ 2 + (g • y).t ^ 2 = s * (hermAct (ent g) (liftH y)).1 :=
      congrArg (fun X : ℝ × ℂ × ℝ => X.1) h
    rw [this, inv_mul_cancel_left₀ hs.ne']
  have hsB : s⁻¹ ≤ B₁ := by
    have e : (g • y).t = s * y.t := ht
    rw [inv_eq_one_div, div_le_div_iff₀ hs hzt, one_mul]
    calc z.t ≤ c * (g • y).t := h2.1
      _ = y.t * c * s := by rw [e]; ring
  have hB₁ : 0 < B₁ := by positivity
  have hzn : ‖(g • y).z‖ ≤ ‖z.z‖ + c * z.t := by
    have := norm_sub_norm_le (g • y).z z.z
    linarith [h1.2]
  have b1 : a * (hermAct (ent g) (liftH y)).2.2 ≤ a * B := by
    rw [h11]; exact mul_le_mul_of_nonneg_left (hsB.trans (le_max_right _ _)) ha0.le
  have b0 : a * (hermAct (ent g) (liftH y)).1 ≤ a * B := by
    rw [h00]
    refine mul_le_mul_of_nonneg_left (le_trans ?_ (le_max_left _ _)) ha0.le
    have := h1.1
    refine mul_le_mul hsB (add_le_add (pow_le_pow_left₀ (norm_nonneg _) hzn 2)
      (pow_le_pow_left₀ hw.le h1.1 2)) (by positivity) hB₁.le
  have r1 := row _ _ (((A11_identity (ent g) (liftH y)).symm.trans_le b1).trans' (by rw [Q_liftH]; rfl))
  have r0 := row _ _ (((A00_identity (ent g) (liftH y)).symm.trans_le b0).trans' (by rw [Q_liftH]; rfl))
  show entries g ∈ Metric.closedBall (0 : ℂ × ℂ × ℂ × ℂ) (max D E)
  rw [mem_closedBall_zero_iff]
  exact max_le r0.1 (max_le r0.2 (max_le r1.1 r1.2))

end QOU.HyperbolicVolume
