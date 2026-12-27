import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.RungBInt

/-!
# The mean of the absolute Gauss integral of a curve and a random segment: `rung_right`

One step towards `rung_left`; see `RungMean.lean`.

Archimedean step: T2 rung_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
variable [IsManifold I ∞ M]

/-- **The absolute Gauss integral of a curve and a segment.** -/
theorem rung_right {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, PiecewiseC1 I a 1 → ∀ A : ℝ,
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ chartCBall l R →
        ‖deriv (fun t => l (a t)) s‖ ≤ A) → ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
          (∀ t ∈ Icc (0 : ℝ) 1, cseg k q m t ∈ chartCBall l R) →
            absGauss l R a (cseg k q m) ≤ C * (ENNReal.ofReal A + rungB k r a q m) := by
  obtain ⟨C, hC, h⟩ := exists_rung_point hk hl hkx hlx hr R
  refine ⟨C, hC, fun a ha A hA q m hq hm hin => ?_⟩
  rw [← rungB_int k r A a q m C hC]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hA, ae_mdifferentiableAt_of_piecewise ha] with s h1 h2 hs
  by_cases hsl : a s ∈ chartBall l R
  · rw [indicator_of_mem hsl]
    have hsl' : a s ∈ chartCBall l R := ⟨hsl.1, (show nrm (l (a s)) < R from hsl.2).le⟩
    exact setLIntegral_mono' measurableSet_Icc fun t ht =>
      h a q m hq hm A s (h2 hs) hsl' (h1 hs hsl') t ht (hin t ht)
  · rw [indicator_of_notMem hsl]; exact zero_le _

end

end MathlibExt.KhesinClosed
