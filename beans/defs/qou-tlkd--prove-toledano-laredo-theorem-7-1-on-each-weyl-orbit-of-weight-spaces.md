---
# qou-tlkd
$schema: bean/1.0.0
title: 'Toledano Laredo math/0009181, Theorem 7.1: prove it on each Weyl orbit of weight spaces, and correct the reference key in the Lean comments'
status: completed
type: task
priority: normal
created_at: 2026-12-23T23:50:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388).

Theorem 7.1 of "A Kohno-Drinfeld theorem for quantum Weyl groups" (arXiv math/0009181, key `toledano-laredo2000`) compares the two braid group actions on V^mu, the sum of the weight spaces over one Weyl orbit. The Lean theorems `toledano_laredo` and `quantumWeyl_monodromy` compare them on the whole of V, which is weaker: the isomorphism is not shown to carry weight spaces to weight spaces.

The Lean comments use the key `toledanolaredo2002`, which since f5cb2ccfa0 is a different paper ("Flat connections and quantum groups"). This is why qou-hmwz found no match.

## Done when

- [x] The isomorphism in the Lean theorems carries each weight space to the weight space of the same weight, over C[[h]] and for numerical h
- [x] Theorem 7.1 is stated on each Weyl orbit
- [x] The Lean comments cite `toledano-laredo2000`
- [x] No sorry, standard axioms only, ratchets clean, merged

## Closed

Merged in https://github.com/litlfred/qou/pull/18606 (head 0965a9efd2, 2026-12-24 07:24Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-math-0009181v3#theorem:7.1`: `toledano_laredo_orbit`, `QOU/Transcendental/BraidsAndKnots/CasimirMonodromy/ToledanoLaredoOrbit.lean`

No Lean file on main cites the key toledanolaredo2002 any more.
