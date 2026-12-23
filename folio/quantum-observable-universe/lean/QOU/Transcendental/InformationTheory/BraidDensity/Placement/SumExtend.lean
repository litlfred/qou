import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# sum extend

One step of `Placement.lean`.

Archimedean step: T3 `sum_extend`
-/

namespace QOU.InformationTheory

open Finset

variable {ι κ β Y R : Type*} [Fintype ι] [Fintype κ] [Fintype β] [Fintype Y] [Fintype R]

theorem sum_extend {f : κ → ι} (hf : Function.Injective f) (g : κ → ℝ) :
    ∑ i, Function.extend f g 0 i = ∑ u, g u := by
  rw [← sum_subset (subset_univ (univ.map ⟨f, hf⟩)) fun i _ hi => ?_, sum_map]
  · exact sum_congr rfl fun u _ => hf.extend_apply _ _ _
  · refine Function.extend_apply' _ _ _ ?_
    rintro ⟨u, rfl⟩; exact hi (mem_map_of_mem ⟨f, hf⟩ (mem_univ u))

end QOU.InformationTheory
