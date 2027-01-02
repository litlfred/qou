---
# qou-we5y
$schema: bean/1.0.0
title: 'Prove or refute conj:color-elliptic-monodromy'
status: todo
type: task
priority: normal
created_at: 2026-12-07T23:30:03Z
updated_at: 2027-01-02T11:52:00Z
parent: b9cj
targets:
    - 'conj:color-elliptic-monodromy'
---

Tracking bean for conj:color-elliptic-monodromy (brings-surface), required by result-completeness case (b). Added as tracking: [] on the block by claude/bring-surface-drain-2026-12-07, 2026-12-07.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2027-01-01 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

2027-01-01 (PR #22392, owner card relayed by swarm manager #2): conj:color-elliptic-monodromy restated ('Colour elliptic (Recommended)'): the monodromy is the three-sheet braid monodromy through B3 -> SL2(Z), not the SU(2) rotation; six I1 fibres (simple zeros of D, Lean sextic_no_double_root) plus I0* at infinity, Euler 6+6 = 12. Still a conjecture: the braid-monodromy-to-SL2 identification (Picard-Lefschetz) is cited, not proved. Stays open.

2027-01-02: The statement is in print (Lvovski 2019, arXiv:1705.02129, sections 2 and 3); the block is now prop:color-elliptic-monodromy with provedIn. Stays open only for the Lean of the topology. PR #22816, merged 2027-01-02T11:48:28Z (audit docs/audits/2027-01-02-foundations-and-bring-conjectures.md).
