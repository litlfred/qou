import QOU.Transcendental.MathlibExt.KhesinClosed.KernelSpread.DerivCseg

/-!
# The kernel `1/r²` against a spread measure

The integral of the kernel `1/r²` of a chart ball over the manifold is bounded, uniformly in the
second point (`exists_kap_le`). So the same is true for the image of the measure under a map that
spreads it at most by a constant (`lintegral_kap_comp_le`). The absolute Gauss integral of two
segments of a chart is at most `1/2` (`absGauss_segment_le`).

Archimedean step: T2 absGauss_cseg_le Lipschitz map multiplies volumes by at most a constant
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
omit [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M]

/-- **The absolute Gauss integral of two segments of a chart is at most `1/2`.** -/
theorem absGauss_cseg_le {k : OpenPartialHomeomorph M R3} (hk : k.target = univ) (R : ℝ)
    (p q p' q' : R3) : absGauss k R (cseg k p q) (cseg k p' q') ≤ ENNReal.ofReal (1 / 2) := by
  refine le_trans ?_ (lintegral_lines_le p' p (q' - p') (q - p))
  unfold absGauss lineL
  refine (setLIntegral_le_lintegral _ _).trans (lintegral_mono fun s => ?_)
  refine (indicator_le_self' (fun _ _ => zero_le _) _).trans ?_
  unfold gaussL lineL
  refine (setLIntegral_le_lintegral _ _).trans (lintegral_mono fun t => ?_)
  beta_reduce
  rw [chart_cseg hk, chart_cseg hk, deriv_cseg hk, deriv_cseg hk, gauss_symm,
    Real.enorm_eq_ofReal_abs]

end

end MathlibExt.KhesinClosed
