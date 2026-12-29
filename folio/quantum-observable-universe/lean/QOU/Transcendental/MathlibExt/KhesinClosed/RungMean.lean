import QOU.Transcendental.MathlibExt.KhesinClosed.RungMean.RungRight

/-!
# The mean of the absolute Gauss integral of a curve and a random segment

The absolute Gauss integral of a curve `a` and the segment from `q` to `m` of the chart `k` is at
most `C (1 + rungB)`, in either order (`rung_right`, `rung_left`). The mean of `rungB` over `m` is
at most a constant times the integral `swing`, which measures how `a` turns around `q`
(`rungB_mean`).

Archimedean step: T2 rung_left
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

/-- **The absolute Gauss integral of a segment and a curve.** -/
theorem rung_left {k l : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    (hl : SmoothChart I l) {x₀ x₁ : M} (hkx : InChart I k x₀) (hlx : InChart I l x₁) {r : ℝ}
    (hr : 1 ≤ r) (R : ℝ) : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ a : ℝ → M, PiecewiseC1 I a 1 → ∀ A : ℝ,
      (∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → ‖deriv (fun t => l (a t)) s‖ ≤ A) →
        (∀ s ∈ Icc (0 : ℝ) 1, a s ∈ chartCBall l R) → ∀ q m : R3, nrm q ≤ r → nrm m ≤ r →
          absGauss l R (cseg k q m) a ≤ C * (ENNReal.ofReal A + rungB k r a q m) := by
  obtain ⟨C, hC, h⟩ := exists_rung_point hk hl hkx hlx hr R
  refine ⟨C, hC, fun a ha A hA hin q m hq hm => ?_⟩
  have hac := continuousOn_of_piecewise ha
  have hS := measurableSet_inCBall hk (r + 1) hac
  obtain ⟨κ, hκ, hκa⟩ := exists_measurable_near (r + 1) hac
  set S := Icc (0 : ℝ) 1 ∩ a ⁻¹' chartCBall k (r + 1)
  let v : ℝ → R3 := deriv fun t => k (a t)
  have hv : Measurable v := measurable_deriv _
  let U : ℝ → ℝ → ℝ≥0∞ := fun s t => C * (ENNReal.ofReal A +
    S.indicator (fun s => rungU (κ s - q) (v s) (m - q) t) s)
  have hU : Measurable fun p : ℝ × ℝ => U p.1 p.2 := by
    have h1 : Measurable fun p : ℝ × ℝ => rungU (κ p.1 - q) (v p.1) (m - q) p.2 :=
      measurable_rungU ((hκ.comp measurable_fst).sub_const q) (hv.comp measurable_fst)
        measurable_const measurable_snd
    exact ((h1.indicator (measurable_fst hS)).const_add _).const_mul _
  have hUe : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t, U s t = C * (ENNReal.ofReal A +
      (chartCBall k (r + 1)).indicator (fun x =>
        rungU (k x - q) (deriv (fun t => k (a t)) s) (m - q) t) (a s)) := fun s hs t => by
    by_cases h1 : a s ∈ chartCBall k (r + 1)
    · have h2 : s ∈ S := ⟨hs, h1⟩
      simp only [U]; rw [indicator_of_mem h1, indicator_of_mem h2, hκa s h2]
    · have h2 : s ∉ S := fun h => h1 h.2
      simp only [U]; rw [indicator_of_notMem h1, indicator_of_notMem h2]
  calc absGauss l R (cseg k q m) a
      ≤ ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ s in Icc (0 : ℝ) 1, U s t := by
        refine setLIntegral_mono' measurableSet_Icc fun t ht => ?_
        by_cases htl : cseg k q m t ∈ chartBall l R
        · beta_reduce
          rw [indicator_of_mem htl]
          have htl' : cseg k q m t ∈ chartCBall l R :=
            ⟨htl.1, (show nrm (l (cseg k q m t)) < R from htl.2).le⟩
          refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
          filter_upwards [hA, ae_mdifferentiableAt_of_piecewise ha] with s h1 h2 hs
          rw [hUe s hs, gauss_symm]
          exact h a q m hq hm A s (h2 hs) (hin s hs) (h1 hs) t ht htl'
        · beta_reduce
          rw [indicator_of_notMem htl]; exact zero_le _
    _ = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, U s t :=
        lintegral_lintegral_swap (hU.comp measurable_swap).aemeasurable
    _ = _ := by
        rw [← rungB_int k r A a q m C hC]
        exact setLIntegral_congr_fun measurableSet_Icc fun s hs => lintegral_congr fun t =>
          hUe s hs t

end

end MathlibExt.KhesinClosed
