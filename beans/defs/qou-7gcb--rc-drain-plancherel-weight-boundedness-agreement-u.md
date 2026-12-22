---
# qou-7gcb
$schema: bean/1.0.0
title: 'RC drain: plancherel-weight-boundedness (agreement unreviewed)'
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-07T23:30:48Z
updated_at: 2026-12-22T16:39:36Z
parent: qou-hitc
---

folio/quantum-observable-universe/mass-theory/plancherel-weight-boundedness.ts — result-completeness finding `agreement|unreviewed` on main a30b40654. Claimed by thread "Drain mass-theory proofs, blocks i–p".

## Done when
The block leaves the result-completeness findings (baseline entry drained), via an independent agreement review, a tracking bean, a provedIn citation, or an owner-approved restatement.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 claimed
Thread "Complete the mass theory results, I–P" (https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p): re-measuring on main.

## 2026-12-22: done, already on main
Measured on main 9bb6519967 (`scripts/result-completeness-ratchet.py`: no finding for this block). plancherel-weight-boundedness: case (c): `provedIn` geckpfeiffer2000, and its Lean bean qou-1cyn is completed; `lean.ref` is `QOU.SchurWeyl.plancherel_weight_boundedness_hecke`, over the ring Wedderburn split. The Lean was checked today (recompiled with lean-direct, or a restored olean whose source stamp matches main; `#print axioms` run on it) and rests only on the standard axioms (propext, Classical.choice, Quot.sound).
Closed by thread "Complete the mass theory results, I–P" (https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p).
