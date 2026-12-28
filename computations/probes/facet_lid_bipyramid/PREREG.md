# Preregistration: facet lids (cap above, cup below) as an electrical bipyramid

Written 2026-12-28 before the probe first ran. Owner question (thread "Derive facet cap and cup
from vacuum ring"): cap and cup are lids above and below a facet of Bring's surface; the solid
between them is cut into tetrahedra that share the facet centre; the electrical network extends
into that volume.

Exact arithmetic only (sympy, symbols `q`, `r`, `s`, `a`); no float, no measured input.

## Network

Facet: an n-gon with corners `v_0..v_{n-1}` and centre `c`. Upper apex `t` (cap), lower apex `b`
(cup). Tetrahedra `(c, v_i, v_{i+1}, t)` and `(c, v_i, v_{i+1}, b)`: 2n tetrahedra, all sharing `c`.
Conductances: rim `v_i v_{i+1}` = r, `c v_i` = s, every edge to `t` = q, every edge to `b` = q^{-1}
(the chiral / anti-chiral spoke assignment of `prop:high-energy-impact-folding-rebound` item 5).
Write `delta = q + q^{-1}`, the loop value of the fundamental strand in the vacuum ring.

Variant N (no centre): tetrahedra `(t, b, v_i, v_{i+1})` around a direct axis edge `t b` of
conductance `a`.

## Predictions

* P1. `C_eff(t, b) = (n + 1)/delta`, for every r, s.
* P2. Variant N: `C_eff(t, b) = n/delta + a`. P1 and P2 agree iff `a = 1/delta`.
* P3. With `t` at 1 and `b` at 0, every equatorial vertex (corners and centre) sits at `q/delta`,
  and every rim and centre edge carries zero current.
* P4. Kron reduction of `t` and `b` adds to every pair of equatorial vertices the conductance
  `delta/(n + 1)` (bar-invariant: it lies in the vacuum ring `Z[delta]` after clearing `n + 1`).
* P5. One path cap -> corner -> cup has resistance `q^{-1} + q = delta`.
* P6. Bring's surface (24 pentagons, 30 vertices, from the S5 dart model of
  `QOU.BringRegularMap`), each pentagon with its own centre, all upper apices joined to one node T
  and all lower apices to one node B: `C_eff(T, B) = (24*5 + 24)/delta = 144/delta`, and
  24*5 = 120 = |S5| corner incidences.

A failure of any line is reported as a failure, not re-worded.
