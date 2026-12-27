---
# qou-tjcj
$schema: bean/1.0.0
title: "The coloured Jones polynomial of the closed torus braid equals the Rosso-Jones and Morton sum, for every torus knot and colour; polynomial growth at roots of unity"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T17:55:00Z
updated_at: 2026-12-27T17:55:00Z
---

`MathlibExt.TorusJones.torusJones` is defined by the formula of Rosso-Jones and Morton; the pages cite the identification with the coloured Jones polynomial (`prop:b1-torus-knot-rows-theorem` item 3, `prop:habiro-trefoil-cyclotomic-expansion`).

Route: (1) the double braiding on a highest weight vector of weight c in V_a ⊗ V_b is s^(C(c)-C(a)-C(b)), C(x) = x(x+2); (2) so the full twist is a scalar on the highest weight vectors of V_d^(⊗p); (3) the p-th power of the operator of the torus braid is scalar there, so its trace is a constant times a power of s, and the constant is read off at s = 1, where the braiding is the flip; (4) sum over weights; (5) values at roots of unity by `Good.torusJones_root`.

## Done when
- [x] Lean: the identity, for every coprime (p, t) and every colour.
- [x] Lean: at most polynomial growth of the Kashaev invariant of a torus knot.
- [x] Pages (issue #20960).
- [ ] Second reading; owner card; merged.

2026-12-27: `coloured_jones_torus_knots`, `torus_knot_kashaev` compiled, standard axioms; `b1_torus_knot_rows` no longer assumes the growth. Head 1230f3a3d210 on claude/project-thread-g0novz.
