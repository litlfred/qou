import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `integrable_ch`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `integrable_ch`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- `1/cosh⁴ d` is integrable. -/
lemma integrable_ch : Integrable (fun x : H3 => (ch x ^ 4)⁻¹) vol := by
  have hc : Continuous fun x : H3 => (ch x ^ 4)⁻¹ := (continuous_ch.pow 4).inv₀ fun x => pow_ne_zero 4 (ch_pos x).ne'
  refine ⟨hc.aestronglyMeasurable, ?_⟩
  have hd : Measurable fun x : H3 => dist x 1 := (continuous_id.dist continuous_const).measurable
  have hm : Measurable fun r : ℝ => ENNReal.ofReal ((cosh r ^ 4)⁻¹) := by fun_prop
  have hj : Integrable (fun r : ℝ => 4 * π * (1 + r ^ 2)⁻¹) := integrable_inv_one_add_sq.const_mul _
  set I := ∫⁻ r : ℝ, ENNReal.ofReal (4 * π * (1 + r ^ 2)⁻¹) with hI
  have hIf : I < ⊤ := by
    have := hj.2
    rwa [HasFiniteIntegral, lintegral_congr fun r => (ofReal_norm (4 * π * (1 + r ^ 2)⁻¹)).symm,
      lintegral_congr fun r => by rw [Real.norm_of_nonneg (by positivity)]] at this
  have hb : ∀ n : ℕ, ∫⁻ x in Metric.ball (1 : H3) (n + 1), ‖(ch x ^ 4)⁻¹‖ₑ ∂vol ≤ I := fun n => by
    have hR : (0 : ℝ) < n + 1 := by positivity
    calc _ = ∫⁻ x in Metric.ball (1 : H3) (n + 1), ENNReal.ofReal ((cosh (dist x 1) ^ 4)⁻¹) ∂vol := by
          refine lintegral_congr fun x => ?_
          rw [← ofReal_norm, ch, Real.norm_of_nonneg (by positivity)]
      _ = ∫⁻ r in Ioo 0 ((n : ℝ) + 1), ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r) * ENNReal.ofReal ((cosh r ^ 4)⁻¹) := by
          have e := lintegral_withDensity_eq_lintegral_mul (volume.restrict (Ioo 0 ((n : ℝ) + 1)))
            (f := fun r => ENNReal.ofReal (DeTurckGluck.sphereArea .hyperbolic r)) (by unfold DeTurckGluck.sphereArea; fun_prop) hm
          rw [← DeTurckGluck.map_dist_restrict_ball (g := .hyperbolic) (μ := vol) (x := (1 : H3)) hR
              (fun r h0 _ => vol_ball 1 h0), lintegral_map hm hd] at e
          exact e
      _ ≤ ∫⁻ r in Ioo 0 ((n : ℝ) + 1), ENNReal.ofReal (4 * π * (1 + r ^ 2)⁻¹) := by
          refine setLIntegral_mono (by fun_prop) fun r hr => ?_
          rw [← ENNReal.ofReal_mul (by unfold DeTurckGluck.sphereArea; positivity)]
          refine ENNReal.ofReal_le_ofReal ?_
          have h1 : r ≤ sinh r := self_le_sinh_iff.2 hr.1.le
          have h2 := cosh_sq r
          have h3 := cosh_pos r
          have h4 : 1 + r ^ 2 ≤ cosh r ^ 2 := by nlinarith [hr.1]
          rw [DeTurckGluck.sphereArea, mul_assoc]
          refine mul_le_mul_of_nonneg_left ?_ (by positivity)
          calc sinh r ^ 2 * (cosh r ^ 4)⁻¹ ≤ cosh r ^ 2 * (cosh r ^ 4)⁻¹ :=
                mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (hr.1.le.trans h1) (sinh_lt_cosh r).le 2) (by positivity)
            _ = (cosh r ^ 2)⁻¹ := by field_simp
            _ ≤ _ := by gcongr
      _ ≤ I := setLIntegral_le_lintegral _ _
  have hU : ⋃ n : ℕ, Metric.ball (1 : H3) (n + 1) = univ := by
    refine eq_univ_of_forall fun x => mem_iUnion.2 ?_
    obtain ⟨n, hn⟩ := exists_nat_gt (dist x 1)
    exact ⟨n, Metric.mem_ball.2 (by linarith)⟩
  have hmono : Monotone fun n : ℕ => Metric.ball (1 : H3) ((n : ℝ) + 1) := fun m n h =>
    Metric.ball_subset_ball (by have : (m : ℝ) ≤ n := by exact_mod_cast h
                                linarith)
  rw [HasFiniteIntegral, ← setLIntegral_univ, ← hU, setLIntegral_iUnion_of_directed _ hmono.directed_le]
  exact (iSup_le hb).trans_lt hIf

end QOU.FluidDynamics.H3
