import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Convex.Star

/-!
# The primitive of a holomorphic function on a star-shaped set

One step towards the size of the state integrals near `b = 0`.

Archimedean step: T3 hasDerivAt_radial
-/

set_option autoImplicit false

namespace Complex.StateHeight

open MeasureTheory Set Filter Topology

/-- **A primitive on a star-shaped open set**: the derivative of `z ∫₀¹ f(tz) dt` is `f(z)`. -/
theorem hasDerivAt_radial {S : Set ℂ} (oS : IsOpen S) (sS : StarConvex ℝ 0 S) {f : ℂ → ℂ}
    (hf : DifferentiableOn ℂ f S) {z : ℂ} (hz : z ∈ S) :
    HasDerivAt (fun z : ℂ => z * ∫ t in (0 : ℝ)..1, f (t * z)) (f z) z := by
  obtain ⟨ε, ε0, hε⟩ := Metric.nhds_basis_closedBall.mem_iff.1 (oS.mem_nhds hz)
  have mem : ∀ t ∈ Icc (0 : ℝ) 1, ∀ w ∈ S, (t : ℂ) * w ∈ S := fun t ht w hw => by
    rw [← real_smul]; exact sS.smul_mem hw ht.1 ht.2
  have dc : ContinuousOn (deriv f) S := (hf.deriv oS).continuousOn
  have dA : ∀ w ∈ S, HasDerivAt f (deriv f w) w := fun w hw => (hf.differentiableAt (oS.mem_nhds hw)).hasDerivAt
  have K : IsCompact (Icc (0 : ℝ) 1 ×ˢ Metric.closedBall z ε) := isCompact_Icc.prod (isCompact_closedBall z ε)
  obtain ⟨C, hC⟩ := K.exists_bound_of_continuousOn (f := fun p : ℝ × ℂ => p.1 * deriv f (p.1 * p.2))
    ((by fun_prop : Continuous fun p : ℝ × ℂ => (p.1 : ℂ)).continuousOn.mul
      (dc.comp (by fun_prop) fun p hp => mem p.1 hp.1 p.2 (hε hp.2)))
  have cf : ∀ w ∈ S, ContinuousOn (fun t : ℝ => f (t * w)) (Icc 0 1) := fun w hw =>
    hf.continuousOn.comp (by fun_prop) fun t ht => mem t ht w hw
  have cd : ContinuousOn (fun t : ℝ => (t : ℂ) * deriv f (t * z)) (Icc 0 1) :=
    (by fun_prop : Continuous fun t : ℝ => (t : ℂ)).continuousOn.mul
      (dc.comp (by fun_prop) fun t ht => mem t ht z hz)
  have sub : uIoc (0 : ℝ) 1 ⊆ Icc 0 1 := by rw [uIoc_of_le zero_le_one]; exact Ioc_subset_Icc_self
  have key := (intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume) (a := 0) (b := 1)
    (F := fun w t => f (t * w)) (F' := fun w t => (t : ℂ) * deriv f (t * w)) (x₀ := z) (bound := fun _ => C) (Metric.ball_mem_nhds _ ε0) ?_ ?_ ?_ ?_ ?_
    ?_).2
  · refine ((hasDerivAt_id z).mul key).congr_deriv ?_
    have d : ∀ t ∈ uIcc (0 : ℝ) 1, HasDerivAt (fun t : ℝ => (t : ℂ) * f (t * z)) (f (t * z) + z * (t * deriv f (t * z))) t := by
      intro t ht
      rw [uIcc_of_le zero_le_one] at ht
      have h1 : HasDerivAt (fun w : ℂ => w * z) (1 * z) t := (hasDerivAt_id (t : ℂ)).mul_const z
      have h2 := (hasDerivAt_id (t : ℂ)).mul ((dA _ (mem t ht z hz)).comp (t : ℂ) h1)
      refine h2.comp_ofReal.congr_deriv ?_
      simp only [id, Function.comp_apply]; ring
    have i1 := (cf z hz).intervalIntegrable_of_Icc zero_le_one (μ := volume)
    have i2 : IntervalIntegrable (fun t : ℝ => z * ((t : ℂ) * deriv f (t * z))) volume 0 1 :=
      (continuousOn_const.mul cd).intervalIntegrable_of_Icc zero_le_one (μ := volume)
    have v := intervalIntegral.integral_eq_sub_of_hasDerivAt d (i1.add i2)
    simp only [ofReal_one, ofReal_zero, one_mul, zero_mul, sub_zero] at v
    rw [intervalIntegral.integral_add i1 i2] at v
    rw [intervalIntegral.integral_const_mul] at v
    simp only [id, one_mul]
    exact v
  · filter_upwards [oS.mem_nhds hz] with w hw
    exact ((cf w hw).mono sub).aestronglyMeasurable measurableSet_uIoc
  · exact (cf z hz).intervalIntegrable_of_Icc zero_le_one
  · exact (cd.mono sub).aestronglyMeasurable measurableSet_uIoc
  · exact Eventually.of_forall fun t ht w hw => hC (t, w) ⟨sub ht, Metric.ball_subset_closedBall hw⟩
  · exact intervalIntegrable_const
  · refine Eventually.of_forall fun t ht w hw => ?_
    have h1 : HasDerivAt (fun w : ℂ => (t : ℂ) * w) (t * 1) w := (hasDerivAt_id w).const_mul (t : ℂ)
    refine ((dA _ (mem t (sub ht) w (hε (Metric.ball_subset_closedBall hw)))).comp w h1).congr_deriv ?_
    rw [mul_one, mul_comm]

end Complex.StateHeight
