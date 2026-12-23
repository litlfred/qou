---
# qou-k41e
$schema: bean/1.0.0
title: 'Settle conj:one-sided-vertex-normalisation: A one-sided right-handed weight replaces the symmetric average at both weak vertices of $Q_\\beta$'
status: completed
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:42:44Z
updated_at: 2026-12-23T16:04:22Z
parent: qou-dtrs
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/one-sided-vertex-normalisation.ts` (conj:one-sided-vertex-normalisation, "A one-sided right-handed weight replaces the symmetric average at both weak vertices of $Q_\\beta$"). Lean carrier: `QOU.Nuclear.OneSidedVertexNormalisation.TwoVertexOneSided`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## Summary of Changes
Refuted under `conj:decay-energy-scale` (reading R2): the only vertex count that agrees with it is 0 (`one_sided_exponent_zero`, `two_vertex_excluded`). Without that premise it is undetermined: `one_sided_undetermined`. A factor on the decay rate is a different statement, which no block makes. Lean: `QOU/Nuclear/ScoredSplitExcludesCorrections.lean`. Block retired to fsh-guts `retired-blocks/observations/` (owner card tap 2026-12-23T15:57:14Z, "Proofs and paper fixes"). Note: `docs/audits/2026-12-23-neutron-beta-corrections.md`.
