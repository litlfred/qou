---
# qou-6g8w
$schema: bean/1.0.0
title: 'Settle conj:em-insertion-adds-to-qbeta: The raw all-pairs charge insertion adds to $Q_\\beta$'
status: completed
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:36:50Z
updated_at: 2026-12-23T16:04:22Z
parent: qou-dtrs
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/em-insertion-adds-to-qbeta.ts` (conj:em-insertion-adds-to-qbeta, "The raw all-pairs charge insertion adds to $Q_\\beta$"). Lean carrier: `QOU.Nuclear.EMInsertionNeutronMass.EMInsertionAddsToQ`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## Summary of Changes
Refuted under `conj:decay-energy-scale` (reading R2), for 1 < q, q² ≤ 2, m_e ≠ 0: `em_insertion_excluded`. Without that premise it is undetermined: `em_insertion_undetermined`. Lean: `QOU/Nuclear/ScoredSplitExcludesCorrections.lean`. Block retired to fsh-guts `retired-blocks/observations/` (owner card tap 2026-12-23T15:57:14Z, "Proofs and paper fixes"). Note: `docs/audits/2026-12-23-neutron-beta-corrections.md`.
