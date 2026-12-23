import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.HyperbolicVolume.Cusped.ProjectHorosphere
import QOU.Transcendental.HyperbolicVolume.Cusped.VolCylinder
import QOU.Transcendental.HyperbolicVolume.Cusped.LiftBHypVec
import QOU.Transcendental.HyperbolicVolume.Generators
import QOU.Transcendental.HyperbolicVolume.Smearing.ProperSpace
import QOU.Transcendental.HyperbolicVolume.Smearing.Action
import QOU.Transcendental.MathlibExt.CuspSmearing.Domain

/-!
# Hyperbolic 3-manifolds with cusps have finite volume

Archimedean step: T3 CuspSystem.exists_finite_volume

If the part of `H³` outside disjoint horoballs is compact modulo `Γ`, a set of finite volume meets every
orbit. Move a cusp to infinity: the part of its horoball above a compact set is a cylinder.
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set MeasureTheory Complex QOU.FluidDynamics MathlibExt.CuspChains

/-- Each ideal point can be moved to infinity. -/
theorem exists_smulB_eq_none (b : Option ℂ) : ∃ g : SL2, smulB g b = none := by
  cases b with
  | none => exact ⟨1, smulB_one _⟩
  | some z =>
    refine ⟨mkSL 0 1 (-1) z (by ring), ?_⟩
    rw [smulB_some, ent_mkSL, if_pos (by simp [ofE])]

/-- **A set of finite volume meets every orbit.** -/
theorem CuspSystem.exists_finite_volume {Γ S : Type} [Group Γ] [MulAction Γ S] [MulAction Γ H3]
    {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ) :
    ∃ F : Set H3, MeasurableSet F ∧ H3.vol F ≠ ⊤ ∧ ∀ y, ∃ γ : Γ, γ • y ∈ F := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  obtain ⟨A, hA, hAc⟩ := h.thick
  obtain ⟨T, hT, hc⟩ := h.toHoro.exists_finite_cover hA hAc
  have hAv : H3.vol A < ⊤ := by
    obtain ⟨r, hr, hs⟩ := hA.isBounded.subset_ball_lt 0 basePt
    exact (measure_mono hs).trans_lt (by rw [H3.vol_ball _ hr]; exact ENNReal.ofReal_lt_top)
  have hcv : ∀ c ∈ T, H3.vol (MathlibExt.CuspChains.above (fun c => horo (cuspVec pt κ c)) A c) < ⊤ := fun c _ => by
    obtain ⟨g, hg⟩ := exists_smulB_eq_none (pt c)
    obtain ⟨q, hq, e⟩ := liftB_smulB g (pt c)
    have hκ : 0 < κ c * q⁻¹ := mul_pos (h.pos c) (inv_pos.2 hq)
    have hh : ∀ y : H3, horo (cuspVec pt κ c) y = Real.log (κ c * q⁻¹ / (smulH g y).t) := fun y => by
      have e1 : hermAct (ent g) (cuspVec pt κ c) = (κ c * q⁻¹) • liftB none := by
        rw [cuspVec, hermAct_smul, ← hg, e, smul_smul, mul_assoc, inv_mul_cancel₀ hq.ne', mul_one]
      rw [← horo_smulH g, e1, horo, Bf_smul_left, mul_left_comm, two_mul_Bf_liftB]
      simp [div_eq_mul_inv]
    obtain ⟨R, hR⟩ := (hA.image ((continuous_smulH g))).isBounded.subset_closedBall basePt
    rw [← vol_image_smulH g]
    refine (measure_mono ?_).trans_lt
      (vol_cylinder_ne_top (2 * Real.cosh R) hκ).lt_top
    rintro _ ⟨y, ⟨y', hy', h0, hy, hd⟩, rfl⟩
    replace h0 : horo (cuspVec pt κ c) y' = 0 := h0
    replace hy : horo (cuspVec pt κ c) y < 0 := hy
    replace hd : dist y y' ≤ -horo (cuspVec pt κ c) y := hd
    have ht := (smulH g y).pos
    have ht' := (smulH g y').pos
    rw [hh] at h0 hy hd
    have h1 : (smulH g y').t = κ c * q⁻¹ := by
      have := Real.eq_one_of_pos_of_log_eq_zero (div_pos hκ ht') h0
      rw [div_eq_one_iff_eq ht'.ne'] at this
      exact this.symm
    have h2 : (smulH g y).z = (smulH g y').z := eq_of_dist_le_log (by
      rw [dist_smulH, h1, ← inv_div, Real.log_inv]; exact hd)
    have h3 : κ c * q⁻¹ < (smulH g y).t := by
      rw [Real.log_neg_iff (div_pos hκ ht), div_lt_one ht] at hy; exact hy
    refine ⟨?_, h3.le⟩
    rw [h2]
    simpa [basePt] using (near (Metric.mem_closedBall.1 (hR ⟨y', hy', rfl⟩))).2
  refine ⟨toMeasurable H3.vol (A ∪ ⋃ c ∈ T, MathlibExt.CuspChains.above (fun c => horo (cuspVec pt κ c)) A c),
    measurableSet_toMeasurable _ _, ?_, fun y => (hc y).imp fun γ hγ => subset_toMeasurable _ _ hγ⟩
  rw [measure_toMeasurable]
  exact ((measure_union_le _ _).trans_lt (ENNReal.add_lt_top.2
    ⟨hAv, (measure_biUnion_lt_top hT hcv)⟩)).ne

end QOU.HyperbolicVolume
