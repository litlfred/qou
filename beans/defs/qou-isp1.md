# qou-isp1
$schema: bean/1.0.0
title: "Independent strands: definition and splitting theorem in Volume I"
status: in-progress
type: task
priority: normal
parent: qou-5vkl
pr: 21559
tags:
    - quantum-observable-universes
created_at: 2026-12-29T16:36:30Z
updated_at: 2026-12-29T16:36:30Z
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
