import QOU.Transcendental.MathlibExt.KhesinClosed.BrokenChords
import QOU.Transcendental.MathlibExt.KhesinClosed.LinkMeasurable
import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitSplit

/-!
# The choice of the middle points: `sg_mem`

One step towards `exists_middle`; see `MiddlePoint.lean`.

Archimedean step: T2 sg_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The middle point. -/
def mid (A B w : R3) : R3 := A + w 0 • B

/-- The segment from `p` to `q`. -/
def sg (p q : R3) (t : ℝ) : R3 := p + t • (q - p)

lemma sg_mem (p q : R3) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : sg p q t ∈ segment ℝ p q := by
  rw [segment_eq_image']; exact ⟨t, ht, rfl⟩

end

end MathlibExt.KhesinClosed
