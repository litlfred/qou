---
# qou-3oqj
$schema: bean/1.0.0
title: 'SM gap (ledger C3): m_mu is labelled derived in intro rows 24/29 and Conditional on the scorecard'
status: completed
type: task
priority: high
tags:
    - sm-closure
created_at: 2026-12-13T12:23:38Z
updated_at: 2026-12-15T12:30:00Z
parent: qou-4iop
---

## Gap
Intro row 24 and the 29-row text say the muon is derived; ACCURACY.md and Lean score it Conditional on conj:muon-lepton-relation (+211 ppb). Related: qou-sd9s, qou-ku91.

## Lean class / file
folio/quantum-observable-universe/lean/QOU/MassTheory/MuonLeptonRelation.lean : MuonLeptonRelation (no instance)

## What would discharge it
Owner decision on wording, then align; the class instance itself is qou-sd9s. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Resolve derived versus conditional discrepancies](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuPeBmdRBni5JZUVQRXh3EgR)

## Source
PR 14055 §7 C3. Epic qou-4iop, milestone qou-htfv.


## 2026-12-15 reconcile (milestone drain round 2, SM-closure batch)
Still inconsistent on main: intro-sm-26-parameters.md row 24 calls m_mu derived (hook equipartition discharge) while ACCURACY.md rows 18-19 and 134 score it Conditional on conj:muon-lepton-relation; quark rows name no conjecture. Needs the owner's wording; on the label-consistency theme card in sm-closure-cards/.

## 2026-12-15 completed
PR #14604 merged (owner card T1 "Label both Conditional"): the intro now labels the muon and quark rows to match the accuracy table; no number moved.
