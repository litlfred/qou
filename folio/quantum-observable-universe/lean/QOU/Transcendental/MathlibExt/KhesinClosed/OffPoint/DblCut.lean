import QOU.Transcendental.MathlibExt.KhesinClosed.OffPoint.MeanKap

/-!
# The mean of the kernel over two families of curves: `dbl_cut`

One step towards `mean_dbl_spread`; see `OffPoint.lean`.

Archimedean step: T2 dbl_cut
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [MeasurableSpace M] {ν : Measure M} {P Q : Type*} {m : M}
variable [BorelSpace M]
variable [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M] {μ : ThreeForm I M}

/-- The integral of the kernel over two curves. -/
def dbl (k : OpenPartialHomeomorph M R3) (R : ℝ) (a e : ℝ → M) : ℝ≥0∞ :=
  ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, kap k R (a s) (e t)

omit [BorelSpace M] [CompactSpace M] [IsManifold I ∞ M] [MeasurableSpace M] [ChartedSpace H M] in
lemma dbl_cut (k : OpenPartialHomeomorph M R3) (R : ℝ) (a e : ℝ → M) :
    dbl k R a e = ∫⁻ s in Icc (0 : ℝ) 1, ∫⁻ t in Icc (0 : ℝ) 1, kap k R (a (cut s)) (e (cut t)) :=
  setLIntegral_congr_fun measurableSet_Icc fun s hs => setLIntegral_congr_fun measurableSet_Icc
    fun t ht => by simp only [cut_eq hs, cut_eq ht]

end

end MathlibExt.KhesinClosed
