/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.PushPull

/-!
# From a cell structure to a triangulation: `ι_eq_Φ`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `ι_eq_Φ`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

variable [DecidableEq X]

/-! ### The cones agree where they overlap -/

theorem ι_eq_Φ (g : C.F) (o : Option (Fin (C.m g))) : ∃ w, ‖w‖ ≤ 1 ∧ C.ι g o = C.Φ g w := by
  cases o with
  | none => exact ⟨0, by simp, rfl⟩
  | some i => exact ⟨_, (norm_cis _).le, rfl⟩

end CellStructure

end MathlibExt.Rado
