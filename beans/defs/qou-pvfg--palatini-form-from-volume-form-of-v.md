---
# qou-pvfg
$schema: bean/1.0.0
title: 'Does the degree-four gravity form on the frame come from the volume form of V?'
status: todo
type: task
priority: normal
tags:
    - axioms
    - coordinate-free
    - action
created_at: 2026-12-29T20:20:00Z
updated_at: 2027-01-01T21:20:00Z
parent: qou-x2v3
---

**First question: not started.** Left over from bean qou-vact (PR #21579, merged). No owner decision yet; ask before any page change.

**Question.** The gravity action, read as a form of degree four on the frame V ⊗ V^∨ with two of its slots filled by the curvature, looks like a volume form. Is it built from the volume form of V? If so, `thm:volume-form-stationary` applies to it. The connection stays an extra choice either way, and N28 stands until this is decided.

**Second lead: proved and merged (2027-01-01).** PR #22629, `thm:volume-form-of-a-sum`, Lean `MathlibExt/JointVolumeForm/{Interleaving,Laws}.lean`. The form of a sum is the sum of all interleavings of the two forms with one crossing per passage. Its laws are the two laws and the crossing law, if the crossing slides through both forms and is invertible, also when either strand is turned around. It is unique up to scale. Owner card tap 2027-01-01 20:35:25Z. The first question above stays open.

**Start from.** `thm:volume-form-stationary`; Lean `MathlibExt/VolumeFormAction.lean` and `MathlibExt/VolumeFormActionChain.lean`; `prop:qou-canonical-action`.
