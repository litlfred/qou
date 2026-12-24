---
# qou-p48p
$schema: bean/1.0.0
title: Formalise wenzl1988 in Lean (prop:schur-weyl-mass-decomposition, provedIn)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T18:35:32Z
parent: qou-pcit
---

`prop:schur-weyl-mass-decomposition` (`folio/quantum-observable-universe/mass-theory/schur-weyl-mass-decomposition.ts`) is provedIn **wenzl1988**: §3, Thm. 3.4 and Cor. 3.6 at level r = 2 (quantum-trace / Schur–Weyl decomposition of the Temperley–Lieb Markov trace over ≤2-row partitions with Schur/hook-content weights s_λ(q,q⁻¹)/[2]_q^n; R-matrix duality in jimbo1986).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- lean.ref: `qou:QOU.BraidKnot.SchurWeylMassDecomposition`
- Block caveat: **Two false axioms deleted from the sibling `.lean`.** `a_eq_one_three_channels_axiom` (partitions of 3 number 3) and `additive_wedderburn_missing_partitions_axiom` both quantified over every `SchurWeylMassDecomposition` as though its `partitions` field were the complete partition list. It is free data: the only field relating it to anything, `decomposition`, is satisfiable for any list by choosing `markovTrace` to match, so the list can be empty. Refuted by `not_a_eq_one_three_channels` and `not_additive_wedderburn_missing_partitions`. The cited combinatorics is not in dispute -- 3 is the number of partitions of 3 -- but neither Lean statement said that. A statement that did would quantify over `Nat.Partition 3`, or the structure would carry a completeness field; that refactor is not guessed at here.

Beans the block already names: qou-x60n (completed), qou-z9ws (completed); none of them is an open bean for this formalisation.

## Done when

Lean proves the statement wenzl1988 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): claimed. Assembling the weights s_λ(q,q⁻¹)/[2]^n for every n over a commutative ring from the uniqueness of the Markov trace and the Wenzl-weighted seminormal trace.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22 (thread "Work the backlog, lane 2 of 3 (evening)"): Proved on local branch lane2-markov-weights: `QOU.SchurWeyl.MarkovWeights.markov_trace_eq_sum_schur`, all n, any commutative ring with q and 1-q^m units, standard axioms. Close when its PR merges. Patch in /mnt/project-files/markov-weights-2026-12-22/.


## 2026-12-22, backlog lane 2 (evening)

PR 17382 merged into main at 2026-12-22T18:32:48Z (54dfa23a97). On main, `lean.ref` of prop:schur-weyl-mass-decomposition is `QOU.SchurWeyl.MarkovWeights.markov_trace_eq_sum_schur`, validation leanok: sorry-free, axioms propext, Classical.choice, Quot.sound. Closed.
