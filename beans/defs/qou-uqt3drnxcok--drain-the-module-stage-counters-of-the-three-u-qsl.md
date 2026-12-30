---
# qou-uqt3drnxcok
$schema: bean/1.0.0
title: Drain the module-stage counters of the three U_q(sl2) files
status: in-progress
type: task
priority: high
created_at: 2026-12-23T10:29:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-ifwe
---

Three new files are at stage T3 of the pre-transcription ratchet because their statements are about modules: `QOU/LiftingDescent/UqSl2Center.lean`, `QOU/LiftingDescent/UqSl2Casimir.lean`, `QOU/LiftingDescent/UqSl2InvariantForm.lean` (issues #18200, #18227).

Done when: each is back at T2, or its generic module part sits in `MathlibExt`:
- UqSl2Center: `rep` acts on `ℤ →₀ Cartan R` through `Module.End`; the normal form is `≃ₗ`. Candidate: move both to `MathlibExt/GeneralizedWeylAlgebra.lean`.
- UqSl2Casimir: only `casimirType_smul` names a module.
- UqSl2InvariantForm: the plane and its tensor square; candidate for a `MathlibExt` home together with `UqSl2Bialgebra`.

Also drain with them the 8 analysis counters of `QOU/Transcendental/MassTheory/Backing/MtowerProductForm.lean` (see qou-bcdrlsnx).
