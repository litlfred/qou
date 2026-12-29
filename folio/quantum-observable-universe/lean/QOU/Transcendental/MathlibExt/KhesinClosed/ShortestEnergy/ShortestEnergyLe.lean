import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ShortestBound

/-!
# Shortest geodesics have the smallest energy in a chart: `Shortest.energy_le`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 Shortest.energy_le
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable {G : Metric2 I M} {c : ℝ → M} {x y : M}
variable [IsManifold I ∞ M] [T2Space M]

/-- The inequality for one variation. -/
lemma Shortest.energy_le (hG : IsMetric G) (h : Shortest G c x y)
    {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k) {x₀ : M} (hx : InChart I k x₀)
    {a b : ℝ} (h0 : 0 ≤ a) (hab : a < b) (h1 : b ≤ 1) (hs : ∀ t ∈ Icc a b, c t ∈ k.source)
    {φ φ' : ℝ → R3} (hφ : ∀ t, HasDerivAt φ (φ' t) t) (hφ' : Continuous φ') (ha : φ a = 0)
    (hb : φ b = 0) :
    ∫ t in a..b, chartMetric G k (k (c t)) (deriv (fun t => k (c t)) t)
        (deriv (fun t => k (c t)) t) ≤
      ∫ t in a..b, chartMetric G k (k (c t) + φ t) (deriv (fun t => k (c t)) t + φ' t)
        (deriv (fun t => k (c t)) t + φ' t) := by
  have hcm := contDiff_chartMetric hG hk hx
  obtain ⟨hw, S, hSc, hS⟩ := chart_regular hk h.path.2.2 h0 h1 hs
  obtain ⟨B, hB⟩ := h.bound hG hk hx h0 h1 hs
  obtain ⟨D, hD⟩ := isCompact_Icc.exists_bound_of_continuousOn hw
  have hφc : Continuous φ := continuous_iff_continuousAt.2 fun t => (hφ t).continuousAt
  obtain ⟨Y, hY⟩ := (isCompact_Icc (a := a) (b := b)).exists_bound_of_continuousOn
    (hφc.prodMk hφ').continuousOn
  have hφ1 : ContDiff ℝ 1 φ := contDiff_one_iff_deriv.2
    ⟨fun t => (hφ t).differentiableAt, by rwa [show deriv φ = φ' from funext fun t => (hφ t).deriv]⟩
  -- the energy density of the new curve
  let X : ℝ → R3 × R3 := fun t => (k (c t) + φ t, deriv (fun t => k (c t)) t + φ' t)
  have hXm : AEStronglyMeasurable X (volume.restrict (Ioc a b)) :=
    (((hw.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc).add
      hφc.aestronglyMeasurable).prodMk
        ((measurable_deriv _).aestronglyMeasurable.add hφ'.aestronglyMeasurable)
  have hXB : ∀ᵐ t : ℝ, t ∈ Ioc a b → ‖X t‖ ≤ max (D + Y) (B + Y) := by
    filter_upwards [hB] with t h2 ht
    have h3 := hY t (Ioc_subset_Icc_self ht)
    exact max_le_max ((norm_add_le _ _).trans (add_le_add (hD t (Ioc_subset_Icc_self ht))
      ((le_max_left _ _).trans h3))) ((norm_add_le _ _).trans (add_le_add (h2 ht)
        ((le_max_right _ _).trans h3)))
  let F : R3 × R3 → ℝ := fun p => chartMetric G k p.1 p.2 p.2
  have hF : Continuous F :=
    ((hcm.continuous.comp continuous_fst).clm_apply continuous_snd).clm_apply continuous_snd
  have hq := integrable_of_bdd hXm hXB hF
  have hq' := integrable_of_bdd hXm hXB (Real.continuous_sqrt.comp hF)
  refine energy_of_length hab ENNReal.toReal_nonneg hq hq'
    (fun t => chartMetric_nonneg hG hk _ _) (h.energy hk h0 h1 hs hG) ?_
  -- the length of the new curve
  have hp := isPath_patch hk h.path h0 h1 hs hφ1 ha hb
  rw [ENNReal.ofReal_toReal h.finite]
  refine (h.length_le hp h0 h1 fun t ht => patch_out hs ha hb ht).trans (le_of_eq ?_)
  refine lintegral_congr_ae ((ae_restrict_iff' measurableSet_Ioc).2 ?_)
  have hbn : ∀ᵐ t : ℝ, t ≠ b := (countable_singleton b).ae_notMem _
  filter_upwards [ae_mdifferentiableAt_of_piecewise hp.2.2, hbn, hSc.ae_notMem _] with t h2 h3 h4 ht
  have ht' : t ∈ Ioo a b := ⟨ht.1, lt_of_le_of_ne ht.2 h3⟩
  have e1 : ∀ᶠ r in 𝓝 t, k (patch k c a b φ r) = k (c r) + φ r := by
    filter_upwards [Ioo_mem_nhds ht'.1 ht'.2] with r hr
    rw [patch_mem (Ioo_subset_Icc_self hr), hk.right_inv]
  have e2 : deriv (fun r => k (patch k c a b φ r)) t = deriv (fun t => k (c t)) t + φ' t := by
    rw [Filter.EventuallyEq.deriv_eq e1]
    exact (((hS t ⟨ht', h4⟩).differentiableAt one_ne_zero).hasDerivAt.add (hφ t)).deriv
  have hsrc : patch k c a b φ t ∈ k.source := by
    rw [patch_mem (Ioo_subset_Icc_self ht')]; exact hk.symm_mem _
  refine congrArg ENNReal.ofReal ?_
  rw [len, chartMetric_vel hk (h2 ⟨h0.trans ht.1.le, ht.2.trans h1⟩) hsrc, e2, e1.self_of_nhds]

end

end MathlibExt.KhesinClosed
