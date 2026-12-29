import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.DGEq

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `exists_measurable_gD`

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

variable {M : Type*} [MetricSpace M] {k : OpenPartialHomeomorph M R3} {R : ℝ}

/-- The integrand as a measurable function. -/
lemma exists_measurable_gD {a b : ℝ → M} (ha : ContinuousOn a (Icc 0 1))
    (hb : ContinuousOn b (Icc 0 1)) : ∃ F : ℝ × ℝ → ℝ≥0∞, Measurable F ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, F (s, t) =
        gD k R (a s) (deriv (fun t => k (a t)) s) (b t) (deriv (fun t => k (b t)) t) := by
  obtain ⟨E, hE, hEa⟩ := exists_measurable_near (k := k) R ha
  obtain ⟨E', hE', hEb⟩ := exists_measurable_near (k := k) R hb
  have hS := measurableSet_inBall k R ha
  have hS' := measurableSet_inBall k R hb
  have hG : Measurable fun p : ℝ × ℝ => ‖gauss (E p.1) (E' p.2) (deriv (fun t => k (a t)) p.1)
      (deriv (fun t => k (b t)) p.2)‖ₑ :=
    (measurable_gauss.comp (((hE.comp measurable_fst).prodMk (hE'.comp measurable_snd)).prodMk
      (((measurable_deriv _).comp measurable_fst).prodMk
        ((measurable_deriv _).comp measurable_snd)))).enorm
  refine ⟨(inBall k R a ×ˢ inBall k R b).indicator fun p => ‖gauss (E p.1) (E' p.2)
    (deriv (fun t => k (a t)) p.1) (deriv (fun t => k (b t)) p.2)‖ₑ,
      hG.indicator (hS.prod hS'), fun s hs t ht => ?_⟩
  by_cases h1 : a s ∈ chartBall k R
  · by_cases h2 : b t ∈ chartBall k R
    · have h3 : (s, t) ∈ inBall k R a ×ˢ inBall k R b := ⟨⟨hs, h1⟩, ⟨ht, h2⟩⟩
      rw [indicator_of_mem h3, gD_of_mem h1 h2]
      dsimp only
      rw [hEa s ⟨hs, h1.1, le_of_lt (show nrm (k (a s)) < R from h1.2)⟩,
        hEb t ⟨ht, h2.1, le_of_lt (show nrm (k (b t)) < R from h2.2)⟩]
    · rw [gD_right h2, indicator_of_notMem fun h => h2 h.2.2]
  · rw [gD_left h1, indicator_of_notMem fun h => h1 h.1.2]

end

end

end MathlibExt.KhesinClosed
