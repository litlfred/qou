---
# qou-cuye
$schema: bean/1.0.0
title: 'Settle conj:em-coupling-form-b-additive: Form B: one-loop truncation of the two-loop fine-structure fixed point'
status: in-progress
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:36:22Z
updated_at: 2027-01-01T16:55:00Z
parent: qou-dtg4
targets:
    - 'conj:em-coupling-form-b-additive'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/em-coupling-form-b-additive.ts` (conj:em-coupling-form-b-additive, "Form B: one-loop truncation of the two-loop fine-structure fixed point"). Lean carrier: `QOU.StandardModel.AlphaEmConditionalReduction.FormBMinimalKernelClass`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## 2026-12-25: status after #18439 (thread "Close the α_EM two-loop conditional")

Stays todo. Neither (a) nor (b) is reachable now:
- (a) #18439 proves `independent`: with the other terms of the equation fixed, both `c₂ = 0` (Form B) and `c₂ ≠ 0` are satisfiable, and `coeff_injective` gives a different α for each. So no proof of Form B from the stated terms exists; it needs a new premise (the same vertex equations as qou-mdri, with `(N+2)(N+4)v = −h²H`). In the zero-mode reading, Form B's sextic vertex is negative at every q > 1, so the cut action has no finite integral (audit 2026-12-23, "What it does not give" item 2).
- (b) Not superseded for retirement: the m_K/m_π producers still use the Form B cubic (`computations/mesons/meson_kaon_pion_derivation_probe.py`). Retiring needs the owner's card and a producer change first.

## Claim 2027-01-01 16:55Z
Claimed by the thread "Derive generations, chirality and mixing" (session_01VQDpPeB3e8x3FGhd4Bq7v7), on the coordinator's relay of Carl's "drain open conjectures milestons" (2027-01-01 15:29Z). Plan: prove, refute, or sort under the one-rule ruling of 2027-01-01 (PR #22398). Any math PR waits for Carl's card.

- 2027-01-01: one-rule relabel PR https://github.com/litlfred/qou/pull/22513 opened (ready, not merged), per owner card tap "Yes, all five, one PR each". Bean goal met once it merges.
