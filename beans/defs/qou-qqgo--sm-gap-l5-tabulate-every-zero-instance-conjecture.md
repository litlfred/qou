---
# qou-qqgo
$schema: bean/1.0.0
title: 'SM gap (L5): tabulate every zero-instance conjecture class behind the SM rows'
status: completed
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:51Z
updated_at: 2026-12-13T15:26:41Z
parent: qou-4iop
---

## Gap
The true size of the open surface is the count of zero-instance classes; it is not tabulated in one place.

## Lean class / file
lean tree under QOU/

## What would discharge it
Generate the table by script (grep for class ... : Prop with no instance) and keep it current. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
unowned

## Source
PR 14055 §8 L5. Epic qou-4iop, milestone qou-htfv.


2026-12-13: done as PR 14076 (issue 14075). Script computations/audits/sm_zero_instance_classes.py, table docs/audits/2026-12-13-sm-zero-instance-classes.md. 40 classes in SM scope, 37 zero-instance; TwoVertexOneSided and FormCPinned are Prop predicates, not classes; CrystalGraphRealization declared 3x. Bean stays open until the PR merges.


2026-12-13: PR 14076 merged 15:26Z.
