---
# qou-sblf
$schema: bean/1.0.0
title: 'SM gap (ledger C4): quark, CKM, PMNS, alpha_s, m_H rows have no named conjecture or stale bean bodies'
status: completed
type: task
priority: normal
tags:
    - sm-closure
created_at: 2026-12-13T12:23:38Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
The intro labels m_u, m_d, m_s, m_b, m_c Conditional but ACCURACY.md names no conjecture for them; bean bodies qou-pj82, qou-y0mq, qou-b1k4, qou-5iaz, qou-ha6c predate the scored rows.

## Lean class / file
ACCURACY.md §2b; intro-sm-26-parameters.md

## What would discharge it
Name the conjecture behind each row (or relabel "not stated as a conjecture") and update the bean bodies. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Resolve derived versus conditional discrepancies](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuPeBmdRBni5JZUVQRXh3EgR)

## Source
PR 14055 §3b.4, §7 C4. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still inconsistent on main: intro-sm-26-parameters.md row 24 calls m_mu derived (hook equipartition discharge) while ACCURACY.md rows 18-19 and 134 score it Conditional on conj:muon-lepton-relation; quark rows name no conjecture. Needs the owner's wording; on the label-consistency theme card in sm-closure-cards/.

## 2026-12-15 completed
PR #14604 merged (owner card T1 "Label both Conditional"): the intro now labels the muon and quark rows to match the accuracy table; no number moved.
