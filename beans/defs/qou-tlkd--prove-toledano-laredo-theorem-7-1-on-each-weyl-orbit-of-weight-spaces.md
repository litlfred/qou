---
# qou-tlkd
$schema: bean/1.0.0
title: 'Toledano Laredo math/0009181, Theorem 7.1: prove it on each Weyl orbit of weight spaces, and correct the reference key in the Lean comments'
status: in-progress
type: task
priority: normal
created_at: 2026-12-23T23:50:00Z
updated_at: 2026-12-23T23:50:00Z
parent: qou-sfms
---

Lane R5-N1 (issue #17388).

Theorem 7.1 of "A Kohno-Drinfeld theorem for quantum Weyl groups" (arXiv math/0009181, key `toledano-laredo2000`) compares the two braid group actions on V^mu, the sum of the weight spaces over one Weyl orbit. The Lean theorems `toledano_laredo` and `quantumWeyl_monodromy` compare them on the whole of V, which is weaker: the isomorphism is not shown to carry weight spaces to weight spaces.

The Lean comments use the key `toledanolaredo2002`, which since f5cb2ccfa0 is a different paper ("Flat connections and quantum groups"). This is why qou-hmwz found no match.

## Done when

- [ ] The isomorphism in the Lean theorems carries each weight space to the weight space of the same weight, over C[[h]] and for numerical h
- [ ] Theorem 7.1 is stated on each Weyl orbit
- [ ] The Lean comments cite `toledano-laredo2000`
- [ ] No sorry, standard axioms only, ratchets clean, merged
