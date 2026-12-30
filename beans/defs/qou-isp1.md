---
# qou-isp1
$schema: bean/1.0.0
title: "Independent strands: definition and splitting theorem in Volume I"
status: completed
type: task
priority: normal
parent: qou-5vkl
pr: 21559
tags:
    - quantum-observable-universes
created_at: 2026-12-29T16:36:30Z
updated_at: 2026-12-30T00:01:49Z
---

Thread "Prove independent strands always split". PR: https://github.com/litlfred/qou/pull/21559 (branch claude/independent-strands-split-2026-12-29, head b1365fbaa509). Opened on the owner's tap, 2026-12-29 16:30Z.

## Done
- [x] Lean: MathlibExt/StrandsSplit and MathlibExt/StrandsSplitSimple compile, no sorry, standard axioms only.
- [x] Pages def:independent-strands, prop:strands-split, prop:independent-strands-meet, prop:simple-strands-split, and a scope remark.
- [x] Three strands, with the charge line L: L against V, then L with V against W.
- [x] Audit docs/audits/2026-12-29-separated-strands.md, with the counterexample Sym^2 V tensor J.
- [x] Strangler ratchets, paper preflight and KG check clean at b1365fbaa509.

## Waits on
- [ ] PR 21515, then PR 21525, merged. After that, retarget 21559 to main, regenerate the volume index and the KG nodes, and hand the head to the merge manager.

## Not done, optional
- check-sidecars.sh timed out, so it has no result for this branch.
- The counterexamples were not checked against N1, W0 and W1.
- The unit is written as a raw empty-set glyph; the notation work may replace it with its macro.

## 2026-12-29 status-lag close (qou-y48h Batch 2)
Verified 100% landed on `origin/main` (`728e4fdb41c8`) via merged PR `#21559` (`merge_commit_sha=169ca762e82906ac071663ede79e0a28c2b1c198`): `MathlibExt/StrandsSplit.lean` and `MathlibExt/StrandsSplitSimple.lean` (`0 sorry`), `def:independent-strands`, `prop:strands-split`, `prop:independent-strands-meet`, `prop:simple-strands-split`, and `docs/audits/2026-12-29-separated-strands.md` are all live on `origin/main`. Rule §13a verified (`0` open conjecture references).
