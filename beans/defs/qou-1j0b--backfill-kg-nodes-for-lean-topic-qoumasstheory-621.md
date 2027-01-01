---
# qou-1j0b
$schema: bean/1.0.0
title: Backfill KG nodes for Lean topic QOU.MassTheory (621 modules)
status: completed
type: task
created_at: 2026-11-28T20:58:26Z
updated_at: 2027-01-01T23:55:00Z
parent: qou-qm2d
---

Library modules in topic `QOU.MassTheory` with no block in the paper: 621 need a block, 56 already covered (measured 2026-11-28). List them with `python3 -I scripts/lean-kg-coverage.py --topic QOU.MassTheory`. Definition of done and conventions: parent epic qou-qm2d.

## 2027-01-01T21:01Z — claimed
- The project thread "Write paper blocks for the physics clusters" takes the 789 uncovered QOU.MassTheory modules, in groups by theme. Branches claude/mass-kg-backfill-*. No earlier claim, branch or open backfill PR was found. If another agent has already started on this topic, please write it here. Each PR waits for the owner card.

## 2027-01-01T21:42Z — groups 1 and 2
- PR 22638 (4 results, 298 internal labels) and PR 22639 on top of it (4 results, 53 internal labels), both ready. About 430 modules are left. Next: cuts through cables, the family through Bring's curve, the threshold for the three-strand nucleon.

## 2027-01-01T21:55Z — group 3
- Branch claude/mass-kg-backfill-3-2027-01-01 on top of PR 22639: 4 results (family through Bring's curve, Bring's curve at each prime, cut through a cable, q-hook divisibility), 64 internal labels, checks pass. The PR waits for the owner card. About 360 modules are left.

- 2027-01-01, group 3: PR 22650 merged.
- 2027-01-01, group 4: branch claude/mass-kg-backfill-4-2027-01-01 (d588c78be8b), two results (prop:bloch-class-of-twist-knots, prop:content-sums-over-partitions), 68 files labelled internal, checks pass. The PR waits for the owner's tap.
- 2027-01-01, group 4: PR 22659 open and ready.
- 2027-01-01, group 5: branch claude/mass-kg-backfill-5-2027-01-01 (4b1a446d6ac) on top of group 4, two results (prop:self-crossings-and-odd-cycles, prop:q-dimension-with-a-long-first-row), 45 files labelled internal, checks pass. The PR waits for the owner's tap. About 240 modules are left.
- 2027-01-01, correction: about 380 modules were left after group 5, not 240, because new files have landed.
- 2027-01-01, group 5: PR 22666 open and ready. Group 6: branch claude/mass-kg-backfill-6-2027-01-01, two results (prop:trace-radical-and-zero-divisors, prop:gluing-defect-of-a-sum-cable), 48 labels, PR open and ready. Later groups open without a card once reviewed and checked (owner, 22:24:44Z), unless one changes an existing result, a number, an axiom or a Selected label. About 330 modules are left.
- 2027-01-01, group 4: PR 22659 merged. Group 7: PR 22673 open and ready, on top of group 6: three results (prop:sums-and-products-of-q-holonomic-sequences, prop:higher-dilogarithm-terms-fail-five-term, prop:counit-is-the-frobenius-form), 46 labels. About 285 modules are left, many of them "...Bridge" files and muon or proton files from other threads.
- 2027-01-01, group 8: PR 22679 open and ready, on top of group 7: one result (prop:traces-see-the-borromean-word-at-fourth-order), 46 labels. A page on additivity and volume was dropped, because prop:muon-law-and-its-unit has it. About 238 modules are left, mostly "...Bridge", muon, proton, cable and colour-strand files that belong to other threads.

- 2027-01-01: groups 5 to 8 merged. Group 9 = PR 22690: 1 result (prop:no-five-term-relation-over-eisenstein-integers), 72 internal labels. 158 modules left.

- 2027-01-01: group 9 (PR 22690) merged. Group 10 = PR 22699: 1 result (prop:multiplicative-families-of-shapes), 172 internal labels. 7 recent files are left to the threads that wrote them (charge forms, diagram Bloch classes). Close this bean when 22699 merges.

- 2027-01-01: group 10 (PR 22699) merged. Topic finished; bean closed. The work goes on with HeckeTemperleyLieb (qou-xlfx).
