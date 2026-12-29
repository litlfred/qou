import QOU.Transcendental.MathlibExt.KhesinClosed.MiddlePoint.SgMem

/-!
# The choice of the middle points: `chord_mem`

One step towards `exists_middle`; see `MiddlePoint.lean`.

Archimedean step: T2 chord_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The broken chord as a curve. -/
def chord (u m v : R3) : ℝ → R3 := jn (sg u m) (sg m v)

lemma chord_mem (u m v : R3) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : chord u m v t ∈ brokenChord u m v :=
  jn_mem (A := brokenChord u m v) (fun _ hs => Or.inl (sg_mem _ _ hs))
    (fun _ hs => Or.inr (segment_symm ℝ m v ▸ sg_mem _ _ hs)) t ht

end

end MathlibExt.KhesinClosed
