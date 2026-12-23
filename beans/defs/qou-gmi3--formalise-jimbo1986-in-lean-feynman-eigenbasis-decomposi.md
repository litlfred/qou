---
# qou-gmi3
$schema: bean/1.0.0
title: Formalise jimbo1986 in Lean (lem:feynman-eigenbasis-decomposition, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-23T01:06:10Z
parent: qou-pcit
---

`lem:feynman-eigenbasis-decomposition` (`folio/quantum-observable-universe/braids-and-knots/feynman-eigenbasis-decomposition.ts`) is provedIn **jimbo1986**: main theorem specialised to N = 2: U_q(sl_2) and H_n(q) double-centralise on V^{⊗n} (dim V = 2), decomposing V^{⊗n} over two-row partitions λ ⊢ n (ℓ(λ) ≤ 2).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.FeynmanPathIntegrals.eigenbasis_decomposition`
- Block caveat: The Lean declaration eigenbasis_decomposition returns the bound $\#\{\lambda\} \leq \lfloor n/2 \rfloor + 1$ as a field of its input; the Schur--Weyl decomposition of $V^{\otimes n}$ and the braid action on each $S_\lambda$ are not formalised.

## Done when

Lean proves the statement jimbo1986 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed together with qou-qy9v (same theorem at N = 2).

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed; proved on local branch lane2-markov-weights at c6d3c193cc (patch /mnt/project-files/schur-weyl-duality-2026-12-22/schur-weyl.patch), waiting for the owner card. Axioms propext, Classical.choice, Quot.sound. `quantum_schur_weyl_duality_sl2` (any field) and `mult_spin` (characteristic 0) are part 2 of lem:feynman-eigenbasis-decomposition. Close when merged.

2026-12-22 (moved here from the front-matter field updated_at, which it had broken; text as written): `QuantumGL.quantum_schur_weyl_duality` (QuantumGLNotRootOfUnity.lean): any field, q nonzero and not a root of unity: images of U_q(gl_d) and H_n(q) are each other's commutants, the decomposition, M_lambda = 0 iff more than d rows, simplicity and non-isomorphism.


## 2026-12-22, backlog lane 2 (evening)

Same block as qou-4r7w, same remaining step: lean.ref must name one theorem for all three parts (lane2-wave3).


## 2026-12-23, backlog lane 2 (evening)

Same block as qou-4r7w. PR 17711 merged into main at 2026-12-23T00:58:58Z (bd6cbc6cb8); lean.ref is `QOU.FeynmanEigenbasis.feynman_eigenbasis_decomposition`, the whole lemma, and provedIn is gone.
