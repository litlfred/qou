---
# qou-ov94
$schema: bean/1.0.0
title: 'SM gap: exponent a in the electromagnetic factor q^(a Q1 Q2) (N-table F8)'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:37Z
updated_at: 2026-12-13T12:46:49Z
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

## 2026-12-13T12:43:44Z result (PR 14098, issue 14097)
Reduced to one premise. a = 1/tr_rep(Q^2) per crossing, the charge-line part of the Jimbo Cartan factor (Lean EmExponentTraceForm.lean, sorry-free, projection_identity). 5 = V+W*: a = 3/4; V alone: 1; one generation: 3/16. 3/8 is domain-independent, so it does not fix a. The t1 readings 8 and 2 are one reading (h = 2 T3); 1 is the q of p_+[2], not a value of a. Remaining premise (F8 restated): which representation's trace form normalises the Cartan factor. Not Derived; nothing wired.

## 2026-12-13T12:46:49Z owner ruling
Owner tapped "The 5 = V ⊕ W* (a = 3/4)" (card cmsg_011bkBLBMGfXd4kzKFRJBWKuP7vr5F3B6scF5hWUCeKnvR): a = 3/4 is a named reading (F8). Gap reduced to that named premise; bean can complete once PR 14098 merges.

## Done 2026-12-13
PR #14098 merged. Under the owner ruling, a = 1/tr_5(Q²) = 3/4 per crossing; this is a named reading (F8), not Derived.
