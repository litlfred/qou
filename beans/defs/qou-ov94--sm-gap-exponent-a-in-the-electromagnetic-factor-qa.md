---
# qou-ov94
title: 'SM gap: exponent a in the electromagnetic factor q^(a Q1 Q2) (N-table F8)'
status: in-progress
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:37Z
updated_at: 2026-12-13T12:31:26Z
parent: qou-4iop
---

## Gap
Three readings give a = 1, 8, 2; replacing T3 by Q gives non-integer exponents. The obstruction is identifying electric charge with a Cartan weight (HyperchargeInputs, no instance). Test T1 negative (scope a).

## Lean class / file
folio/quantum-observable-universe/lean/QOU/StandardModel/HyperchargeInputs (class, no instance); probe computations/probes/forces_catalogue_gaps/t1_em_exponent.py

## What would discharge it
Instantiate HyperchargeInputs, then derive a; or name a. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
thread "Settle weak carrier and EM exponent" (https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu5LHMPAoprcqGpKVvXdMnZW), claimed 2026-12-13, branch claude/project-thread-corfiw

## Source
PR 14062 §4 T1; PR 14071 F8. Epic qou-4iop, milestone qou-htfv.
