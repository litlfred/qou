/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.ExistsPt
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `cross_finite`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `cross_finite`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

/-- The turns of circle `i` that lie on another circle. -/
def cross (i : ι) : Set ℝ := {u | u ∈ Ico (0 : ℝ) 1 ∧ ∃ j, j ≠ i ∧ pt d i u ∈ (d j).γ}

theorem cross_finite [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) (i : ι) :
    (cross d i).Finite := by
  have hF : ((d i).γ ∩ ⋃ j ∈ {j | j ≠ i}, (d j).γ).Finite := by
    rw [inter_iUnion₂]
    exact Set.Finite.biUnion (Set.toFinite _) fun j hj => hfin i j (Ne.symm hj)
  refine Set.Finite.of_finite_image (f := pt d i) (hF.subset ?_) ?_
  · rintro _ ⟨u, ⟨-, j, hj, hu⟩, rfl⟩
    exact ⟨pt_mem_γ d i u, mem_biUnion hj hu⟩
  · intro u hu v hv h
    obtain ⟨m, hm⟩ := (pt_eq_iff d i).1 h
    have : (m : ℝ) < 1 := by linarith [hu.1.1, hu.1.2, hv.1.1, hv.1.2]
    have : (-1 : ℝ) < m := by linarith [hu.1.1, hu.1.2, hv.1.1, hv.1.2]
    have hm0 : m = 0 := by
      have a : -1 < m := by exact_mod_cast this
      have b : m < 1 := by exact_mod_cast ‹(m : ℝ) < 1›
      omega
    simpa [hm0] using hm

end Segs

end MathlibExt.Rado
