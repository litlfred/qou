import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.ChartRegular

/-!
# Shortest geodesics have the smallest energy in a chart: `Shortest.energy`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 Shortest.energy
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

omit [IsManifold I ∞ M] [T2Space M] in
/-- The squared speed in the chart, at almost every time. -/
lemma Shortest.energy (h : Shortest G c x y) {k : OpenPartialHomeomorph M R3}
    (hk : SmoothChart I k) {a b : ℝ} (h0 : 0 ≤ a) (h1 : b ≤ 1)
    (hs : ∀ t ∈ Icc a b, c t ∈ k.source) (hG : IsMetric G) :
    ∀ᵐ t : ℝ, t ∈ Ioc a b → chartMetric G k (k (c t)) (deriv (fun t => k (c t)) t)
      (deriv (fun t => k (c t)) t) = (curveLength G c).toReal ^ 2 := by
  filter_upwards [h.speed, ae_mdifferentiableAt_of_piecewise h.path.2.2] with t h2 h3 ht
  have ht' : t ∈ Icc (0 : ℝ) 1 := ⟨h0.trans ht.1.le, ht.2.trans h1⟩
  have h4 : 0 ≤ G (c t) (vel c t) (vel c t) := by
    by_cases h5 : vel (I := I) c t = 0
    · rw [h5]; simp
    · exact (hG.pos _ _ h5).le
  rw [← chartMetric_vel hk (h3 ht') (hs t (Ioc_subset_Icc_self ht)), ← h2 ht']
  exact ((congrArg (· ^ 2) (ENNReal.toReal_ofReal (Real.sqrt_nonneg _))).trans
    (Real.sq_sqrt h4)).symm

end

end MathlibExt.KhesinClosed
