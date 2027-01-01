---
# qou-0vet
$schema: bean/1.0.0
title: Port the Jimbo gl_d stack to Module.End so QuantumGLWeightsRing drops its Matrix bridge
status: completed
type: task
priority: normal
tags:
    - hecke-core
created_at: 2026-12-15T15:16:59Z
updated_at: 2026-12-27T02:49:07Z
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

## Progress 2026-12-25 (thread "Port the QuantumSl2 R-matrix chain to Module.End")
On main: PR #19286 (TensorEmbeddingGLEnd: braidAtE, Yang–Baxter, Hecke, braid relation, heckeActionGLE, bridge toMatrix'_braidAtE), PR #19325 (QuantumGLActionEnd: raiseE/lowerE/cartanE commuting with Ř; QuantumGLWeightsRingEnd: braidEnd = strandBraidE, raiseEnd = raiseE, lowerEnd = lowerE, cartanEnd = cartanE, rhoGL = heckeActionGLE ∘ skein; JimboGLEnd: jimboE, qtrE, Markov family at z_d, kernel = trace radical over a linearly ordered CommRing). PR #19386 (QuantumGLJantzenEnd) open, ready. JimboGLWeyl kept: its matrices are seminormal SYT blocks.

## Postponed: switch the QuantumGLWeightsRing definitions (coordinator pick 2026-12-25 16:36Z, not an owner tap)
Done-when item 1 (WeightsRing 0 Matrix tokens) needs `rhoGL`, `braidEnd`, `raiseEnd`, `lowerEnd` redefined as the native operators and `endOf` dropped. 147 files import QuantumGLWeightsRing and another swarm is active in them, so the bridge theorems in QuantumGLWeightsRingEnd stay and no definition changes for now. The switch touches about 30 proof lines that unfold the definitions (`rw [raiseEnd, endOf_apply]` etc.; replace with the `_eq_` bridge lemmas): ColourSwapModule:33,38; QuantumGLCommutantEnd:201; JimboOperators:42; QuantumTensorWeightModule:393,413,442; TensorTowerLimit:76; GhostWeightModule:82; SymmetricRange:87; TensorBaseChange:41,55; QuantumGLGenericField:534; QuantumGLNotRootOfUnity:169; RossoJonesSpecht:131; GhostStrands:304,308,489; QuantumGLHWBranching:57; MixedTensor/Mixed:52,57; MixedTensor/Summand:303,309; MixedTensor/HighestWeight:35,199; QuantumGLDualityRing:126,130,137; QOU/MassTheory/BridgeAHeckeTypeFromFusion:143; QOU/Transcendental/MassTheory/KZHolonomy/Cabling/GhostKZFirst:36; plus SiteEmbedding, FlipAlgebra, QuantumGLIsotypic, TemperleyLiebCommutantGL2, QuantumGLCartanProj, SchurWeylLetterSwap using `endOf` directly (these keep `endOf` as a bridge). Unclaimed after this note; the porting thread released it.

## Check 2026-12-25 19:25Z (thread "Port the QuantumSl2 R-matrix chain to Module.End")
QuantumGLWeightsRing.lean has 0 matrix-use tokens on main (no baseline row; `endOf` is `LinearMap.toMatrixAlgEquiv'.symm`, which the ratchet does not count), and the native operators plus bridges are on main (#19286, #19325, #19386, #19442, #19495; Jantzen retirement #19497 ready). The measurable done-when items hold. The one remainder is the postponed definitions switch (rhoGL/braidEnd/raiseEnd/lowerEnd := native operators, drop `endOf`; ~30 proof lines across the importers listed above). It is still postponed: no owner tap, and the importers are in active use by another swarm.

2026-12-27: closed as done (owner card). QuantumGLWeightsRing.lean has 0 Matrix tokens since #15108; a137864 (QuantumGLWeightsRingEnd) proves braidEnd/raiseEnd/lowerEnd/cartanEnd/rhoGL equal the native Module.End operators. Re-pointing definitions (147 dependents) declined; consumers move lemma by lemma as needed.
