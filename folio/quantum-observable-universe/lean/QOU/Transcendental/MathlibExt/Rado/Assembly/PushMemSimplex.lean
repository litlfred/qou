/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.SumVertexVec

/-!
# From a cell structure to a triangulation: `push_mem_simplex`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_mem_simplex`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-- Fan coordinates of a fan triangle push to coordinates of its image triangle. -/
theorem push_mem_simplex (f : C.F) {t : Finset (Option (Fin (C.m f)))}
    {y : Option (Fin (C.m f)) → ℝ} (hy : y ∈ simplex t) :
    C.push f y ∈ simplex (t.image (C.ιV f)) := by
  rw [mem_simplex_iff] at hy ⊢
  obtain ⟨hnn, hout, hsum⟩ := hy
  refine ⟨fun v => Finset.sum_nonneg fun o _ => mul_nonneg (hnn o) (vertexVec_nonneg _ _),
    fun v hv => Finset.sum_eq_zero fun o _ => ?_, ?_⟩
  · by_cases ho : o ∈ t
    · rw [vertexVec_apply, if_neg fun (h : v = C.ιV f o) => hv (by rw [h]; exact Finset.mem_image_of_mem _ ho),
      mul_zero]
    · rw [hout o ho, zero_mul]
  · unfold push
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum, sum_vertexVec, mul_one]
    exact hsum

end CellStructure

end MathlibExt.Rado
