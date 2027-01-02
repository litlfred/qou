import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.IsGaugeField

/-!
# Gauges: ways to measure the speed of a curve

A gauge `ℓ` is a function on the tangent vectors that is homogeneous and that is bounded by a
constant times the Euclidean norm on a ball of a smooth chart. Two gauges are used: the length in a
Riemannian metric (`isGauge_len`), and the Euclidean norm in one chart, on a ball of that chart
(`isGauge_chart`). A bound for all gauges is a bound for the speed that does not depend on a choice.

Archimedean step: T1 isGauge_len continuous function on a compact set is bounded
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {ℓ : Gauge I M}
    (hℓ : IsGauge ℓ)
include hI hℓ

omit hℓ in
/-- **The length in a Riemannian metric is a gauge.** -/
theorem isGauge_len {G : Metric2 I M} (hG : IsMetric G) : IsGauge (len G) where
  nonneg := fun x v => Real.sqrt_nonneg _
  smul := fun x c v => by
    unfold len
    rw [map_smul, map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul, smul_eq_mul, ← mul_assoc,
      Real.sqrt_mul (mul_self_nonneg c), Real.sqrt_mul_self_eq_abs]
  bound := fun k hk z₀ => by
    haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
    let x₀ := k.symm z₀
    let e := extChartAt I x₀
    have ht : e.target ∈ 𝓝 (e x₀) := target_mem_nhds (hI x₀)
    have hs : e.source ∈ 𝓝 x₀ := extChartAt_source_mem_nhds (I := I) x₀
    have he : ContMDiffAt I 𝓘(ℝ, KhesinCorrected.E3) 1 e x₀ := contMDiffAt_extChartAt (I := I)
    have hf : ContDiffAt ℝ 1 (fun z => e (k.symm z)) z₀ :=
      contMDiffAt_iff_contDiffAt.1 (he.comp z₀ hk.smooth_symm.contMDiffAt)
    obtain ⟨C, hC, h1⟩ := eventually_fderiv_le hf
    have h2 : ∀ i j : Fin 3, ∃ D : ℝ, 0 ≤ D ∧ ∀ᶠ u in 𝓝 (e x₀),
        |G (e.symm u) (chartVec (I := I) x₀ u (ee i)) (chartVec (I := I) x₀ u (ee j))| ≤ D :=
            fun i j => by
      have h3 := ((hG.smooth x₀ (ee i) (ee j)).continuousOn.continuousAt ht).abs
      exact ⟨_, by positivity, (h3.eventually (gt_mem_nhds (lt_add_one _))).mono
        fun u hu => hu.le⟩
    choose D hD h3 using h2
    let D' := ∑ i, ∑ j, D i j
    have hD' : 0 ≤ D' := Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => hD i j
    refine ⟨Real.sqrt D' * C, by positivity, ?_⟩
    have h4 : ∀ᶠ u in 𝓝 (e x₀), ∀ i j,
        |G (e.symm u) (chartVec (I := I) x₀ u (ee i)) (chartVec (I := I) x₀ u (ee j))| ≤ D i j :=
      eventually_all.2 fun i => eventually_all.2 fun j => h3 i j
    filter_upwards [h1, hf.continuousAt.eventually h4,
      hk.smooth_symm.continuous.continuousAt.eventually hs] with z h5 h6 h7 v
    let w : KhesinCorrected.E3 := fderiv ℝ (fun z => e (k.symm z)) z v
    let u := e (k.symm z)
    have hsu : e.symm u = k.symm z := e.left_inv h7
    have h9 : MDifferentiableAt I 𝓘(ℝ, KhesinCorrected.E3) e (k.symm z) :=
      mdifferentiableAt_extChartAt (by rwa [extChartAt_source] at h7)
    have h8 : chartVec (I := I) x₀ u w = mfderiv 𝓘(ℝ, R3) I k.symm z v := by
      have h10 : w = mfderiv I 𝓘(ℝ, KhesinCorrected.E3) e (e.symm u)
          (mfderiv 𝓘(ℝ, R3) I k.symm z v : KhesinCorrected.E3) := by
        rw [hsu]
        change fderiv ℝ (fun z => e (k.symm z)) z v = _
        rw [← mfderiv_eq_fderiv_model]
        exact congrArg (fun T => T v) (mfderiv_comp z h9 (hk.mdiff_symm z))
      rw [h10]
      exact chartVec_mfderiv (e.map_source h7) _
    have hw : ‖w‖ ≤ C * nrm v :=
      ((fderiv ℝ (fun z => e (k.symm z)) z).le_of_opNorm_le h5 v).trans
        (mul_le_mul_of_nonneg_left (norm_le_nrm v) hC)
    have hB : G (e.symm u) (chartVec x₀ u w) (chartVec x₀ u w) ≤ D' * ‖w‖ ^ 2 := by
      have e1 : chartVec (I := I) x₀ u w = ∑ i, w i • chartVec x₀ u (ee i) := by
        conv_lhs => rw [eq_sum_ee w]
        rw [Fin.sum_univ_three, Fin.sum_univ_three, chartVec_add, chartVec_add, chartVec_smul,
          chartVec_smul, chartVec_smul]
      have hwi : ∀ i, |w i| ≤ ‖w‖ := fun i => PiLp.norm_apply_le w i
      rw [e1, map_sum]
      simp only [map_smul, ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply, map_sum,
        smul_eq_mul]
      rw [Finset.sum_mul]
      refine Finset.sum_le_sum fun i _ => ?_
      rw [Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_le_sum fun j _ => ?_
      refine (le_abs_self _).trans ?_
      rw [abs_mul, abs_mul, pow_two]
      have a1 := mul_le_mul (hwi i) (hwi j) (abs_nonneg _) (norm_nonneg _)
      have a2 : |w i| * |w j| * |G (e.symm u) (chartVec (I := I) x₀ u (ee i))
          (chartVec (I := I) x₀ u (ee j))| ≤ ‖w‖ * ‖w‖ * D i j :=
        mul_le_mul a1 (h6 i j) (abs_nonneg _) (mul_self_nonneg _)
      rw [hG.symm _ (chartVec x₀ u (ee j))]
      linarith
    have h11 := gauge_congr (len G) hsu.symm (mfderiv 𝓘(ℝ, R3) I k.symm z v)
    refine (le_of_eq h11).trans ?_
    rw [mul_assoc]
    refine le_trans ?_ (mul_le_mul_of_nonneg_left hw (Real.sqrt_nonneg _))
    change Real.sqrt _ ≤ _
    rw [← h8]
    refine (Real.sqrt_le_sqrt hB).trans (le_of_eq ?_)
    rw [Real.sqrt_mul hD', Real.sqrt_sq (norm_nonneg _)]

end

end MathlibExt.KhesinClosed
