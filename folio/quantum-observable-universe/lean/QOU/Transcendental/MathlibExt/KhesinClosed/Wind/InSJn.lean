import QOU.Transcendental.MathlibExt.KhesinClosed.Wind.InSRev

/-!
# The linking number with a loop, as an additive function of curves: `InS.jn`

One step towards `exists_wind`; see `Wind.lean`.

Archimedean step: T1 InS.jn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

omit [ChartedSpace H M] in
lemma InS.jn {S : Set M} {e e' : ℝ → M} (h : InS S e) (h' : InS S e') (he : e 1 = e' 0) :
    InS S (jn e e') := by
  refine ⟨?_, jn_mem h.2 h'.2⟩
  have h1 : ContinuousOn (KhesinClosed.jn e e') (Icc 0 (1 / 2)) :=
    (h.1.comp (f := fun s : ℝ => 2 * s) (by fun_prop) fun s hs =>
      ⟨by linarith [hs.1], by linarith [hs.2]⟩).congr fun s hs => jn_left _ _ hs.2
  have h2 : ContinuousOn (KhesinClosed.jn e e') (Icc (1 / 2) 1) :=
    (h'.1.comp (f := fun s : ℝ => 2 * s - 1) (by fun_prop) fun s hs =>
      ⟨by linarith [hs.1], by linarith [hs.2]⟩).congr fun s hs => jn_right he hs.1
  rw [← Icc_union_Icc_eq_Icc (show (0 : ℝ) ≤ 1 / 2 by norm_num) (by norm_num)]
  exact h1.union_of_isClosed h2 isClosed_Icc isClosed_Icc

end MathlibExt.KhesinClosed
