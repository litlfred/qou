/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Assembly.NormCis

/-!
# From a cell structure to a triangulation: `ι_some_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.Assembly`.

Archimedean step: T3 `ι_some_eq`
-/

namespace MathlibExt.Rado

open Set Metric

namespace CellStructure

attribute [instance] fintypeS fintypeF

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

/-- The vertices of the cone on a cell: the centre and the `m` boundary points. -/
noncomputable def ι (f : C.F) : Option (Fin (C.m f)) → X := fun o =>
  Option.elim o (C.Φ f 0) fun i => C.Φ f (cis (((i : ℕ) : ℝ) * Fan.α (C.m f)))

theorem ι_some_eq (f : C.F) (i : Fin (C.m f)) :
    C.ι f (some i) = orient C.π (C.bd f i) 0 := by
  rw [← C.Φ_bd f i 0 ⟨le_rfl, zero_le_one⟩, add_zero]; rfl

end CellStructure

end MathlibExt.Rado
