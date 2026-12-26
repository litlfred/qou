---
# qou-3cqv
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QCalculus (73 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:29Z
updated_at: 2026-11-28T20:58:29Z
parent: qou-qm2d
---

Library modules in topic `QCalculus` with no block in the paper: 73 need a block, 2 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QCalculus`. Definition of done and conventions: parent epic qou-qm2d.

## 2026-12-26 10:50Z — claimed
Thread "Drain work items on epics". Triage first (helpers vs blocks), then the blocks go on a card for the owner.

## 2026-12-26 11:05Z
Triage: /mnt/project-files/kg-backfill-2026-12-25/qcalculus-triage.md (21 backed, 26 helpers, 21 modules -> 16 blocks, 12 interpretive). Owner card cmsg_01CLiYvjTLE97k3bqmy2GDQMV1nRQQM7xNQoBbCWk9MYyo. Follow-ups for later cards: 5 duplicate pairs, BWVacuumRowHabiro*/MirrorPairNormalisation bin candidates, MasbaumTwistCoefficients ring-first, appendix-formalisation-notes/lean-lib-q-calculus.md counts.

## 2026-12-26 12:20Z
16 blocks drafted, independently reviewed (4 reviewers vs Lean), fixes applied; committed locally on claude/qcalculus-kg-backfill-2026-12-26 (84a014563a, not pushed; no PR until the owner answers the card). KG/audit/completeness ratchet/preflight/deletion guard pass. Review outcomes needing owner attention later: (1) garoufalidis-wheeler-pochhammer-monodromy was a tautology of its definitions and is re-scoped to GW Thm 1.5 monodromy part, lean.ref QOU.QCalculus.GaroufalidisWheelerPochhammerModule.gwTheorem15Monodromy (QOU/Transcendental); (2) trefoil handedness: the trefoil block's tower is the q<->q^-1 mirror of thm:coloured-jones-twist-knots / double-twist K_(1,1), both called "left-handed"; house convention undecided; (3) def:habiro-ring writes \widehat{Z[q]}_q and "q-Habiro ring" vs "Habiro ring" in the new blocks; (4) faddeev-phib-uniqueness lists inversion/σ-unitarity as needed inputs it does not assume.

## 2026-12-26 11:56Z
Owner tapped "Write all 16 blocks" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMV1nRQQM7xNQoBbCWk9MYyo). PR litlfred/qou#19804 opened ready (all gates clean). Done when it merges.

## 2026-12-26 13:40Z — completed
PR 19804 merged (16 blocks). Remaining follow-ups (duplicate pairs, bin candidates, Masbaum ring-first, notation items now with thread "Delay bra-ket notation in the paper") are listed above for later owner cards.
