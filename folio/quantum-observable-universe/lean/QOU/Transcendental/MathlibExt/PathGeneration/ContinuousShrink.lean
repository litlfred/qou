import QOU.MathlibExt.PathGeneration.SegMem

/-!
# PathGeneration: `unitInterval.continuous_shrink`

* `unitInterval.continuous_shrink`

Archimedean step: T3 `unitInterval.continuous_shrink`
-/

open unitInterval Topology

universe u

theorem unitInterval.continuous_shrink {Z : Type*} [TopologicalSpace Z] {f g : Z → I}
    (hf : Continuous f) (hg : Continuous g) : Continuous fun z => σ (f z) * g z :=
  Continuous.subtype_mk ((continuous_subtype_val.comp (continuous_symm.comp hf)).mul
    (continuous_subtype_val.comp hg)) _
