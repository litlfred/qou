---
# qou-690z
$schema: bean/1.0.0
title: 'Tranche 4 (Transcription Functor Boundary Cleanup): Demote gratuitous T3/T4 R-Mod & Matrix hypotheses to pre-fibre V1/V2/T2 and shrink pre-transcription baseline'
status: in-progress
type: task
priority: high
tags:
    - strangler
    - vacuum-ring
created_at: 2026-12-17T12:01:26Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-dq3c
---

Pull back pre-fibre algebraic theorems currently typed in T3 (293 R-Mod/LinearMap files) or T4 (1,057 Matrix/Field files) to V1 (k, δ), V2 (k_q), or T2 (D_R), isolating the transcription fibre functor τ strictly to module rank n = rank_R τ(V_0) (N46), post-τ module trace tr_R (N14, N33), symmetric module flip & modular clock U_* = E^{-T}E, maximal torus R-points, and Λ^{even} R^5 state counting; lock gains with scripts/pre-transcription-audit.py --shrink.

## 2026-12-26 claim: T3-only rows
Claimed by thread "Prove the n = 2 Koszul dual ranks" (coordinator-confirmed). Scope: T3-only (Module/LinearMap/TensorProduct) rows of docs/audits/pre-transcription-baseline.json, generic parts to MathlibExt; no [Field binder edits in base-ring shard files; avoids Burau rows (PR 19519) and PR 19498 rows.
- 2026-12-26 21:44Z: batch 1 PR #20130 MERGED (54 rows; Submodule.mem_top→trivial ×12, trace_splits →+ ×2). Remaining 1-token T3 rows mostly need genuine linearity (map_smul). Claim stays for further batches.

Claimed by Swarm-1 (2026-12-31 15:29Z)
