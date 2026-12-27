import QOU.BraidsAndKnots.NeumannFrames.SameFrame
import QOU.Transcendental.HyperbolicVolume.Neumann.CurveNull
import QOU.Transcendental.HyperbolicVolume.Neumann.Lift
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.InvariantBump
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnChart
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnSection.TurnSectionMemLinkIff

/-!
# `TurnSection.isOpen_compl_link`

The complement of the curves is open.

Archimedean step: T1 TurnSection.isOpen_compl_link
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

attribute [local instance] mobiusAction

namespace TurnSection

variable {Γ : Subgroup SL2C} (S : TurnSection Γ)

/-- **The complement of the curves is open.** -/
theorem isOpen_compl_link [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) : IsOpen (upperHalfSpace \ S.link) :=
  isOpen_iff_mem_nhds.2 fun p hp => by
    filter_upwards [isOpen_upperHalfSpace.mem_nhds hp.1, eventually_smul_notMem h S.isCompact_arcs S.arcs_subset hp.1 fun γ hγ =>
      hp.2 ((S.mem_link_iff p).2 ⟨γ, hγ⟩)] with q h1 h2 using ⟨h1, fun h3 => by
        obtain ⟨γ, hγ⟩ := (S.mem_link_iff q).1 h3
        exact h2 γ hγ⟩

end TurnSection

end QOU.HyperbolicVolume.Neumann
