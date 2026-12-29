import QOU.Transcendental.MathlibExt.KhesinClosed.LinkSymmetry

/-!
# The linking number with a loop, as an additive function of curves: `InS.rev`

One step towards `exists_wind`; see `Wind.lean`.

Archimedean step: T1 InS.rev
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- `e` is a continuous curve in `S`. -/
def InS (S : Set M) (e : ℝ → M) : Prop := ContinuousOn e (Icc 0 1) ∧ ∀ t ∈ Icc (0 : ℝ) 1, e t ∈ S

omit [ChartedSpace H M] in
lemma InS.rev {S : Set M} {e : ℝ → M} (h : InS S e) : InS S (rev 1 e) :=
  ⟨h.1.comp (by fun_prop) fun t ht => ⟨by linarith [ht.2], by linarith [ht.1]⟩, rev_mem h.2⟩

end MathlibExt.KhesinClosed
