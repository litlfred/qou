---
# qou-rjsp
$schema: bean/1.0.0
title: 'Identify the Specht modules in the general-r Rosso-Jones formula (prop:rj-canonical-inner-product)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T10:22:22Z
parent: qou-pcit
---
qou-rxun was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
The trace formula is proved for all coprime (r, s). Missing for general r: that the modules in the split are the Specht modules named in the text.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Assigned: Restate the three-strand port cap.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## 2026-12-23 closed: already proved on main
PR #17908 (merged 2026-12-23 02:54Z) proves the identification: wmod_equiv_specht in BraidKnotOctonion/RossoJonesSpecht.lean, W_{r,j} isomorphic to the Specht module of (r-j, j) for every r. The block's Lean is RossoJonesForm.canonical_bilinear_form. Its status note still lists the Adams-operation reading of the signs as not formalised; thread "Clear stalled milestone items, part 1" proves that next (power sum = signed sum of hook Schur functions).
