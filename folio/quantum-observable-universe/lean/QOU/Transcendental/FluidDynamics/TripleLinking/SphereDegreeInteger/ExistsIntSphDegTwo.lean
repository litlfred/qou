import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.ContinuousConeM
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.ContinuousDetConeD
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.HasFDerivAtConeM
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.IntegralConeM
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.IsCompactCube4

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `exists_int_sphDeg_two`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `exists_int_sphDeg_two`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- The degree of a `C²` map of the 3-torus into the 3-sphere is an integer. -/
lemma exists_int_sphDeg_two {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) : ∃ n : ℤ, sphDeg f = n := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  let S : Set E4 := {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}
  have cd := continuous_det_coneD f1 h1
  have mS : MeasurableSet S := ((EuclideanSpace.proj 0 : E4 →L[ℝ] ℝ).continuous.measurable measurableSet_Ioo).inter
    (tailL.continuous.measurable measurableSet_Icc)
  obtain ⟨C, hC, hS⟩ := isCompact_cube4
  let P : Set E4 := S ∩ {q | 0 < (coneD f q).det}
  let M : Set E4 := S ∩ {q | (coneD f q).det < 0}
  have mP : MeasurableSet P := mS.inter (measurableSet_lt measurable_const cd.measurable)
  have mM : MeasurableSet M := mS.inter (measurableSet_lt cd.measurable measurable_const)
  have ii : ∀ {T : Set E4}, T ⊆ S → ∀ {F : E4 → ℝ}, Continuous F → IntegrableOn F T := fun hT F hF =>
    (hF.continuousOn.integrableOn_compact hC).mono_set (hT.trans hS)
  obtain ⟨A, iA, hA⟩ := exists_multiplicity (μ := volume) mP (fun q _ => (hasFDerivAt_coneM f1 q).hasFDerivWithinAt) (fun q hq => (ne_of_gt hq.2))
    (ii inter_subset_left cd.abs)
  obtain ⟨B, iB, hB⟩ := exists_multiplicity (μ := volume) mM (fun q _ => (hasFDerivAt_coneM f1 q).hasFDerivWithinAt) (fun q hq => (ne_of_lt hq.2))
    (ii inter_subset_left cd.abs)
  have key : ∀ᵐ y : E4, y ∈ Metric.ball (0 : E4) 1 → (A y : ℝ) - B y - sphDeg f = 0 := by
    refine Metric.isOpen_ball.ae_eq_zero_of_integral_contDiff_smul_eq_zero ?_ fun K hK hc hs => ?_
    · exact ((iA.sub iB).locallyIntegrable.sub (locallyIntegrable_const _)).locallyIntegrableOn _
    · have hK1 : ContDiff ℝ 1 K := hK.of_le (by exact_mod_cast le_top)
      have h := integral_coneM hf p h1 hK1 hs
      have cK := hK.continuous.comp (continuous_coneM f1)
      have cF : Continuous fun q => (coneD f q).det * K (coneM f q) := cd.mul cK
      have iK : ∀ {G : E4 → ℝ}, Integrable G → Integrable fun y => G y * K y := fun hG => by
        obtain ⟨c, hc'⟩ := hc.exists_bound_of_continuous hK.continuous
        have := hG.bdd_mul hK.continuous.aestronglyMeasurable (Eventually.of_forall hc')
        exact this.congr (Eventually.of_forall fun y => mul_comm _ _)
      have e1 : ∫ q in P, (coneD f q).det * K (coneM f q) = ∫ y, (A y : ℝ) * K y := by
        rw [← hA K hK.continuous.measurable]
        exact setIntegral_congr_fun mP fun q hq => by
          show _ = |(coneD f q).det| * _
          rw [abs_of_pos hq.2]
      have e2 : ∫ q in M, (coneD f q).det * K (coneM f q) = -∫ y, (B y : ℝ) * K y := by
        rw [← hB K hK.continuous.measurable, ← integral_neg]
        exact setIntegral_congr_fun mM fun q hq => by
          show _ = -(|(coneD f q).det| * _)
          rw [abs_of_neg hq.2]; ring
      have e3 : ∫ q in S, (coneD f q).det * K (coneM f q) = (∫ q in P, (coneD f q).det * K (coneM f q)) + ∫ q in M, (coneD f q).det * K (coneM f q) := by
        have dj : Disjoint P M := disjoint_left.2 fun q hp hm => lt_asymm (show 0 < (coneD f q).det from hp.2) hm.2
        rw [← setIntegral_union dj mM (ii inter_subset_left cF) (ii inter_subset_left cF)]
        refine setIntegral_eq_of_subset_of_forall_diff_eq_zero mS (union_subset inter_subset_left inter_subset_left) fun q hq => ?_
        rcases lt_trichotomy (coneD f q).det 0 with hn | hn | hn
        · exact absurd (Or.inr ⟨hq.1, hn⟩) hq.2
        · rw [hn, zero_mul]
        · exact absurd (Or.inl ⟨hq.1, hn⟩) hq.2
      rw [show ∫ q in S, (coneD f q).det * K (coneM f q) = _ from h, e1, e2] at e3
      have e4 : ∫ y, K y • ((A y : ℝ) - B y - sphDeg f) = ((∫ y, (A y : ℝ) * K y) - ∫ y, (B y : ℝ) * K y) - sphDeg f * ∫ y, K y := by
        have iAB : Integrable fun y => (A y : ℝ) * K y - (B y : ℝ) * K y := (iK iA).sub (iK iB)
        rw [← integral_const_mul, ← integral_sub (iK iA) (iK iB), ← integral_sub iAB ((hK.continuous.integrable_of_hasCompactSupport hc).const_mul _)]
        congr 1; ext y; simp only [smul_eq_mul]; ring
      rw [e4, e3]; ring
  obtain ⟨y, hy, hy'⟩ : ∃ y : E4, y ∈ Metric.ball (0 : E4) 1 ∧ (A y : ℝ) - B y - sphDeg f = 0 := by
    by_contra hn
    push_neg at hn
    have : volume (Metric.ball (0 : E4) 1) = 0 := measure_mono_null (fun y hy => by
      simpa using ⟨mem_ball_zero_iff.1 hy, hn y hy⟩) (ae_iff.1 key)
    exact (Metric.measure_ball_pos volume (0 : E4) one_pos).ne' this
  exact ⟨(A y : ℤ) - B y, by push_cast; linarith⟩

end QOU.TripleLinking
