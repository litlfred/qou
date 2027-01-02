/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.Cont

/-!
# The segments of a family of chart circles: `injOn`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `injOn`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem injOn (σ : S d hfin) : InjOn (π d hfin σ) (Icc 0 1) := by
  intro s hs s' hs' h
  have h' := (d σ.1).φ.symm.injOn (turn_mem_target d _ _) (turn_mem_target d _ _) h
  exact seg_injOn (T_lt d hfin σ.1) (T_n d hfin σ.1) (d σ.1).ρ_pos (by linarith [six_le d hfin σ.1])
    σ.2.isLt hs hs' h'

end Data

end Segs

end MathlibExt.Rado
