import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.MemTrc

/-!
# The linking number of a loop with a closed orbit: `tm_mem`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 tm_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- The time of the unit loop `j`: one, and for the last loop the remaining time. -/
def tm (T : ℝ) (N j : ℕ) : ℝ := if j < N then 1 else T - N

lemma tm_mem {T : ℝ} {N : ℕ} (h1 : (N : ℝ) < T) (h2 : T ≤ N + 1) (j : ℕ) :
    tm T N j ∈ Icc (0 : ℝ) 1 := by
  unfold tm; split_ifs
  exacts [⟨zero_le_one, le_rfl⟩, ⟨by linarith, by linarith⟩]

end

end MathlibExt.KhesinClosed
