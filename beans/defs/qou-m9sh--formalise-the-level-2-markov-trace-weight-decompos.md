---
# qou-m9sh
$schema: bean/1.0.0
title: Formalise the level-2 Markov-trace weight decomposition tr_M = Σ s_λ(q,q⁻¹)/[2]^n χ^λ in Lean (prop:schur-weyl-mass-decomposition, provedIn wenzl1988)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - citation-lean
created_at: 2026-12-11T20:16:43Z
updated_at: 2026-12-22T18:35:32Z
parent: qou-pcit
---

prop:schur-weyl-mass-decomposition is case (c): provedIn wenzl1988 §3 Thm 3.4 / Cor 3.6 at r = 2 (with jimbo1986 duality and the hook-content formula, macdonald1995). Its lean.ref QOU.BraidKnot.SchurWeylMassDecomposition is a structure whose decomposition field carries the identity; it is a wrapper and proves nothing. See also qou-qy9v (the Jimbo decomposition itself).

Owner card 2026-12-11, verbatim option: "Cite + Lean bean (Recommended)" (docs/coordination/owner-rulings.md). Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Block: folio/quantum-observable-universe/mass-theory/schur-weyl-mass-decomposition.

## Done when

Lean proves, for the Markov trace on H_n(q) at z = q²/[2], the block weights w_λ = s_λ(q,q⁻¹)/[2]^n (zero for three or more rows), at least for n ≤ 4 with general q, then all n; lean.ref points at it.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): same block as qou-p48p, worked together with it.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Proved together with qou-p48p (same block, same branch). Close when its PR merges.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:schur-weyl-mass-decomposition is `QOU.SchurWeyl.MarkovWeights.markov_trace_eq_sum_schur`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
