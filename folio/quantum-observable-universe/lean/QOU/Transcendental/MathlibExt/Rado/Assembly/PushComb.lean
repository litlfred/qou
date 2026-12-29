/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PsiCircle

/-!
# From a cell structure to a triangulation: `push_comb`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `push_comb`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem push_comb (f : C.F) (a b : ℝ) (o₁ o₂ : Option (Fin (C.m f))) (v : C.V) :
    C.push f (fun o => a * vertexVec o₁ o + b * vertexVec o₂ o) v =
      a * vertexVec (C.ιV f o₁) v + b * vertexVec (C.ιV f o₂) v := by
  unfold push
  simp only [add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum, vertexVec_apply,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

end CellStructure

end MathlibExt.Rado
