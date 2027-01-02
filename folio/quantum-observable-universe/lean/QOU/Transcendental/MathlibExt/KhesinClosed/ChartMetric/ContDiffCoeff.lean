import QOU.Transcendental.MathlibExt.KhesinClosed.ChartMetric.ChartMetricPos

/-!
# A Riemannian metric in a chart onto `ℝ³`: `contDiff_coeff`

One step towards `chartMetric_vel`; see `ChartMetric.lean`.

Archimedean step: T2 contDiff_coeff
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {k : OpenPartialHomeomorph M R3}
variable [IsManifold I ∞ M]

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false in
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

end

end MathlibExt.KhesinClosed
