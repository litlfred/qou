import QOU.Transcendental.MassTheory.DilogPartBWindowMeasure.WindowMemIoc

/-!
# `DilogPartBWindowMeasure`, step 2 of 4: `window_subset_iUnion`

Split from `QOU.Transcendental.MassTheory.DilogPartBWindowMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `DilogPartBWindowMeasure.lean`.

Archimedean step: T1 window_subset_iUnion
-/

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed

open Filter Topology Set MeasureTheory

variable {x q ε : ℝ}
/-- **The resonance window is contained in a countable union of explicit intervals.**
    `W(q,ε) := {x ∈ (0,1) : s − ⌊s⌋ < ε} ⊆ ⋃ n, (q^{−(n+ε)}, q^{−n}]`.  This is the geometric
    heart of the measure estimate: each interval has length `q^{−n}(1−q^{−ε})`, summing to
    `(1−q^{−ε})·q/(q−1) ≤ ε·log q·q/(q−1)`. -/
theorem window_subset_iUnion (hq1 : 1 < q) (ε : ℝ) :
    {x : ℝ | x ∈ Set.Ioo (0:ℝ) 1 ∧ brS x q - (Nat.floor (brS x q) : ℝ) < ε}
      ⊆ ⋃ n : ℕ, Set.Ioc (q ^ (-((n : ℝ) + ε))) (q ^ (-(n : ℝ))) := by
  intro x hx
  obtain ⟨⟨hx0, hx1⟩, hε⟩ := hx
  exact Set.mem_iUnion.mpr ⟨Nat.floor (brS x q), window_mem_Ioc hx0 hx1 hq1 hε⟩

end QOU.Archimedean
