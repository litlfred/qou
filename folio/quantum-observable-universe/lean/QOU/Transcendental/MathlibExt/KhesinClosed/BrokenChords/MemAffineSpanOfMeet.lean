import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothChart
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Group.Prod
import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional

/-!
# Broken chords with independent break points are disjoint: `mem_affineSpan_of_meet`

One step towards `ae_disjoint_brokenChord`; see `BrokenChords.lean`.

Archimedean step: T2 mem_affineSpan_of_meet
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set

/-- The chord from `u` to `v`, broken at `m`. -/
def brokenChord (u m v : R3) : Set R3 := segment ℝ u m ∪ segment ℝ v m

/-- If the segments `[u, m]` and `[w, n]` meet and `u` is not on `[w, n]`, then `m` lies in the
affine span of `u`, `w` and `n`. -/
lemma mem_affineSpan_of_meet {u m w n q : R3} (h1 : q ∈ segment ℝ u m) (h2 : q ∈ segment ℝ w n)
    (hu : u ∉ segment ℝ w n) : m ∈ affineSpan ℝ ({u, w, n} : Set R3) := by
  have hq : q ∈ affineSpan ℝ ({u, w, n} : Set R3) := by
    refine affineSpan_mono ℝ (subset_insert u {w, n}) ?_
    rw [← convexHull_pair] at h2
    exact convexHull_subset_affineSpan _ h2
  have hu' : u ∈ affineSpan ℝ ({u, w, n} : Set R3) := subset_affineSpan ℝ _ (mem_insert _ _)
  rw [segment_eq_image_lineMap] at h1
  obtain ⟨r, -, rfl⟩ := h1
  have hr : r ≠ 0 := by
    rintro rfl
    exact hu (by simpa using h2)
  have := AffineMap.lineMap_mem r⁻¹ hu' hq
  have e : AffineMap.lineMap u (AffineMap.lineMap u m r) r⁻¹ = m := by
    simp [AffineMap.lineMap_apply, smul_smul, inv_mul_cancel₀ hr]
  rwa [e] at this

end MathlibExt.KhesinClosed
