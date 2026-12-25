---
# qou-j1fx
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic TwistedFrobeniusHopf (18 modules)
status: in-progress
type: task
created_at: 2026-11-28T20:58:31Z
updated_at: 2026-12-25T17:55:25Z
parent: qou-qm2d
---

Library modules in topic `TwistedFrobeniusHopf` with no block in the paper: 18 need a block, 6 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic TwistedFrobeniusHopf`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-25 18:00Z — claimed (thread "Drain work items on epics")
Re-measured on main a9764db2c5: 4 covered, 24 needs-block, 1 empty. Triage first (internal dispositions, ledger only), then the blocks go on a card for the owner.

## 2026-12-25 18:15Z
Triage: /mnt/project-files/kg-backfill-2026-12-25/twisted-frobenius-hopf-triage.md. 0 internal. 2 are copies of Lean that blocks name elsewhere: prop:frobenius-positivity-filter has a broken lean.ref (QOU.Nuclear.FrobeniusPositivityFilter is missing on main). 1 is c3 (left to the merge-management thread). 21 need blocks. Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMUfeyNpPPR7bNhMtjrgbRvz.

## 2026-12-25 18:20Z
Owner tap 18:04Z: "Write all 21, plus fix the 2 copies". Draft PR #19454 (branch claude/kg-backfill-tfh-sweedler-2026-12-25); batch 1 (4 Sweedler blocks) is in and reviewed. Next: the jet/bialgebra companions, Tangent Hopf, Frobenius/Nakayama, pairings, then the relink and the retirement.
