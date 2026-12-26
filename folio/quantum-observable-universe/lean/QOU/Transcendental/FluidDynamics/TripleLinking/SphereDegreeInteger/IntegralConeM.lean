import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.ContinuousConeM
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.ContinuousDetConeD
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.DetConeD
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.IntegralMulLeftUnit
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.IsCompactCube4
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.SetIntegralSplit
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger.VolumeBall4

/-!
# The degree of a map of the 3-torus into the 3-sphere is an integer: `integral_coneM`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeInteger`.

Archimedean step: T2 `integral_coneM`

-- Ref: [dgkmsv2009] §2; J. Milnor, *Topology from the differentiable viewpoint*, §5.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion ContDiff

namespace QOU.TripleLinking

/-- **The cone over `f` covers the unit ball `deg f` times**, in the weak sense. -/
theorem integral_coneM {f : E3 → ℍ[ℝ]} (hf : ContDiff ℝ 2 f) (p : IsPer f) (h1 : ∀ x, ‖f x‖ = 1) {K : E4 → ℝ} (hK : ContDiff ℝ 1 K)
    (hs : tsupport K ⊆ Metric.ball 0 1) :
    ∫ q in {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}, (coneD f q).det * K (coneM f q) = sphDeg f * ∫ y, K y := by
  have f1 : ContDiff ℝ 1 f := hf.of_le (by norm_num)
  have cv := continuous_volPull f1
  have cf := f1.continuous
  let N : ℝ → ℝ := fun r => ∫ x in Icc (0 : E3) 1, K (coL (r • f x)) * volPull f x
  have hKc : ContDiff ℝ 1 fun q : ℍ[ℝ] => K (coL q) := hK.comp coL.contDiff
  have hN : ∀ y : E4, ∫ x in Icc (0 : E3) 1, K (coL (f x * qF y)) * volPull f x = N ‖y‖ := fun y => by
    rw [integral_comp_mul hf p h1 hKc, norm_qF]
  have hz0 : ∀ y : E4, 1 ≤ ‖y‖ → K y = 0 := fun y hy => image_eq_zero_of_notMem_tsupport fun h => by
    have := mem_ball_zero_iff.1 (hs h); linarith
  have hN0 : ∀ r : ℝ, 1 ≤ r → N r = 0 := fun r hr => by
    have : ∀ x, K (coL (r • f x)) = 0 := fun x => hz0 _ (by
      rw [LinearIsometryEquiv.norm_map, norm_smul, h1, mul_one]; exact hr.trans (le_abs_self r))
    simp only [N, this, zero_mul, integral_zero]
  have a1 : ∫ y : E4, N ‖y‖ = (2 * π ^ 2 * sphDeg f) * ∫ y, K y := by
    simp only [← hN]
    rw [integral_integral_swap]
    · simp only [integral_mul_const, integral_mul_left_unit (h1 _)]
      rw [integral_const_mul, sphDeg]
      field_simp
    · have cc : Continuous fun z : E4 × E3 => K (coL (f z.2 * qF z.1)) * volPull f z.2 :=
        (hK.continuous.comp (coL.continuous.comp ((cf.comp continuous_snd).mul (qF.continuous.comp continuous_fst)))).mul (cv.comp continuous_snd)
      refine IntegrableOn.integrable_of_forall_notMem_eq_zero (s := Metric.closedBall (0 : E4) 1 ×ˢ univ) ?_ fun z hz => ?_
      · rw [IntegrableOn, ← Measure.prod_restrict, Measure.restrict_univ, Measure.prod_restrict, ← Measure.volume_eq_prod]
        exact cc.continuousOn.integrableOn_compact ((isCompact_closedBall _ _).prod isCompact_Icc)
      · show K (coL (f z.2 * qF z.1)) * volPull f z.2 = 0
        rw [hz0, zero_mul]
        rw [LinearIsometryEquiv.norm_map, norm_mul, h1, one_mul, norm_qF]
        by_contra h
        exact hz ⟨mem_closedBall_zero_iff.2 (not_le.1 h).le, mem_univ _⟩
  have a2 : ∫ y : E4, N ‖y‖ = 2 * π ^ 2 * ∫ r in Ioo (0 : ℝ) 1, r ^ 3 * N r := by
    rw [integral_fun_norm_addHaar volume N, volume_ball4, show Module.finrank ℝ E4 = 4 by simp]
    rw [setIntegral_eq_of_subset_of_forall_diff_eq_zero (s := Ioo (0 : ℝ) 1) measurableSet_Ioi (fun r hr => hr.1) fun r hr => by
      have : 1 ≤ r := not_lt.1 fun h => hr.2 ⟨hr.1, h⟩
      rw [hN0 r this, smul_zero]]
    simp only [smul_eq_mul, nsmul_eq_mul]
    push_cast; ring
  have a3 : ∫ q in {q : E4 | q 0 ∈ Ioo (0 : ℝ) 1 ∧ tailL q ∈ Icc (0 : E3) 1}, (coneD f q).det * K (coneM f q) = ∫ r in Ioo (0 : ℝ) 1, r ^ 3 * N r := by
    rw [setIntegral_split]
    · congr 1; ext r
      rw [← integral_const_mul]
      congr 1; ext x
      rw [det_coneD f1 h1]
      show r ^ 3 * volPull f x * K (r • coL (f x)) = r ^ 3 * (K (coL (r • f x)) * volPull f x)
      rw [map_smul]; ring
    · obtain ⟨C, hC, hS⟩ := isCompact_cube4
      exact (((continuous_det_coneD f1 h1).mul (hK.continuous.comp (continuous_coneM f1))).continuousOn.integrableOn_compact hC).mono_set hS
  rw [a3]
  have := a1.symm.trans a2
  have hp : (2 * π ^ 2 : ℝ) ≠ 0 := by positivity
  exact mul_left_cancel₀ hp (by rw [← this]; ring)

end QOU.TripleLinking
