---
# qou-atsd-t2
$schema: bean/1.0.0
title: 'T2: reduction skeleton — compose [G<=Sp(V)]+[rank Sp(2m)=m]+[dim V=2] => Subsingleton S; wire to rankOne_of_chain_of_bridge; rank-Sp = single named residual (no instance)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - 8f-atomicity
created_at: 2026-07-25T20:32:48Z
updated_at: 2026-12-11T14:06:00Z
parent: qou-8lxd
---


## Claim reset 2026-10-04

Was in-progress with no bean update since 2026-07-25 and no main commit naming it since 2026-09-20 (owner decision 3). Re-claim with `bun run beans:claim` if you pick it up.

## Progress Note (2026-11-16)
- Formalized T2 atomicity reduction skeleton (`dimV = 2*m`, `chooseTwo dimV = 1`, `rankG <= m`, `cardS <= rankG` => `dimV = 2, m = 1, rankG <= 1, cardS <= 1`) in `QOU/Eightfold/AtomicitySp2ElectroweakAndPartitionUnification.lean` (`atomicity_reduction_skeleton_certificate`) + 50-dps probe `atomicity_sp2_electroweak_and_partition_unification_probe.py` (PR `litlfred/qou#8172`, head `89a2a31a65a0d7dbf47567c813f9c48b755fae24`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-04 — wire-in done on [#11307](https://github.com/litlfred/qou/pull/11307), branch `claude/eightfold-flavour-su3-gmo-2026-12-04` (S1)
`QOU/Confinement/AtomicitySelfDualChain.lean`: `self_dual_gives_jetTowerChain` composes the skeleton `atomicity_subsingleton_of_self_dual` with `singleGenerator_forces_genTotal`, and `volume_form_gives_jetTowerChain` takes `C(dim V, 2) = 1` directly. The open inputs stay the named hypotheses `hEmbed` and `hRankSp` (T3), with no instance. Completes when the PR merges.

## 2026-12-07 — closed on merge (thread "Derive the Standard Model scope", qou-0uga triage)

PR #11307 merged 2026-12-05; `QOU/Confinement/AtomicitySelfDualChain.lean` on main. Completion condition ("completes when the PR merges") met. Open inputs stay the named hypotheses hEmbed and hRankSp (T3/T4/T6 beans).

## 2026-12-11 — completed
Landed with PR #11307 (merged 2026-12-05).
