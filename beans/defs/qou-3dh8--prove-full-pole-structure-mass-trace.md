---
# qou-3dh8
$schema: bean/1.0.0
title: 'Prove or cite the Habiro completion of the cleared Markov trace (conj:full-pole-structure-mass-trace)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:38:11Z
updated_at: 2026-12-14T23:46:15Z
parent: b9cj
---

Demoted from prop:full-pole-structure-mass-trace by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The lean.ref names the class HabiroCompletion, which assumes the cyclotomic expansion. Item 1 (tr_M(T_w) is a polynomial of degree <= n-1 in z over Z[h]) needs the Hecke standard basis and the Markov trace; it may be citable to jones1987 once a locator is checked. Item 2 needs the Habiro ring (not in Mathlib). Item 3 (z is not in the Habiro ring, by evaluation at q = i) is elementary and could be formalised for any ring with a ring map to Z[i] sending q to i.

## Done when

Item 1 proved in Lean or provedIn jones1987 with a checked locator plus a Lean bean; item 3 proved in Lean; item 2 proved or cited; then the block returns to a proposition.

## Fill-lean 2026-12-11 (qou PR #13687, branch claude/fill-lean-A-2026-12-11)

Proved in Lean: QOU.MassTheory.MarkovTracePoleStructure.full_pole_structure_mass_trace (items 1-3; Habiro ring defined as compatible families, habiroRing; item 3 via a ring map to Z[i]). Block restored to prop:full-pole-structure-mass-trace.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. prop:full-pole-structure-mass-trace is proved in Lean (full_pole_structure_mass_trace in QOU/MassTheory/MarkovTracePoleStructure.lean, fill-lean wave 2026-12-11); the result-completeness ratchet reports no finding.
