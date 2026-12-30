---
# qou-reeb
$schema: bean/1.0.0
title: 'Prove that Reeb flows are Turing complete (prop:reeb-turing-completeness-classical)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T09:28:00Z
parent: qou-pcit
---
qou-oudp was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
Missing: Cardona-Miranda-Peralta-Salas-Presas Theorems 3.2, 4.1, 6.2 and 7.1. Needs contact structures (qou-vspi) and differential forms on manifolds (qou-jvua).

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Free when filed (contact structures cluster).

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

Claimed 2026-12-23 by thread "Complete the universe chapter, blocks A–M", https://claude.ai/code/session_01Qmmkt4rWNKiWgFepCMM6CW. Route: explicit contact form on the unit sphere in R^4 whose Reeb return map is a composition of cut-off Hamiltonian flows moving rectangles; a reversible one-tape machine as a block map of the plane; the converse of the Beltrami dictionary by an explicit metric.

Proved 2026-12-23, branch claude/reeb-turing-complete, head 22a854b13d: `QOU.InformationTheory.reeb_turing_completeness` has the four items of the rewritten statement, nothing cited, standard axioms only. Waits for the full ratchet run, an independent reading and the owner's card. Limit stated in the block's note: the contact forms of items 3 and 4 are smooth 1-forms on C^2 whose restriction to the unit sphere is contact, not forms on the sphere as an abstract manifold.

2026-12-23: independent reading passed at 0153cb30a2 and is recorded; branch head 6b1ba0d341 has current main and 9 Lean style repairs from the ratchets. The second full ratchet run is under way; then the card.

2026-12-23 03:31Z: all 14 ratchets clean at 6b1ba0d341, KG check passes; litlfred's card to open and merge is out.

2026-12-23 09:28Z: completed. PR https://github.com/litlfred/qou/pull/18066 is merged.
