---
# qou-lpih
$schema: bean/1.0.0
title: 'Settle conj:neutron-outer-radiative-dressing: Outer radiative dressing of the neutron-decay electron'
status: todo
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:41:28Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-dtg4
targets:
    - 'conj:neutron-outer-radiative-dressing'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/neutron-outer-radiative-dressing.ts` (conj:neutron-outer-radiative-dressing, "Outer radiative dressing of the neutron-decay electron"). Lean carrier: `QOU.StandardModel.NeutronOuterRadiativeCorrection.OuterRadiativeDressingClass`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## Progress 2026-12-23
Statement reworded to first order in α at each fixed energy (owner card tap 2026-12-23T15:57:14Z, "Proofs and paper fixes"): as an identity at every energy it is refuted for a non-negative rate (`no_nonneg_dressing`). Derived: the endpoint logarithm, `emission_integral`. Still missing: the model's own emission law for the decay electron, the rule that makes the no-emission probability finite, and the other terms of g. Note: `docs/audits/2026-12-23-neutron-beta-corrections.md`.
