/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmEqIff
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PmMemSource

/-!
# The segments seen in one chart: `sys`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `sys`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section System

variable (m : ι)

/-- The chart edge system. -/
theorem sys : Chain.Sys (pm d hfin m) where
  cont e := cplx.continuous.comp_continuousOn
    (((d m).φ.continuousOn).comp (cont d hfin e.1) fun s hs => pm_mem_source d hfin m e hs)
  inj e s hs s' hs' h := injOn d hfin e.1 hs hs' ((pm_eq_iff d hfin m hs hs').1 h)
  meet e e' hne z hz hz' := by
    obtain ⟨s, hs, rfl⟩ := hz
    obtain ⟨s', hs', he⟩ := hz'
    rw [pm_eq_iff d hfin m hs' hs] at he
    rcases meet d hfin e'.1 e.1 s' s hs' hs he with h | ⟨-, h | h⟩
    · exact absurd (Subtype.ext h.1).symm hne
    · exact Or.inl (by rw [h])
    · exact Or.inr (by rw [h])

end System

end Segs

end MathlibExt.Rado
