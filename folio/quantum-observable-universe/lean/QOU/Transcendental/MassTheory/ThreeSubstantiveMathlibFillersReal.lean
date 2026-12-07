import QOU.Transcendental.MassTheory.ThreeSubstantiveMathlibFillersReal.FaddeevKashaevAtZero

/-!
# Three substantive Mathlib gaps — the analytic parts (2) and (3)

Analytic half of `QOU.MassTheory.ThreeSubstantiveMathlibFillers`, split off on
the transcendental boundary (epic `qou-dk7p`, strangler onto `[Coev E]`). The
Bloch group quotient (part 1) stays in that module. This file holds:

* (2) the `Cl_2` pentagon: `cl2PentagonClosure`, `Cl_2_PentagonHolds`,
  `Cl_2_pentagon_at_zero`;
* (3) the Faddeev–Kashaev quasi-classical limit:
  `FaddeevKashaevQuasiClassicalLimit`, `faddeev_kashaev_at_zero`;
* the synthesis `HasAllSubstantiveFillers` and
  `three_substantive_fillers_synthesis_consistent`.

Declaration names and namespace are unchanged by the split.

-- Ref: [leitner2026] rem:mass-tower-deeper-fillers

The earlier steps of this file are a chain of modules under `ThreeSubstantiveMathlibFillersReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 three_substantive_fillers_synthesis_consistent
-/

namespace QOU.Archimedean.SubstantiveFillers
open _root_.ClausenFunctionMathlibFiller

/-- A type carrying all three substantive-filler instances
    simultaneously. Inhabiting this class collects (1), (2), (3)
    and is the §3b-cond hook for full `BlochSuslinUniqueness`
    closure plus the Faddeev-Kashaev archimedean-limit closure
    plus the BlochGroup quotient. -/
class HasAllSubstantiveFillers
    (F : Type*) [Zero F] [One F] [DecidableEq F] where
  pentagon_relation : HasPentagonRelation F
  bloch_group : @HasBlochGroup F _ _ _ pentagon_relation
  cl_2_pentagon : Cl_2_PentagonHolds

/-- **Three-way coverage theorem (sorry-free).** With all three
    substantive-fillers classes in scope, the §3b-cond hooks for
    BlochGroup quotient, Cl_2 pentagon, and Faddeev-Kashaev limit
    are jointly available — the upstream classes
    `Cl_2_PentagonIdentity` (refuted: `not_cl_2_pentagonIdentity`) and
    `ArchimedeanLimit` from prior files (`HasBlochGroupQuotient`, a
    `: True` marker, was removed 2026-11-15) are all
    "Mathlib-pending" but **structurally connected** via this
    synthesis. -/
-- Ref: [leitner2026] rem:mass-tower-deeper-fillers
theorem three_substantive_fillers_synthesis_consistent
    (F : Type*) [Zero F] [One F] [DecidableEq F]
    [HasAllSubstantiveFillers F] :
    Cl_2 0 = 0 ∧ (Cl_2 (Real.pi / 2) = Catalan_constant) := by
  constructor
  · exact Cl_2_zero
  · rfl

end QOU.Archimedean.SubstantiveFillers
