---
# qou-fcn8
$schema: bean/1.0.0
title: Derive the magic-shell coordination regime switch (chain z=A-1 -> magic M~2); fill BondExtensiveBinding
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-09-03T15:53:59Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-v2om
---

2026-09-03 RE-SCOPED (earlier roast too pessimistic — corrected). 'Regime switch' largely DISSOLVED: chain coordination FORCED by 3-strands-per-nucleon layout (qou-gwr9, StrandLayoutForcesChain.lean) — no free M(A) to fit, saturation automatic. Sole open = the log-family coefficient (forced-chain 0.79-3.26x AME), identical to qou-brng. Closeable only by a DERIVED per-bond normalisation (carrier-crossing degree factor, or self-vs-mutual linking split) or the honest negative. Do NOT chase hbarq2. Audit 2026-09-03-brng-substubs-closeout-and-coefficient-options.md §3-4.

2026-09-04 ROUTES 1+2 EXPLORED. Route 2 CLOSED scope-(b) by a SIBLING (two_nucleon_linking_matrix_channel_blind_probe): inter-nucleon lk IS I_3 (pp+1/nn-1/pn 0), linking class channel-blind, both channels at I_3=0. Do NOT re-attempt. Route 1 NULL: coefficient_quantisation_reachability_probe — all 7 required corrections within 2% of a small rational (q<=12), BUT mean 4.14 admissible rationals/nucleus, so the hits are chance and carry no evidence; corrections A-dependent, 4.15x spread, no coherent pattern. Neither excluded nor supported. => §4 route 3 (honest negative) is now the SUPPORTED reading. Audit §6.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8306, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Batch PR #8306 closed unmerged; forced-chain log-family coefficient still open (same object as qou-brng). Grouped under Theme B (bond saturation, surface and cluster binding).


## 2026-12-15 — milestone drain round 2, manager call (thread "Probe lattice stiffness and anisotropy")
Kept, rescoped: the open item is the conditional structure BondExtensiveBinding in QOU/MassTheory/CoordinationBinding.lean (carried on main, not derived). Done when that hypothesis is discharged or retired with the owner's consent. Card C2 option A.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #18352 (`5d68f0382ed`): per 2026-12-15 rescope and 2026-12-23 owner card ('Open it, retire bond law'), `BondExtensiveBinding` is retired (0 references in `folio/quantum-observable-universe/lean/`) and `QOU/MassTheory/TotalSpinShellNoGo.lean` (272 lines, 0 sorry) is on `origin/main`.
