/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PsetJ0
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# The segments seen in one chart

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S8 (the chart edge system).

Fix a disc `m` of the family. A segment of another circle has its interior either in the open disc
`D m` or outside the closed disc `E m`; we call it *in* or *out*. An in segment lies in `E m`, an
out segment misses `D m`, so a point shared by an in and an out segment lies on the circle `γ m`.

The segments lying in `E m` form an edge system in the plane, through the chart at `m`. The
segments of circle `m` itself form a cycle there, whose points are a round circle, so whose inside
is the open disc.

No axiom, no `sorry`.

The earlier results, one per module, are in `ChartSystem/`.

Archimedean step: T3 `inside_J₀`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

theorem inside_J₀ :
    inside (Chain.pset (pm d hfin m) (J₀ d hfin m)) = ball (cplx (d m).c) (d m).ρ := by
  rw [pset_J₀, inside_sphere _ (d m).ρ_pos]

end System

end Segs

end MathlibExt.Rado
