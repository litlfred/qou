---
# qou-nsme
$schema: bean/1.0.0
title: 'pentagon_uv_commutation.lean: unknown PentagonInterLevelDescent.tau_hat'
status: completed
type: bug
created_at: 2026-11-30T18:23:22Z
updated_at: 2026-12-07T14:20:00Z
parent: qou-mfx2
---

Pre-existing build break, found by F9 on 2026-11-30 (not caused by #10489; the file was only touched in a doc comment). lean-direct on folio/quantum-observable-universe/lean/QOU/StandardModel/pentagon_uv_commutation.lean fails before and after the F9 relabel: line 94: Invalid field tau_hat: the environment does not contain QOU.QuantumBloch.PentagonInterLevelDescent.tau_hat; line 109: unknown constant QOU.QuantumBloch.PentagonInterLevelDescent.tau_hat_involutive; line 142: same as 94. In QOU/StandardModel/PentagonUvCommutation.lean, tau_hat and tau_hat_involutive are top-level defs/theorems taking (d : PentagonInterLevelDescent R A), not structure fields, so dot notation on the structure does not resolve: call QOU.QuantumBloch.tau_hat d x instead, or move them into the PentagonInterLevelDescent namespace. Lead: fix outside #10489. Block conj:pentagon-uv-commutation now points its lean.ref to QOU.QuantumBloch.pentagon_uv_commutation_inter_level, which compiles.

## 2026-12-07 — claimed (thread "Fix the mass formula", milestone sibling qou-mfx1)

Claimed by https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV. Branch claude/project-thread-8p0ex6.

## 2026-12-07 — completed, no change needed (https://claude.ai/code/session_01Qmmkt68amx48GFd2QTgNiV)

On main e38f29984 the file compiles: scripts/lean-direct-cone.sh QOU.StandardModel.pentagon_uv_commutation built the 41-module cone with 0 errors (Lean v4.24.0). PentagonInterLevelDescent.tau_hat is defined in QOU/StandardModel/PentagonUvCommutation.lean (namespace QOU.QuantumBloch). The break was fixed by an earlier change; nothing to do.
