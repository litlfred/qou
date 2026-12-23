import Mathlib.Topology.MetricSpace.HausdorffDimension
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.Deformation
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# A point of the 3-sphere off two closed curves

`exists_off_curves`: two closed curves in `S³` with bounded derivatives do not fill `S³`. The cones over the curves are Lipschitz images of
rectangles, so they have Hausdorff dimension at most `2` in `ℝ⁴`.

Archimedean step: T3 a point off two closed curves
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.S3

/-- A closed curve is Lipschitz. -/
lemma Closed4.lipschitz {a : ℝ} {x : ℝ → E4} (h : Closed4 a x) :
    ∃ L : NNReal, ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 a, s ≤ t → ‖x t - x s‖ ≤ L * (t - s) := by
  obtain ⟨C, hC, B, hB⟩ := h.ex
  refine ⟨B.toNNReal, fun s hs t ht hst => ?_⟩
  have hI : Icc s t ⊆ Icc 0 a := Icc_subset_Icc hs.1 ht.2
  have hO : Ioo s t ⊆ Ioo 0 a := Ioo_subset_Ioo hs.1 ht.2
  have hae : ∀ᵐ r ∂volume, r ∈ Ioc s t → ‖deriv x r‖ ≤ B.toNNReal := by
    filter_upwards [measure_eq_zero_iff_ae_notMem.1 ((hC.union (countable_singleton t)).measure_zero volume)] with r h2 h1
    exact (hB r ⟨hO ⟨h1.1, h1.2.lt_of_ne fun e => h2 (Or.inr e)⟩, fun e => h2 (Or.inl e)⟩).2.trans (Real.le_coe_toNNReal B)
  have hi : IntervalIntegrable (deriv x) volume s t := by
    rw [intervalIntegrable_iff_integrableOn_Ioc_of_le hst]
    haveI : IsFiniteMeasure (volume.restrict (Ioc s t)) := ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
    exact Integrable.of_bound (measurable_deriv x).aestronglyMeasurable _ ((ae_restrict_iff' measurableSet_Ioc).2 hae)
  rw [← integral_eq_of_hasDerivAt_off_countable_of_le x (deriv x) hst hC (h.cont.mono hI)
    (fun r hr => (hB r ⟨hO hr.1, hr.2⟩).1.hasDerivAt) hi]
  have := intervalIntegral.norm_integral_le_of_norm_le_const_ae (a := s) (b := t) (f := deriv x) (C := B.toNNReal)
    (by rwa [uIoc_of_le hst])
  rwa [abs_of_nonneg (sub_nonneg.2 hst)] at this

/-- The cone over a closed curve has Hausdorff dimension at most `2`. -/
lemma dimH_cone {a : ℝ} {γ : ℝ → S3} (h : ClosedCurve a γ) :
    dimH ((fun q : ℝ × ℝ => q.1 • (γ q.2).v) '' (Icc 0 1 ×ˢ Icc 0 a)) ≤ 2 := by
  obtain ⟨L, hL⟩ := Closed4.lipschitz (x := fun s => (γ s).v) ⟨h.nonneg, h.cont, by rw [h.closed], h.ex⟩
  have hL' : ∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 a, ‖(γ s).v - (γ t).v‖ ≤ L * |s - t| := fun s hs t ht => by
    rcases le_total s t with hst | hst
    · rw [norm_sub_rev, abs_sub_comm, abs_of_nonneg (sub_nonneg.2 hst)]; exact hL s hs t ht hst
    · rw [abs_of_nonneg (sub_nonneg.2 hst)]; exact hL t ht s hs hst
  have h1 : LipschitzOnWith (1 + L) (fun q : ℝ × ℝ => q.1 • (γ q.2).v) (Icc 0 1 ×ˢ Icc 0 a) := by
    refine LipschitzOnWith.of_dist_le_mul fun p hp q hq => ?_
    have e : p.1 • (γ p.2).v - q.1 • (γ q.2).v = (p.1 - q.1) • (γ p.2).v + q.1 • ((γ p.2).v - (γ q.2).v) := by module
    have d1 : |p.1 - q.1| ≤ dist p q := by rw [Prod.dist_eq, ← Real.dist_eq]; exact le_max_left _ _
    have d2 : |p.2 - q.2| ≤ dist p q := by rw [Prod.dist_eq, ← Real.dist_eq]; exact le_max_right _ _
    rw [dist_eq_norm, e, NNReal.coe_add, NNReal.coe_one, add_mul, one_mul]
    refine (norm_add_le _ _).trans (add_le_add ?_ ?_)
    · rw [norm_smul, (γ p.2).norm_v, mul_one]; exact d1
    · rw [norm_smul, Real.norm_of_nonneg hq.1.1]
      refine (mul_le_of_le_one_left (norm_nonneg _) hq.1.2).trans ((hL' _ hp.2 _ hq.2).trans ?_)
      exact mul_le_mul_of_nonneg_left d2 L.coe_nonneg
  refine h1.dimH_image_le.trans ((dimH_mono (subset_univ _)).trans (le_of_eq ?_))
  rw [Real.dimH_univ_eq_finrank]; simp [Module.finrank_prod]

/-- **There is a point off two closed curves in `S³`.** -/
theorem exists_off_curves {a b : ℝ} {γ η : ℝ → S3} (hγ : ClosedCurve a γ) (hη : ClosedCurve b η) :
    ∃ p : S3, (∀ s ∈ Icc 0 a, γ s ≠ p) ∧ ∀ t ∈ Icc 0 b, η t ≠ p := by
  have h1 : dimH ((fun q : ℝ × ℝ => q.1 • (γ q.2).v) '' (Icc 0 1 ×ˢ Icc 0 a) ∪
      (fun q : ℝ × ℝ => q.1 • (η q.2).v) '' (Icc 0 1 ×ˢ Icc 0 b)) < Module.finrank ℝ E4 := by
    rw [dimH_union, finrank_euclideanSpace_fin]
    exact (max_le (dimH_cone hγ) (dimH_cone hη)).trans_lt (by norm_num)
  obtain ⟨z, hz, hzb⟩ := (dense_compl_of_dimH_lt_finrank h1).exists_mem_open (Metric.isOpen_ball (x := (0 : E4)) (ε := 1))
    ⟨0, Metric.mem_ball_self one_pos⟩
  have hz0 : z ≠ 0 := fun e => hz (Or.inl ⟨(0, 0), ⟨⟨le_rfl, zero_le_one⟩, le_rfl, hγ.nonneg⟩, by rw [e]; exact zero_smul _ _⟩)
  have hn := norm_ne_zero_iff.2 hz0
  have hzn : ‖z‖ ∈ Icc (0 : ℝ) 1 := ⟨norm_nonneg _, (mem_ball_zero_iff.1 hzb).le⟩
  have key : ∀ x : S3, x = ⟨‖z‖⁻¹ • z, norm_smul_inv_norm (𝕜 := ℝ) hz0⟩ → ‖z‖ • x.v = z := fun x e => by
    rw [e]; exact smul_inv_smul₀ hn z
  exact ⟨⟨‖z‖⁻¹ • z, norm_smul_inv_norm (𝕜 := ℝ) hz0⟩, fun s hs e => hz (Or.inl ⟨(‖z‖, s), ⟨hzn, hs⟩, key _ e⟩),
    fun t ht e => hz (Or.inr ⟨(‖z‖, t), ⟨hzn, ht⟩, key _ e⟩)⟩

end QOU.FluidDynamics.S3
