---
# qou-glgn
$schema: bean/1.0.0
title: 'Prove global gluing for general parameter algebras and changes of cover (prop:global-gluing)'
status: completed
type: task
priority: high
created_at: 2026-12-22T23:55:00Z
updated_at: 2026-12-23T01:16:00Z
parent: qou-pcit
---
qou-dm62 was closed while part of the result stayed cited. This bean holds that part.

Owner direction, 2026-12-22 22:52Z, verbatim: "There have been several PRS that were approved with temporary results. They really need to be fully lien proved and not cited. No stories"; and 21:59Z: "No exceptions. Do everything as general as possible".

## Missing
`QOU.LiftingDescent.global_gluing_smooth` covers one-parameter formal deformations of smooth functions on a fixed cover. Missing: general parameter algebras, change of cover, item 3.

## Done when
The block's statement is a Lean theorem with no cited step, no named hypothesis for it and standard axioms only, stated as generally as it holds.

Free when filed (gerbes cluster).

Register: /mnt/project-files/milestone-drain-2026-12-22/round5/temporary-results/README.md; who takes what: ALLOCATION.md beside it. Filed by thread "Prove all temporarily approved results", session_01Qmmkt7CddvgCYLFbNcztr4.

## 2026-12-23T00:50Z claimed and proved
Thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW. Branch `claude/global-gluing-general`, head f2b709fcd0 (main merged in).

- `QOU.LiftingDescent.global_gluing_smooth`: the three items for any commutative R with a surjection to the reals whose kernel is finitely generated, over all open covers of a Hausdorff sigma-compact smooth manifold. Standard axioms only.
- New definition block `def:twisted-associative-deformation`.
- Independent agent review at 39d47e390e: definition pass, proposition warn minor (item 3 wording, an uncited remark); both fixed, second reading asked.
- Next: full ratchet comparison, owner card, PR.

2026-12-23: all 14 ratchets clean and the KG check passes at ef408371c91b. The card to open and merge the pull request is out. Branch `claude/global-gluing-general`.

2026-12-23: merged in PR #17896 (issue #17895).
