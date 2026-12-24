---
# qou-zx5l
$schema: bean/1.0.0
title: 'Settle conj:wenzl-positivity-implies-aether-positivity: Wenzl positivity at $q_0$ implies aether $C^*$-Frobenius positivity'
status: completed
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:29Z
updated_at: 2026-12-22T20:35:00Z
parent: b9cj
---

Tracking bean for the conjecture block conj:wenzl-positivity-implies-aether-positivity in the appendix-surreals chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

_2026-12-22T15:01:39Z_ — Claimed by claude/project-thread-b1d7sm — pushed to cat/cat-harness/beans so sibling sessions see it before this branch has a PR (bean 35nj).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

DISPROVED as stated, in Lean, not yet in a PR (patch: /mnt/project-files/open-conjectures-lane/aether-positivity-counterexample.patch; owner card posted in the thread "Drain the open-conjectures backlog lane"). `QOU/Core/AetherPositivityNotForced.lean`: if λ is the Frobenius form of an aether then so is -λ, so no property of the category can make every aether positive. `QOU/Core/AetherIndefinitePairing.lean`: `neither_sign_positive`, the aether 1 ⊞ 1 with form p0 - p1 has states with pairing +1 and -1, in every braided preadditive monoidal category with that biproduct, so also in Rep U_q(sl2). Axioms propext, Classical.choice, Quot.sound; 14 ratchets clean. STILL OPEN: whether one particular aether has a positive form (the Q-system question in docs/audits/2026-11-28-conjecture-audit-S.md).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

Owner approved (card tap 17:29:58Z 2026-12-22, DR-1843). PR #17444 is open and with the merge steward; complete this bean when it merges. The paper page itself is unchanged there, because PR #14979 had replaced the conjecture by prop:haploid-aether-q-system; the counterexample proposition follows in its own PR (card tap 17:55:13Z).

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

PR #17444 merged to main (826917c19c, 2026-12-22). Done.
