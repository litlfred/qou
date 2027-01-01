---
# qou-hfb3
$schema: bean/1.0.0
title: Align prop:bring-reflection-parity cited conformal/hyperbolic-isometry sentence with BringReflectionParityStatement.lean
status: in-progress
type: task
priority: normal
created_at: 2026-12-30T01:02:09Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
---

## Defect & Evidence (`origin/main @ 5927ad3d795`)

Cold 3-round-trip `proof-narrative-lean-equiv` review of `prop:bring-reflection-parity` (`folio/quantum-observable-universe/brings-surface/bring-reflection-parity.{md,ts}`, currently `NEW ... agreement:stale` in `scripts/result-completeness-ratchet.py --check`) found an unformalised smooth-curve sentence inside the italic Proposition statement:

- `bring-reflection-parity.md:1` states inside the italic Proposition: *"Since the conformal automorphism group of Bring's curve is $S_5$ \cite{riera-rodriguez-1992}, complex conjugation of its real equations is an anticonformal involution commuting with $S_5$, and every isometry of the hyperbolic metric is conformal or anticonformal, the full isometry group of the curve is also $S_5 \times \mathbb{Z}/2$, of order $240$."*
- `folio/quantum-observable-universe/lean/QOU/BringsSurface/BringReflectionParityStatement.lean:15-19` (`reflection_parity_statement`) explicitly documents: *"What is **not** here, and is stated as a cited input in the block: that the conformal automorphism group of Bring's curve is `S_5` ... from which `S_5 x <c>` is the full isometry group, and that `c` is complex conjugation on the curve."* Lean proves the finite-map homology/cohomology and intersection-pairing statements on `H_1(Sigma; Z)`, not the smooth Riemann-surface conformal/hyperbolic-isometry group identification.

## Done when
1. Either formalise the algebraic/conformal automorphism group `Aut(Bring) = S_5` and anticonformal involution extension `S_5 x Z/2` in Lean, OR ask the owner on a decision card before moving the cited `riera-rodriguez-1992` smooth-curve conformal/hyperbolic-isometry sentence out of the italic Proposition statement into post-statement prose / explicit hypothesis.
2. Refresh `.jsonld` if `.md`/`.ts` changes and record an independent cold `proof-narrative-lean-equiv` review.

Claimed by Swarm-1 (2026-12-31 15:29Z)
