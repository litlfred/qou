import QOU.BraidsAndKnots.ConfinementPhaseStratification
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# `ConfinementPhaseStratificationReal` — `Continuous`-Hypothesis Companion (`qou-c9n8` / `qou-dk7p`)

Order-topological and real-axis `Continuous`-hypothesis companion of
`QOU.BraidsAndKnots.ConfinementPhaseStratification`, placed inside `QOU/Transcendental/` per the
transcendental/analytic boundary (`qou-dk7p`).

Derives openness of `{ p | 0 < g i p }` and `{ q | 0 < y i q }` from `Continuous` via
`isOpen_lt continuous_const` and discharges `isOpen_strictLocus`, `pos_dichotomy_of_isPreconnected`,
`activeSupport_eq_of_isPreconnected`, `mu_eq_of_isPreconnected`, `phase_stratification_of_strictSDP`,
and `ConfinementPhaseStratification_of_continuous` (`0 sorry`).

Archimedean step: T3 `isOpen_strictLocus`. The remaining 5 statement(s) of this file are one per module in the `ConfinementPhaseStratificationReal/` chain; import `QOU.Transcendental.BraidsAndKnots.ConfinementPhaseStratificationReal.ConfinementPhaseStratificationOfContinuous` for all of them.

-/

namespace QOU.BraidKnot

open Set QOU.Archimedean

/-- **Claim (1) — Openness of `strictLocus g` from `Continuous (g i)` (`0 sorry`):** -/
theorem isOpen_strictLocus {Q E S ι : Type*}
    [TopologicalSpace Q] [TopologicalSpace E]
    [Zero S] [LinearOrder S] [TopologicalSpace S] [OrderTopology S]
    [Finite ι] (g : ι → Q × E → S) (hg : ∀ i, Continuous (g i)) :
    IsOpen (strictLocus g) :=
  isOpen_strictLocus_of_isOpen g (fun i => isOpen_lt continuous_const (hg i))


end QOU.BraidKnot
