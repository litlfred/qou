import QOU.Transcendental.MathlibExt.MfderivEqFderiv
import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge.IsGaugeChart

/-!
# Gauges: ways to measure the speed of a curve: `IsGauge.near`

One step towards `isGauge_len`; see `Gauge.lean`.

Archimedean step: T1 IsGauge.near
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

/-- Near a point of an extended chart. -/
lemma IsGauge.near {x₀ : M} {u₀ : KhesinCorrected.E3} (hu : (extChartAt I x₀).target ∈ 𝓝 u₀) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ᶠ u in 𝓝 u₀, ∀ v : KhesinCorrected.E3,
      ℓ ((extChartAt I x₀).symm u) (chartVec x₀ u v) ≤ C * ‖v‖ := by
  haveI : IsManifold I 1 M := IsManifold.of_le (n := ∞) (one_le_two.trans two_le_infty)
  let e := extChartAt I x₀
  obtain ⟨k, hk, hpk, -⟩ := exists_smoothChart (hI (e.symm u₀)) (univ_mem (α := M))
  have hsymm : ∀ {u}, e.target ∈ 𝓝 u → ContMDiffAt 𝓘(ℝ, KhesinCorrected.E3) I 1 e.symm u :=
    fun h => (contMDiffOn_extChartAt_symm x₀).contMDiffAt h
  have hf : ContDiffAt ℝ 1 (fun u => k (e.symm u)) u₀ :=
    contMDiffAt_iff_contDiffAt.1 ((hk.smooth.contMDiffAt (k.open_source.mem_nhds hpk)).comp u₀
      (hsymm hu))
  obtain ⟨C, hC, h1⟩ := eventually_fderiv_le hf
  obtain ⟨D, hD, h2⟩ := hℓ.bound k hk (k (e.symm u₀))
  refine ⟨D * (3 * C), by positivity, ?_⟩
  filter_upwards [h1, hf.continuousAt.eventually h2, (hsymm hu).continuousAt.eventually
    (k.open_source.mem_nhds hpk), eventually_mem_nhds_iff.2 hu] with u h3 h4 h5 h6 v
  have h7 : range I ∈ 𝓝 u := mem_of_superset h6 (extChartAt_target_subset_range x₀)
  have h8 : (mfderiv I 𝓘(ℝ, R3) k (e.symm u) (chartVec x₀ u v) : R3) =
      fderiv ℝ (fun u => k (e.symm u)) u v := by
    unfold chartVec
    rw [mfderivWithin_of_mem_nhds h7, ← mfderiv_eq_fderiv_model]
    exact (congrArg (fun T => T v) (mfderiv_comp u (hk.mdiff h5)
      ((hsymm h6).mdifferentiableAt one_ne_zero))).symm
  have h9 := h4 (mfderiv I 𝓘(ℝ, R3) k (e.symm u) (chartVec x₀ u v))
  rw [hk.symm_comp h5] at h9
  refine (gauge_congr ℓ (k.left_inv h5) _).symm.le.trans (h9.trans ?_)
  rw [mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ hD
  rw [h8]
  refine (nrm_le _).trans ?_
  have h10 := (fderiv ℝ (fun u => k (e.symm u)) u).le_of_opNorm_le h3 v
  linarith

end

end MathlibExt.KhesinClosed
