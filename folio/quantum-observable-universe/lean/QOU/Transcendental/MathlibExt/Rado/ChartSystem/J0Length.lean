/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.Sys

/-!
# The segments seen in one chart: `J₀_length`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `J₀_length`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

/-- A segment of circle `m`, as an edge of the chart system. -/
def cE (k : Fin (n d hfin m)) : Em d hfin m :=
  ⟨⟨m, k⟩, fun _ ⟨s, _, hs⟩ => hs ▸ (d m).γ_subset_E (π_mem_γ d hfin ⟨m, k⟩ s)⟩

/-- The boundary cycle: the segments of circle `m` in order. -/
noncomputable def J₀ : List (Em d hfin m × Bool) :=
  (List.finRange (n d hfin m)).map fun k => (cE d hfin m k, true)

/-- The vertices of circle `m` in the plane. -/
noncomputable def vJ (i : ℕ) : Plane := cplx ((d m).φ (pt d m (T d hfin m i)))

theorem J₀_length : (J₀ d hfin m).length = n d hfin m := by simp [J₀]

end System

end Segs

end MathlibExt.Rado
