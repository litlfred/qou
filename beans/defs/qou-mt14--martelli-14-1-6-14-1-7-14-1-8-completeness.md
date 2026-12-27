---
# qou-mt14
$schema: bean/1.0.0
title: 'Martelli, Corollary 14.1.6 and Propositions 14.1.7, 14.1.8: completeness of glued ideal tetrahedra'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-27T14:15:00Z
updated_at: 2026-12-27T14:12:00Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claims `arxiv-1610.02592v3#corollary:14.1.6`, `#proposition:14.1.7`, `#proposition:14.1.8`.

- 2026-12-27. The first two follow from `futer_gueritaud_proposition_2_5` (qou-glcr) in the form of the source. The third (all edges of valence six) is new: equal angles are a critical point of the volume, so `volumeMaximization` gives the completeness equations.

## 2026-12-27T14:12:00Z claimed (thread "Drain swarm handover epics", epic owner for qou-swrm and qou-s028)

Epic owner per the owner's 2026-12-27 14:07Z instruction (one agent per epic). Lanes already live on this bean keep their work; this thread tracks it, closes it when done, and works what is left.
- 2026-12-27. Pull request #20818 opened after the owner's card tap at 14:52Z (DR-3390), and handed to the merge thread.


2026-12-27: closed. PR #20818 merged into main (merge commit f70490f3bc); Corollary 14.1.6 and Propositions 14.1.7, 14.1.8 are proved in Lean, axioms propext, Classical.choice, Quot.sound.
