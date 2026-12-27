import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.ExistsMeasurableGD

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `dG_symm`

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

/-- **The integral is symmetric.** -/
theorem dG_symm {a b : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (hb : ContinuousOn b (Icc 0 1)) :
    dG k R a b = dG k R b a := by
  obtain ⟨F, hF, h⟩ := exists_measurable_gD (k := k) (R := R) ha hb
  calc dG k R a b = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, F (s, t) :=
        setLIntegral_congr_fun measurableSet_Icc fun s hs =>
          setLIntegral_congr_fun measurableSet_Icc fun t ht => (h s hs t ht).symm
    _ = ∫⁻ t in Icc (0 : ℝ) 1, ∫⁻ s in Icc (0 : ℝ) 1, F (s, t) :=
        lintegral_lintegral_swap (f := fun s t => F (s, t)) hF.aemeasurable
    _ = _ := setLIntegral_congr_fun measurableSet_Icc fun t ht =>
          setLIntegral_congr_fun measurableSet_Icc fun s hs => by
            rw [h s hs t ht, gD_symm]

end

end

end MathlibExt.KhesinClosed
