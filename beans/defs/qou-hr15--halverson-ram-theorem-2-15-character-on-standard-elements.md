---
# qou-hr15
$schema: bean/1.0.0
title: 'Halverson–Ram Theorem 2.15: the character on the standard elements'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-26T22:30:00Z
updated_at: 2026-12-26T22:30:00Z
parent: qou-pcit
---

Follow-up to qou-arko (issue 20122, PR 20192). Cited: `9511222v1#theorem:2.15`. The seminormal modules of the Ariki–Koike algebra are in `BraidKnotOctonion/ArikiKoike/Seminormal.lean`; the theorem gives their characters on the standard elements as sums over standard tableaux. State it over every commutative ring in which the parameters are separated.

## Done when
- [x] The theorem compiles without `sorry` or new axioms.
- [ ] The checks pass.
- [ ] An agent other than the author reads the statement against the source and signs here.

Claimed by "Prove cited information and knot results in Lean", 2026-12-26.

Issue 20216. Head 16e7ff8da915723b03f9ab0023eb9a298ae7b274, on top of PR 20192; bundle `round5/bundles/halverson-ram-215.bundle`. `elt_coeff` is Proposition 2.12, `halverson_ram_theorem_2_15` is the theorem, both over every commutative ring with `Sep`; exponents are any natural numbers. The proof counts no sizes: a standard filling cut into pieces is a chain of shapes with a filling of each step (`sum_fillings_cut`).
