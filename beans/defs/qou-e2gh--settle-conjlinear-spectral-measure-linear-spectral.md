---
# qou-e2gh
$schema: bean/1.0.0
title: 'Settle conj:linear-spectral-measure: Linear spectral measure of the production pair weight'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:39:25Z
updated_at: 2027-01-01T17:15:00Z
parent: qou-dtg1
targets:
    - 'conj:linear-spectral-measure'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/linear-spectral-measure.ts` (conj:linear-spectral-measure, "Linear spectral measure of the production pair weight"). Lean carrier: `QOU.Nuclear.ProductionBindingHypotheses.LinearSpectralMeasure`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2027-01-01 claim
Claimed by the thread "Settle the bond share conjectures" (https://claude.ai/code/session_01VQDpPbuJHwREowuM1JUNfh). Branch `claude/bond-share-rules-2027-01-01`.

## 2027-01-01 verdict
A choice of unit: exactly one I_0^2 works for every q and m_e (`GeneratorModeUnitChoice`, Lean in https://github.com/litlfred/qou/pull/22523). Owner card tap 17:26Z, "Yes, a definition": relabel in a separate PR once #22468 has landed; four rows go from Conditional to Selected.

**2027-01-01 19:50Z.** PR #22583 is open and ready: the block becomes `def:linear-spectral-measure` (owner tap 17:26:50Z) and twelve rows become Selected. It goes before #22468. Close this bean when it merges.

**2027-01-01 20:15Z.** PR #22583 merged: the block is `def:linear-spectral-measure`. Closed.
