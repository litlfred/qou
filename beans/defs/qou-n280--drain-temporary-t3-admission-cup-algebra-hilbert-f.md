---
# qou-n280
$schema: bean/1.0.0
title: 'Drain temporary T3 admission: cup-algebra Hilbert files (PR 15926)'
status: todo
type: task
priority: normal
created_at: 2026-12-19T13:44:13Z
updated_at: 2026-12-27T10:55:00Z
parent: qou-rtxm
---

Owner 2026-12-19 13:38Z: 'Not permanent admit on strangulations. Need to fix once others land. Build on top'. Files admitted at T3 in docs/audits/pre-transcription-baseline.json: QOU/BraidsAndKnots/CupAlgebraHilbertInstance.lean, QOU/GrobnerShirshov/HomogeneousGrading.lean (and CupChangeOfGenerators.lean if admitted). Restate the finrank counts at T2 (or behind the transcription layer) once the other strangler work lands, then remove the baseline entries.

## Claim 2026-12-26
Claimed by thread "Prove the n = 2 Koszul dual ranks" (coordinator pick after the per-theorem algebraic drains #19719/#19737). Plan: move the generic T3/T4 content (finrank counts, change-of-generators matrix) to MathlibExt, leave the QOU files ring-level, drop the three pre-transcription baseline rows.

## Claim 2026-12-26
Claimed by thread "Prove the n = 2 Koszul dual ranks" (coordinator pick after the per-theorem algebraic drains #19719/#19737). Plan: move the generic T3/T4 content (finrank counts, change-of-generators matrix) to MathlibExt, leave the QOU files ring-level, drop the three pre-transcription baseline rows.

## Progress 2026-12-26
PR litlfred/qou#19759 (owner tap): HomogeneousGrading moved to MathlibExt (+ degRank), CupAlgebraHilbertInstance now T2; both baseline rows removed. CupChangeOfGenerators stays T4 on purpose: Zhang over an algebraically closed field (isotropic vector from a quadratic root), the field is the content.
- 2026-12-26: PR #19759 MERGED.

- 2026-12-27 (owner card 10:46Z, "Keep everything held"): PR 20177 also holds CupRingKoszulTail.lean and CupRingDetUnit.lean (Zhang for an invertible table: free over local rings, projective over any ring; head 8b5f01e7bc). NOT admitted. Re-run scripts/strangler-ratchet-diff.py when the ring-first work lands and report to the owner. Possible route, as in #19759: move the generic Koszul-tail and local-freeness part to lean/MathlibExt/ (not scanned). The bridge and field-input part would still be a new QOU T3 file.
