---
# qou-0vet
$schema: bean/1.0.0
title: Port the Jimbo gl_d stack to Module.End so QuantumGLWeightsRing drops its Matrix bridge
status: in-progress
type: task
priority: normal
tags:
    - hecke-core
created_at: 2026-12-15T15:16:59Z
updated_at: 2026-12-25T14:50:00Z
parent: qou-k4oq
---

Owner question 2026-12-15 (merge-steward thread): "can we do w/o matrix? or just a bridge to existing results external?"

PR #14809 (QuantumGLWeightsRing.lean) states the Jimbo gl_d action of the Hecke algebra C on Module.End R (V^⊗m), but reaches the existing Jimbo coordinate stack through one bridge, `endOf := Matrix.toLinAlgEquiv'` (2 matrix-use tokens, owner-approved admit). The bridge goes away once the stack itself lives on Module.End.

## Scope
Restate on Module.End (no Matrix), ring-first, the Jimbo layer the ring file uses, in dependency order:
1. `JimboGL.lean`, `QuantumGLAction.lean`: strandBraid, heckeActionGL, as endomorphisms of the tensor power (PiTensorProduct or Fin m → Fin d → R basis functions), with the Hecke relations proved there.
2. `QuantumGLWeights.lean`: weightProj, raiseOp, their commutation with strandBraid.
3. Re-point `QuantumGLWeightsRing.lean` at the new definitions and drop `endOf` (matrix-use 2 → 0).
Field-level consumers (QuantumGLHWDim, QuantumGLHWSpechtId, QuantumGLGenericField, ...) stay on Matrix for now; they get a comparison lemma, not a rewrite. Matrix counts there (16–48 per file) are a separate drain.

## Done when
- QuantumGLWeightsRing.lean has 0 Matrix tokens and the strangler matrix-use ratchet drains by 2 with no other crossing.
- New Module.End files have 0 Matrix tokens, no new axioms, lean-verify sorry-free.
- No paper statement changes (Lean only); any change found to be needed goes on an owner card first.

2026-12-15 owner card (thread "Build Hecke cell modules through Wenzl"): "Port after the Specht link". Start this after S^λ ≅ seminormal Specht lands.

## 2026-12-22 check (thread 'Prove Bragg spacing for crystals')
Still blocked by the owner card 'Port after the Specht link': PR #14858 (S^λ ≅ seminormal Specht) is open. Not claimed.

## Claim 2026-12-25
Claimed by thread "Port the QuantumSl2 R-matrix chain to Module.End" (QOU project), after owner card 2026-12-19 03:11Z ("Yes, port the Jimbo layer"). Scope widened to the full upstream layer (TensorEmbeddingGL, QuantumGLAction, JimboGL, QuantumGLWeights, Jantzen, JimboGLWeyl), with Matrix bridges kept for the Kohno consumers. The field-level consumers were already moved to End in PRs 15738 and 15742. Plan: /mnt/project-files/base-ring-drain-2026-12-11/jimbo-layer-end-plan.md.
