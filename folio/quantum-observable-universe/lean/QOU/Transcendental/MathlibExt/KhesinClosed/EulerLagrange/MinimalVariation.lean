import QOU.Transcendental.MathlibExt.KhesinClosed.EulerLagrange.MinimalIntegrableComp

/-!
# Curves of smallest energy satisfy the geodesic equation: `Minimal.variation`

One step towards `euler_lagrange`; see `EulerLagrange.lean`.

Archimedean step: T3 Minimal.variation
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set Filter Topology intervalIntegral
local notation "R3" => (Fin 3 → ℝ)

section general

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {g : E → E →L[ℝ] E →L[ℝ] ℝ}

section momentum

variable {a b : ℝ} {S : Set ℝ} {w w' : ℝ → E}

/-- The first variation in the direction of the vector `e`. -/
lemma Minimal.variation [FiniteDimensional ℝ E] (h : Minimal g a b S w w') (hab : a < b)
    (hg : ContDiff ℝ 2 g) (hs : ∀ x v w, g x v w = g x w v) (e : E) {k : ℝ → ℝ}
    (hk : Continuous k) (hk0 : ∫ t in a..b, k t = 0) :
    ∫ t in a..b, (fderiv ℝ g (w t) e (w' t) (w' t) * (∫ r in a..t, k r) +
      2 * g (w t) (w' t) e * k t) = 0 := by
  haveI : IsFiniteMeasure (volume.restrict (Ioc a b)) :=
    ⟨by rw [Measure.restrict_apply_univ]; exact measure_Ioc_lt_top⟩
  obtain ⟨B, hB⟩ := h.bound_pair
  let Hh : ℝ → ℝ := fun t => ∫ r in a..t, k r
  have hH : ∀ t, HasDerivAt Hh (k t) t := fun t =>
    intervalIntegral.integral_hasDerivAt_right (hk.intervalIntegrable _ _)
      (hk.stronglyMeasurableAtFilter _ _) hk.continuousAt
  have hHc : Continuous Hh := continuous_iff_continuousAt.2 fun t => (hH t).continuousAt
  have hyc : Continuous fun t => (Hh t • e, k t • e) := by fun_prop
  obtain ⟨Y, hY⟩ := (isCompact_Icc (a := a) (b := b)).exists_bound_of_continuousOn
    hyc.continuousOn
  have fv := first_variation (μ := volume.restrict (Ioc a b)) (contDiff_energy hg) h.meas_pair
    hyc.aestronglyMeasurable (B := max B Y) (hB.mono fun t ht => ht.trans (le_max_left _ _))
    ((ae_restrict_iff' measurableSet_Ioc).2 (Eventually.of_forall fun t ht =>
      (hY t (Ioc_subset_Icc_self ht)).trans (le_max_right _ _))) fun s => ?_
  · have h2 := fv.2
    rw [← intervalIntegral.integral_of_le hab.le] at h2
    rw [← h2]
    refine intervalIntegral.integral_congr fun t _ => ?_
    beta_reduce
    rw [fderiv_energy hg hs]
    simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul]
    change _ * Hh t + _ = _
    ring
  · have h3 := h.min (fun t => s • Hh t • e) (fun t => s • k t • e)
      (fun t => ((hH t).smul_const e).const_smul s) (by fun_prop)
      (by simp [Hh]) (by simp only [Hh, hk0, zero_smul, smul_zero])
    rw [intervalIntegral.integral_of_le hab.le, intervalIntegral.integral_of_le hab.le] at h3
    exact h3

end momentum

end general

end MathlibExt.KhesinClosed
