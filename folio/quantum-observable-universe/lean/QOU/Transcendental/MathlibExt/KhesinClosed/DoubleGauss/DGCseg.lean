import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.DGLeDbl

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `dG_cseg`

One step towards `dG_geodesics`; see `DoubleGauss.lean`.

Archimedean step: T1 Tonelli's theorem for two curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **The bound for a segment.** -/
theorem dG_cseg {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, PiecewiseC1 I a 1 → ∀ A : ℝ,
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ l.source → nrm (l (a s)) ≤ R →
        nrm (deriv (fun t => l (a t)) s) ≤ A) → ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
          dG l R a (cseg k q m) ≤ C * (ENNReal.ofReal A + rungB k r a q m) := by
  obtain ⟨C, hC, h⟩ := exists_rung_point hk hl hkx hlx hr R
  refine ⟨C, hC, fun a ha A hA q m hq hm => ?_⟩
  rw [← rungB_int k r A a q m C hC]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hA, ae_mdifferentiableAt_of_piecewise ha] with s h1 h2 hs
  refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
  by_cases hx : a s ∈ chartBall l R
  · by_cases hy : cseg k q m t ∈ chartBall l R
    · have hx' : a s ∈ chartCBall l R := ⟨hx.1, le_of_lt (show nrm (l (a s)) < R from hx.2)⟩
      have hy' : cseg k q m t ∈ chartCBall l R :=
        ⟨hy.1, le_of_lt (show nrm (l (cseg k q m t)) < R from hy.2)⟩
      rw [gD_of_mem hx hy]
      exact h a q m hq hm A s (h2 hs) hx' ((norm_le_nrm _).trans (h1 hs hx'.1 hx'.2)) t ht hy'
    · rw [gD_right hy]; exact zero_le _
  · rw [gD_left hx]; exact zero_le _

end

end

end MathlibExt.KhesinClosed
