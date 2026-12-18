---
# qou-9vx1
$schema: bean/1.0.0
title: 'GAP: Cl3(2pi/5)-Cl3(4pi/5) independence from zeta(3), pi^3 is not provable here'
status: todo
type: task
priority: normal
created_at: 2026-11-22T10:47:15Z
updated_at: 2026-11-29T10:23:39Z
parent: qou-uwyf
---

Proved: difference = (sqrt5/2) L(3,chi_5). Linear independence over Q of L(3,chi_5), zeta(3), pi^3 is an open transcendence problem (irrationality of L(3,chi_5) is not known); PSLQ is numerical evidence only and may not enter a proof. Also the block's dps (>=1000) and norm bound (>=1e10) figures disagree with the witness; fix the block wording.

Follow-up to qou-02q4 (PR #9001, merged). Owner 2026-11-22: 'Fill the gaps ... Make them beans and work them.' Session https://claude.ai/code/session_01Qmmkt5ngCVGxt8cKmAnoR2

2026-11-22: wording fixed (producer runs 70 dps, tol 1e-65; block said 50). Block now states X = (sqrt5/2) L(3,chi_5) and that independence is not known. STAYS OPEN: independence is an open transcendence problem (owner rule 13a).

2026-11-22: wording fix merged in #9009. Independence still open; bean stays open.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.


## 2026-12-15 — hyperbolic library map (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope: a transcendence question (independence of L(3,chi_5) from zeta(3), pi^3), open in the literature. Stays open.
