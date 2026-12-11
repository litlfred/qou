---
# qou-zuk4
$schema: bean/1.0.0
title: 'Geometric u(q₀): real boost u=ln q₀ is muon-sign-correct under corrected form but refuted as full map (nearly-const across anchors); sign-flip needs the boost→spin complex part (diagonal-crossing). Correct third wrong-form probe.'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-27T00:27:42Z
updated_at: 2026-11-28T15:18:44Z
parent: qou-avtq
blocked_by:
    - qou-cds1
---


## 2026-10-10 — evidence re-check (verification sweep of `qou-avtq`)

**Verdict: EVIDENCE-UNRELIABLE.** Both conclusions presuppose the anchor sign flip, which CAL-3 does not resolve, and the C-frame swing. Redo after qou-cds1 or a sign-resolved c3.

Evidence: Commit 81ae834c38. "Muon-sign-correct" and "sign-flip needs spin" both presuppose the anchor signs (unresolved per the witness). "Nearly constant across anchors" uses the C-frame swing.

Status: `todo` → `todo` (unchanged: edited today by another session, or held in-progress).
Checked against qou `main` at `77695711d2`. Probes were re-run only where cheap and decisive. A numeric result counts as evidence only where it reproduces and its precision exceeds the gap it decides; convention-C numbers are not evidence about convention-D claims.

- **2026-11-28 (merge-steward)**: Landed PR `#10042` (`claude/drain-zuva-cos-resum-and-zuk4-boost-proton-20261128` @ `67a9b0351def`) onto `origin/main` at `1b28564df68ccd3cbbc42cdb138673d272f81356` (`MISSING: 0`, `QBetaCosResummationAndBoostD.lean` + 85-dps proton-pinned witnesses). Marked `completed`.
