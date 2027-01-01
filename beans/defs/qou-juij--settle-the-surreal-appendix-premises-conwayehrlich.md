---
# qou-juij
$schema: bean/1.0.0
title: Settle the surreal-appendix premises (Conway/Ehrlich/Robinson/Kashaev) and the Reeb ε premises
status: completed
type: task
priority: normal
created_at: 2026-12-28T13:27:34Z
updated_at: 2026-12-28T20:02:15Z
parent: qou-5vkl
---

From scripts/lean-external-input-inventory.py on main (2026-12-28), these Prop premises are open and name a source:
- QOU.AppendixSurreals.{ArchimedeanIsStandardPart, HahnSubstrate, KashaevSurreal, OnPModularHecke}: 2 users each, in QOU/Observations/Conjectures.lean.
- QOU.AlgebraicSubstrate.{ReebPositive, ArchimedeanInfinitesimal}: 0 users, in reeb-epsilon.lean and QOU/BringsSurface/ReebEpsilon.lean.
For each one, decide whether it states a published theorem (then prove it in Lean and discharge it) or is a conjecture of this paper (then derive or refute it, or mark it as a conjecture with a tracking bean).

## 2026-12-28 13:28Z claimed
Claimed by 'Prove volume additivity over blocks' (session_01Qmmkt96R8sZagXRxRgRnJo).



## 2026-12-28 14:28Z: done (owner card pending)
On branch claude/surreal-premises, not pushed; bundle in /mnt/project-files/work/surreal-premises/.
- HahnSubstrate: a published result (Conway), proved for the surreal numbers.
- ArchimedeanIsStandardPart: false near q = 1. It is replaced by a theorem, and the class is to be retired.
- ReebPositive and ArchimedeanInfinitesimal: their fields never mention ε, and the paper's claims behind them are false. ε is now defined as a scalar, with a proved proposition on how the derivation acts.
- KashaevSurreal: this is the volume conjecture. It is proved for the figure-eight expansion and open in general, so it needs no new bean.
- OnPModularHecke: refuted whenever there is one cell on one strand.
Close this bean when the PR merges.



## 2026-12-28 16:03Z
The owner approved it: litlfred/qou#21311 is ready and with the merge manager.



## 2026-12-28 20:02Z: litlfred/qou#21311 merged
Closed.
