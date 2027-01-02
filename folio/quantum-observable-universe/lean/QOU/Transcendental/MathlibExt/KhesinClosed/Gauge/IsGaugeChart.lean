import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.EventuallyFderivLe

/-!
# Gauges: ways to measure the speed of a curve: `isGauge_chart`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 isGauge_chart
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- **The length in one chart is a gauge.** -/
theorem isGauge_chart [T2Space M] {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) (R : ℝ) :
    IsGauge (chartGauge (I := I) k R) where
  nonneg := fun x v => mul_nonneg (indicator_nonneg (fun _ _ => zero_le_one) x) (nrm_nonneg _)
  smul := fun x c v => by
    unfold chartGauge
    rw [map_smul]
    have h1 : nrm (c • (mfderiv I 𝓘(ℝ, R3) k x v : R3)) = |c| * nrm
        (mfderiv I 𝓘(ℝ, R3) k x v : R3) :=
      nrm_smul _ _
    rw [show nrm ((c • mfderiv I 𝓘(ℝ, R3) k x v : R3)) = _ from h1]
    ring
  bound := fun k' hk' z₀ => by
    by_cases hz : k'.symm z₀ ∈ k.source
    · obtain ⟨C, hC, h1⟩ := eventually_fderiv_le (contDiffAt_change hk hk' hz)
      refine ⟨3 * C, by positivity, ?_⟩
      filter_upwards [h1, hk'.smooth_symm.continuous.continuousAt.eventually
        (k.open_source.mem_nhds hz)] with z h2 h3 v
      have h4 : (mfderiv I 𝓘(ℝ, R3) k (k'.symm z) (mfderiv 𝓘(ℝ, R3) I k'.symm z v) : R3) =
          fderiv ℝ (fun z => k (k'.symm z)) z v := by
        rw [← mfderiv_eq_fderiv_model]
        exact (congrArg (fun T => T v) (mfderiv_comp z (hk.mdiff h3) (hk'.mdiff_symm z))).symm
      have h5 : nrm (fderiv ℝ (fun z => k (k'.symm z)) z v) ≤ 3 * C * nrm v := by
        refine (nrm_le _).trans ?_
        have h6 := (fderiv ℝ (fun z => k (k'.symm z)) z).le_opNorm v
        have h7 := mul_le_mul h2 (norm_le_nrm v) (norm_nonneg _) hC
        linarith
      unfold chartGauge
      rw [h4]
      refine (mul_le_of_le_one_left (nrm_nonneg _) ?_).trans h5
      exact indicator_le_self' (fun _ _ => zero_le_one) _
    · refine ⟨0, le_rfl, ?_⟩
      have h1 : IsCompact {z : R3 | nrm z ≤ R} := by
        refine Metric.isCompact_of_isClosed_isBounded
          (isClosed_le continuous_nrm continuous_const) ?_
        exact (Metric.isBounded_closedBall (x := (0 : R3)) (r := R)).subset fun z hz =>
          mem_closedBall_zero_iff.2 ((norm_le_nrm z).trans hz)
      have h2 : IsClosed (k.symm '' {z : R3 | nrm z ≤ R}) :=
        (h1.image hk.smooth_symm.continuous).isClosed
      have h3 : k'.symm z₀ ∉ k.symm '' {z : R3 | nrm z ≤ R} := fun ⟨w, _, hw⟩ =>
        hz (hw ▸ hk.symm_mem w)
      filter_upwards [hk'.smooth_symm.continuous.continuousAt.eventually
        (h2.isOpen_compl.mem_nhds h3)] with z h4 v
      unfold chartGauge
      rw [indicator_of_notMem, zero_mul, zero_mul]
      exact fun h5 => h4 ⟨k (k'.symm z), h5.2, k.left_inv h5.1⟩

end

end MathlibExt.KhesinClosed
