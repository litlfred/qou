---
# qou-3wo3
$schema: bean/1.0.0
title: 'ElectroweakVevGaps: restate real-number lemmas over an ordered field'
status: completed
type: task
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:18Z
updated_at: 2026-12-22T11:22:18Z
parent: qou-stm0
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/15944 (#15944). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## 2026-12-22 claimed (thread "Prove the 3D binding network conjectures", session https://claude.ai/code/session_01Qmmkt6Arwjk4z3miAFLHFc)

## 2026-12-22 result (branch claude/ew-vev-ordered-field-1797957715)
Restating over [Field K] [LinearOrder K] [IsStrictOrderedRing K] compiles, and the callers at ℝ instantiate unchanged. But strangler-ratchet-diff then reports a NEW base-ring crossing (field-class 0 -> 5), so the issue's "ordered field" target conflicts with the ring-first ratchet. A ring-first restatement needs q⁻¹ replaced by a unit and the /2 in treeK removed, which changes the API that the Transcendental callers use. Owner card posted. Stale-olean note: the cached EmCouplingBringZeroMode/ElectroweakBringSchwingerBridge oleans (2026-12-08) predate source; rebuild them before judging EW errors.

## 2026-12-22 PR #17522: ring-first redo (no Field class, strangler clean); handed to the merge steward.

## 2026-12-22 merged as PR #17522.
