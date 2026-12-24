---
# qou-4r7w
$schema: bean/1.0.0
title: Formalise in Lean the cited result lem:feynman-eigenbasis-decomposition (provedIn jimbo1986)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-12T01:15:00Z
updated_at: 2026-12-23T01:06:10Z
parent: qou-pcit
---

Block `lem:feynman-eigenbasis-decomposition` (folio/quantum-observable-universe/braids-and-knots/feynman-eigenbasis-decomposition.ts) is provedIn `jimbo1986` (main theorem specialised to N = 2: U_q(sl_2) and H_n(q) double-centralise on V^{⊗n} (dim V = 2), decomposing V^{⊗n} over two-row partitions λ ⊢ n (ℓ(λ) ≤ 2)). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Filed under epic qou-pcit; the block now carries `tracking: ["qou-4r7w"]`.

The block's lean.ref today is `qou:QOU.FeynmanPathIntegrals.eigenbasis_decomposition`; check whether it states the cited result or is a partial model/wrapper.

## Done when

A ring-first Lean theorem (generic commutative ring where the statement allows, §7c; no sorryAx; lean-direct exit 0 with `-DautoImplicit=false`) states the cited result as the block states it, and the block's lean.ref points at it. Or: the owner rules the citation sufficient for this block and the bean is closed with that ruling quoted.


2026-12-14: claimed by thread 'Add more sibling to proof drain' on branch claude/formalize-cited-1214 (owner: "Do the formalizations").


2026-12-14: R-matrix Hecke action on V^{⊗n}, weight preservation and commutation with U_q(sl2) proved for every n (QOU/BraidsAndKnots/QuantumSchurWeylSl2.lean). Remaining: double centraliser / the decomposition V^{⊗n} ≅ ⊕ L_λ ⊗ S_λ (Jimbo 1986).

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): part 2 of the lemma proved on local branch lane2-markov-weights at c6d3c193cc (patch /mnt/project-files/schur-weyl-duality-2026-12-22/schur-weyl.patch), waiting for the owner card. Axioms propext, Classical.choice, Quot.sound. `quantum_schur_weyl_duality_sl2`, `mult_spin`. Same block as qou-gmi3; close with it when merged.

2026-12-22 (moved here from a front-matter line it had broken; text as written): `QuantumGL.quantum_schur_weyl_duality` (QuantumGLNotRootOfUnity.lean): any field, q nonzero and not a root of unity: images of U_q(gl_d) and H_n(q) are each other's commutants, the decomposition, M_lambda = 0 iff more than d rows, simplicity and non-isomorphism.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). All three parts are proved on main, but lean.ref names parts 1 and 3 only. A single theorem for lean.ref is next on lane2-wave3.


## 2026-12-22, backlog lane 2 (evening)

What is left for one lean.ref: `decomposition_proved_part` uses Ř with q − q⁻¹ on e₁⊗e₀ (QuantumSchurWeylSl2.σop), the Schur–Weyl files use it on e₀⊗e₁ (rCheckN). Swapping the two letters intertwines them; that bridge, for σ_i, E, F and K, is not written yet.


## 2026-12-23, backlog lane 2 (evening)

PR 17711 merged into main at 2026-12-23T00:58:58Z (bd6cbc6cb8). Done-when met: one theorem for the whole lemma, `QOU.FeynmanEigenbasis.feynman_eigenbasis_decomposition` (braids-and-knots/feynman-eigenbasis-decomposition.lean:184 on main), is the lean.ref.
