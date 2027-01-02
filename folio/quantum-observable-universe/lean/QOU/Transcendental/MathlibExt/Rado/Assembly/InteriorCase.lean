/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.IotaEqPhiMap

/-!
# From a cell structure to a triangulation: `interior_case`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `interior_case`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

theorem interior_case {f g : C.F} {z w : ℂ} (hz : ‖z‖ < 1) (hw : ‖w‖ ≤ 1)
    (h : C.push f (Fan.ψ (C.m f) z) = C.push g (Fan.ψ (C.m g) w)) : f = g ∧ HEq z w := by
  have hpos : C.push g (Fan.ψ (C.m g) w) (C.ιV f none) ≠ 0 := by
    rw [← h, push_ιV, Fan.ψ_none]; linarith
  obtain ⟨o, ho⟩ : ∃ o, C.ιV g o = C.ιV f none := by
    by_contra hn
    push_neg at hn
    exact hpos (C.push_notMem g _ _ hn)
  obtain ⟨w', hw', he⟩ := C.ι_eq_Φ g o
  have hfg : f = g := C.open_disj f g 0 w' (by simp) hw'
    ((congrArg Subtype.val ho).symm.trans he)
  subst hfg
  have := Fan.ψ_injective (C.three_le f) (C.push_injective f h)
  exact ⟨rfl, heq_of_eq this⟩

end CellStructure

end MathlibExt.Rado
