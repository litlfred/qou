---
# qou-cbrt
$schema: bean/1.0.0
title: "Cube root of q from the volume form of colour"
status: completed
type: task
priority: normal
pr: 21567
parent: qou-5vkl
tags:
    - quantum-observable-universes
created_at: 2026-12-29T17:40:00Z
updated_at: 2026-12-29T18:53:00Z
---

Thread "Prove colour gives a cube root of q". Branch claude/cube-root-of-q-2026-12-29, PR https://github.com/litlfred/qou/pull/21567 (owner tap 2026-12-29 17:41Z). Audit docs/audits/2026-12-29-cube-root-of-q.md.

## Done
- [x] Lean MathlibExt/StrandRootOfQ: r^k q = 1 for a volume form of degree k with crossing r c_q; k = 3 gives the cube root. No sorry.
- [x] Meaning of the choice, dual, mirror image, same-q question, hypercharge Z/6 lemma, effect on N44.

- [x] Page thm:volume-form-root-of-q.
- [x] N44 narrowed: branch claude/n44-narrowing-2026-12-29, Lean MathlibExt/CellSplit, audit docs/audits/2026-12-29-n44-narrowed.md. PR https://github.com/litlfred/qou/pull/21570 (owner tap 18:03Z). Merged 2026-12-29 18:51Z.

## Not done
- [x] PR 21567: reviewed by two fresh reviewers, record in the block attestations. Merged 2026-12-29 18:24Z.
- Open, optional: the unit value of the volume form is derived from N0 by hand, not in Lean.
