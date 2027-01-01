/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PullMemSimplex

/-!
# From a cell structure to a triangulation: `push_pull`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_pull`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem push_pull (f : C.F) {t : Finset (Option (Fin (C.m f)))} {x : C.V → ℝ}
    (hx : x ∈ simplex (t.image (C.ιV f))) : C.push f (C.pull f x) = x := by
  funext v
  by_cases hv : ∃ o, C.ιV f o = v
  · obtain ⟨o, rfl⟩ := hv
    rw [push_ιV]; rfl
  · push_neg at hv
    rw [C.push_notMem f _ v hv]
    rw [mem_simplex_iff] at hx
    refine (hx.2.1 v fun h => ?_).symm
    obtain ⟨o, -, he⟩ := Finset.mem_image.1 h
    exact hv o he

end CellStructure

end MathlibExt.Rado
