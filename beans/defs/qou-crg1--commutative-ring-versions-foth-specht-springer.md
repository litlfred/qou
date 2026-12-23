---
# qou-crg1
$schema: bean/1.0.0
title: "Foth–Leitner, Jordan form, Specht and Springer proofs over commutative rings"
status: completed
type: task
priority: high
created_at: 2026-12-23T08:45:00Z
updated_at: 2026-12-23T15:35:00Z
---

Owner, 2026-12-23T07:17:13Z: "If a proof is over a field, reprove COMMRING r". Issue https://github.com/litlfred/qou/issues/18160, part of https://github.com/litlfred/qou/issues/18078.

Files: `folio/fothleitner2003-quaternionic-flags/lean/`, and in `HeckeTemperleyLieb/`: NilpotentOverRing, FreeFlag, HyperplaneCount, StrictFlagCount, StrictFlagDominance, NilpotentJordanType, SpechtClassification, SpechtStandardBasis(Core), SpechtDominanceCore, SpechtTriangularCore, SpechtCharFreeStandardBasis, SpechtSignCharacterisation, SpechtRecognition, SpringerCorrespondenceGLn, SpringerCorrespondenceProof, SpringerDataExists.

## Done when

The statements are over commutative rings with the weakest hypotheses found, each remaining field has a counterexample in `docs/audits/base-ring-exceptions.json`, the texts say the same, and the pull request is merged.

Merged: https://github.com/litlfred/qou/pull/18268
