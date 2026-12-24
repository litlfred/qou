---
# qou-ksa1
$schema: bean/1.0.0
title: 'Prove Koornwinder-Swarttouw 1992, Proposition A.1 (little q-Jacobi to q-Bessel limit) in Lean over every commutative Banach ring'
status: completed
type: task
priority: normal
created_at: 2026-12-23T23:24:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388). `QOU/SpecialFunctions/QMehlerHeineTerm.lean` proves the termwise identity and cites the limit
itself (arXiv 1208.2521v1, Proposition A.1).

## Done when

- [x] The limit is proved, uniformly for x in compact subsets of C, as in the paper
- [x] The general form holds over a commutative Banach ring
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-1208.2521v1#proposition:A.1`: `koornwinder_swarttouw_proposition_A_1`, `QOU/Transcendental/SpecialFunctions/QMehlerHeine/KoornwinderSwarttouw.lean`

The form over a commutative Banach ring is `tendstoUniformlyOn_phi21` in QMehlerHeine/Limit.lean.
