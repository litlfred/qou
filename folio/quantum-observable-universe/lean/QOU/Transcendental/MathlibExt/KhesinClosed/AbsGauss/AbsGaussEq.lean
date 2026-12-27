import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.AbsGaussRevLeft

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `absGauss_eq`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 absGauss_eq
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  [ChartedSpace H M]

omit [ChartedSpace H M] in
lemma absGauss_eq (R : ℝ) {a : ℝ → M} (ha : ContinuousOn a (Icc 0 1)) (e : ℝ → M) :
    absGauss k R a e = ∫⁻ s in inBall k R a, gaussL k e (a s) (deriv (fun t => k (a t)) s) := by
  have hm := measurableSet_inBall k R ha
  have h1 : inBall k R a = Icc 0 1 ∩ inBall k R a := (inter_eq_right.2 fun s hs => hs.1).symm
  rw [h1, inter_comm, ← Measure.restrict_restrict hm, ← lintegral_indicator hm]
  refine setLIntegral_congr_fun measurableSet_Icc fun s hs => ?_
  by_cases h : a s ∈ chartBall k R
  · have h2 : s ∈ inBall k R a := ⟨hs, h⟩
    beta_reduce
    rw [indicator_of_mem h, indicator_of_mem h2]
  · have h2 : s ∉ inBall k R a := fun h3 => h h3.2
    beta_reduce
    rw [indicator_of_notMem h, indicator_of_notMem h2]

end

end

end MathlibExt.KhesinClosed
