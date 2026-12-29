/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.MixedGamma

/-!
# The segments seen in one chart: `pm_mem_source`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `pm_mem_source`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

/-- The segments lying in the closed disc `m`. -/
abbrev Em := {σ : S d hfin // π d hfin σ '' Icc 0 1 ⊆ (d m).E}

/-- A segment seen in the plane through the chart at `m`. -/
noncomputable def pm (e : Em d hfin m) (s : ℝ) : Plane := cplx ((d m).φ (π d hfin e.1 s))

theorem pm_mem_source (e : Em d hfin m) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    π d hfin e.1 s ∈ (d m).φ.source :=
  E_subset_source d m (e.2 ⟨s, hs, rfl⟩)

end System

end Segs

end MathlibExt.Rado
