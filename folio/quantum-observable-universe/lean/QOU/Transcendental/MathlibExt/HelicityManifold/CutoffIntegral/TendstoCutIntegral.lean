import QOU.Transcendental.MathlibExt.HelicityManifold.CutoffIntegral.AeEqWall

/-!
# Cutoffs near the wall of a half space: `tendsto_cut_integral`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `tendsto_cut_integral`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff

namespace MathlibExt.HelicityManifold

local notation "V3" => EuclideanSpace ℝ (Fin 3)

lemma tendsto_cut_integral {U K : Set V3} (hK : IsCompact K) (hU : MeasurableSet U)
    (hU0 : ∀ u ∈ U, 0 < u 0) {P : V3 → ℝ} (hP : ContinuousOn P K) (hP0 : ∀ u ∉ K, P u = 0) :
    Tendsto (fun n => ∫ u in U, cut n (u 0) * P u) atTop (𝓝 (∫ u in U, P u)) := by
  have hPi : IntegrableOn P U := by
    simpa using integrableOn_cut hK (continuous_const (y := (1 : ℝ))) hP hP0
  refine tendsto_integral_of_dominated_convergence (fun u => |P u|)
    (fun n => (integrableOn_cut hK (contDiff_cut n).continuous hP hP0).aestronglyMeasurable)
    hPi.abs (fun n => Eventually.of_forall fun u => ?_) ?_
  · rw [Real.norm_eq_abs, abs_mul]
    refine mul_le_of_le_one_left (abs_nonneg _) ?_
    unfold cut
    rw [abs_of_nonneg (Real.smoothTransition.nonneg _)]
    exact Real.smoothTransition.le_one _
  · refine (ae_restrict_iff' hU).2 (Eventually.of_forall fun u hu => ?_)
    refine tendsto_const_nhds.congr' ?_
    have h1 : Tendsto (fun n : ℕ => 2 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    filter_upwards [h1.eventually (gt_mem_nhds (hU0 u hu))] with n (hn : 2 / ((n : ℝ) + 1) < u 0)
    have h2 : cut n (u 0) = 1 := by
      refine Real.smoothTransition.one_of_one_le ?_
      have h3 : 2 / ((n : ℝ) + 1) ≤ u 0 := hn.le
      rw [div_le_iff₀ (by positivity)] at h3
      linarith
    rw [h2, one_mul]

end MathlibExt.HelicityManifold
