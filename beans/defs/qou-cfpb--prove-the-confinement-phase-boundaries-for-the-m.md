---
# qou-cfpb
$schema: bean/1.0.0
title: 'Prove the confinement phase boundaries for the matrix-block algebra, and openness'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T10:22:22Z
parent: qou-pcit
---
qou-t3cf was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
The boundary count and the analytic stability index are proved in PR 17454. Missing: the matrix-block algebra as an instance, and openness of the phases.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Assigned: Complete the Standard Model and isotope results.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## 2026-12-23 closed: already proved on main
PR #17817 (merged 2026-12-23 02:54Z, bean qou-t3cf) holds both missing parts: QOU.Confinement.confinement_phases on main now contains the openness of the strictly feasible set (isOpen_strictlyFeasible) and the instance for a finite sum of operator blocks with the trace (isPositiveTrace_piTrace, isPositiveTrace_opTrace). Read on main at 1fbf694220 by thread "Clear stalled milestone items, part 1". The block's own text says that non-degeneracy at the aether parameters is not shown; that is a hypothesis of item 2, not a claim.
