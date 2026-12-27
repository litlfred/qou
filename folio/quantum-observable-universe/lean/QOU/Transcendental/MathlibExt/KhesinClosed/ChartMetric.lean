import QOU.Transcendental.MathlibExt.KhesinClosed.FluxIntegral
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge
import Mathlib.Analysis.Calculus.ContDiff.FiniteDimension

/-!
# A Riemannian metric in a chart onto `ℝ³`

In a chart `k` onto `ℝ³` that lies inside a chart of the atlas, a metric is a function of class
`C²` with values in the bilinear forms on `ℝ³` (`contDiff_chartMetric`). It is symmetric and
positive definite, and it gives the length of the velocity of a curve (`chartMetric_vel`).

Archimedean step: T2 contDiff_chartMetric
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- The metric `G` in the chart `k`. -/
def chartMetric (G : Metric2 I M) (k : OpenPartialHomeomorph M R3) (z : R3) :
    R3 →L[ℝ] R3 →L[ℝ] ℝ :=
  ContinuousLinearMap.bilinearComp (E := KhesinCorrected.E3) (F := KhesinCorrected.E3)
    (G (k.symm z)) (mfderiv 𝓘(ℝ, R3) I k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z)

variable {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}

lemma chartMetric_apply (z v w : R3) : chartMetric G k z v w =
    G (k.symm z) (mfderiv 𝓘(ℝ, R3) I k.symm z v) (mfderiv 𝓘(ℝ, R3) I k.symm z w) := rfl

lemma chartMetric_symm (hG : IsMetric G) (z v w : R3) :
    chartMetric G k z v w = chartMetric G k z w v := hG.symm _ _ _

lemma metric_congr (G : Metric2 I M) {p q : M} (h : p = q) (v w : KhesinCorrected.E3) :
    G p (v : TangentSpace I p) (w : TangentSpace I p) =
      G q (v : TangentSpace I q) (w : TangentSpace I q) := by subst h; rfl

lemma chartMetric_pos (hG : IsMetric G) (hk : SmoothChart I k) (z v : R3) (hv : v ≠ 0) :
    0 < chartMetric G k z v v := by
  refine hG.pos _ _ fun h => hv ?_
  have h1 := hk.comp_symm z v
  exact h1.symm.trans ((congrArg (mfderiv I 𝓘(ℝ, R3) k (k.symm z)) h).trans (map_zero _))

variable [IsManifold I ∞ M]

/-- The coefficients of the metric in the chart. -/
lemma contDiff_coeff (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    (v w : R3) : ContDiff ℝ 2 fun z => chartMetric G k z v w := by
  let F : R3 → KhesinCorrected.E3 := fun z => extChartAt I x₀ (k.symm z)
  let cf : Fin 3 → Fin 3 → KhesinCorrected.E3 → ℝ := fun i j u =>
    G ((extChartAt I x₀).symm u) (chartVec x₀ u (ee i)) (chartVec x₀ u (ee j))
  have h1 : ∀ i j, ContDiff ℝ 2 fun z => cf i j (F z) := fun i j =>
    contDiff_iff_contDiffAt.2 fun z =>
      ContDiffAt.comp (g := cf i j) (f := F) z (((hG.smooth x₀ (ee i) (ee j)).of_le
        (WithTop.coe_le_coe.2 le_top)).contDiffAt (hx.nhds z)) hx.smooth.contDiffAt
  have h2 : ∀ u : R3, ContDiff ℝ 2 fun z => fderiv ℝ F z u := fun u =>
    ((hx.smooth_top.of_le (WithTop.coe_le_coe.2 le_top : (3 : WithTop ℕ∞) ≤ ∞)).fderiv_right
      (m := 2) (by norm_num)).clm_apply contDiff_const
  have h3 : ∀ (u : R3) (i : Fin 3), ContDiff ℝ 2 fun z => (fderiv ℝ F z u) i := fun u i =>
    (contDiff_piLp 2).1 (h2 u) i
  have e : (fun z => chartMetric G k z v w) = fun z => ∑ i, ∑ j,
      (fderiv ℝ F z v) i * (fderiv ℝ F z w) j * cf i j (F z) := by
    funext z
    have ha : ∀ u : R3, (mfderiv 𝓘(ℝ, R3) I k.symm z u : KhesinCorrected.E3) =
        ∑ i, (fderiv ℝ F z u) i • (chartVec (I := I) x₀ (F z) (ee i) : KhesinCorrected.E3) :=
      fun u => by
        have h4 : (mfderiv 𝓘(ℝ, R3) I k.symm z u : KhesinCorrected.E3) =
            chartVec (I := I) x₀ (F z) (fderiv ℝ F z u) := mfderiv_symm_eq hk x₀ (hx.mem z) u
        rw [h4]
        conv_lhs => rw [eq_sum_ee (fderiv ℝ F z u)]
        rw [Fin.sum_univ_three, Fin.sum_univ_three, chartVec_add, chartVec_add, chartVec_smul,
          chartVec_smul, chartVec_smul]
    have h5 : k.symm z = (extChartAt I x₀).symm (F z) :=
        ((extChartAt I x₀).left_inv (hx.mem z)).symm
    rw [chartMetric_apply, metric_congr G h5, ha v, ha w]
    simp only [cf]
    have h6 : ∀ (B : KhesinCorrected.E3 →L[ℝ] KhesinCorrected.E3 →L[ℝ] ℝ) (a b : Fin 3 → ℝ)
        (f : Fin 3 → KhesinCorrected.E3), B (∑ i, a i • f i) (∑ j, b j • f j) =
          ∑ i, ∑ j, a i * b j * B (f i) (f j) := fun B a b f => by
      simp only [map_sum, map_smul, ContinuousLinearMap.sum_apply, ContinuousLinearMap.smul_apply,
        smul_eq_mul, Finset.mul_sum, mul_assoc]
      exact Finset.sum_comm.trans (Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _
          => by
        ring)
    exact h6 (G ((extChartAt I x₀).symm (F z))) _ _ fun i => chartVec x₀ (F z) (ee i)
  rw [e]
  exact ContDiff.sum fun i _ => ContDiff.sum fun j _ => ((h3 v i).mul (h3 w j)).mul (h1 i j)

/-- **The metric in the chart is of class `C²`.** -/
theorem contDiff_chartMetric (hG : IsMetric G) (hk : SmoothChart I k) {x₀ : M}
    (hx : InChart I k x₀) : ContDiff ℝ 2 (chartMetric G k) := by
  refine contDiff_clm_apply_iff.2 fun v => contDiff_clm_apply_iff.2 fun w => ?_
  exact contDiff_coeff hG hk hx v w

omit [IsManifold I ∞ M] in
/-- The square of the speed of a curve, in the chart. -/
lemma chartMetric_vel (hk : SmoothChart I k) {b : ℝ → M} {t : ℝ}
    (hb : MDifferentiableAt 𝓘(ℝ, ℝ) I b t)
    (hs : b t ∈ k.source) : G (b t) (vel b t) (vel b t) =
      chartMetric G k (k (b t)) (deriv (fun t => k (b t)) t) (deriv (fun t => k (b t)) t) := by
  have h1 := deriv_chart hk hb hs
  have h2 := hk.symm_comp hs (vel b t)
  rw [← h1] at h2
  rw [chartMetric_apply]
  have h3 := metric_congr G (k.left_inv hs)
    (mfderiv 𝓘(ℝ, R3) I k.symm (k (b t)) (deriv (fun t => k (b t)) t))
    (mfderiv 𝓘(ℝ, R3) I k.symm (k (b t)) (deriv (fun t => k (b t)) t))
  rw [h3]
  exact congrArg (fun v : KhesinCorrected.E3 => G (b t) (v : TangentSpace I (b t))
    (v : TangentSpace I (b t))) h2.symm

end

end MathlibExt.KhesinClosed
