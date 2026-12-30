---
# qou-bndl
$schema: bean/1.0.0
title: 'Prove that a bundle of finite CW complexes has the product cell structure (prop:euler-char-stability)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-26T17:01:11Z
parent: qou-pcit
---
qou-e4fb was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
`cellEuler_eq_mul` and `cellEuler_sphere_bundle` prove the multiplicativity for the finite cellular model. That a fibre bundle of finite CW complexes has such a cell structure is still cited.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Assigned: Work the backlog, lane 1.

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## 2026-12-24 claim
Claimed by thread "Clear stalled milestone items, part 2". Already on main (PRs 18115, 18117, 18190): the product formula over a triangulated base, in singular homology. Missing: the tower's own bases, which are bundles and not triangulated. In progress: `MathlibExt.OpenInduction`, a Mayer-Vietoris induction that passes from base and fibre to the total space, and from it chi(S_n) = 2^n chi(M_0). Branch claude/brane-tower-euler-2026-12-24.

2026-12-24: PR 18679 MERGED; paper text is PR 18769.

2026-12-26: Lean in PR 18679, paper text in PR 18769, both merged; closed.
