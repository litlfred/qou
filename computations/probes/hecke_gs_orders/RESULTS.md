# Results (probe.py, exact Fractions; outputs out3/out4/out5.txt). Scope (a).

Cap D: n=3: 8, n=4: 9, n=5: 11. Every order reached n! normal words (6, 24, 120) with Hilbert series by length equal to the Coxeter-length series (1,2,2,1 / 1,3,5,6,5,3,1 / 1,4,9,15,20,22,20,15,9,4,1). So the cap was large enough in every run.

| n | orders | #minimal leading monomials | intersection over orders | union |
|---|---|---|---|---|
| 3 | 2 | 3 (both) | {11,22} | 4 |
| 4 | 6 | 7 (2 orders) or 8 (4 orders) | {11,22,33} | 17 |
| 5 | 24 | 13..20 (13:1, 14:1, 16:7, 17:1, 18:1, 20:1 orders, h=3) | {11,22,33,44} | 62 |

h=3 and h=5 gave identical leading sets for n=3,4 (n=5 only h=3 run).

Preregistration check: P1 confirmed. P2 confirmed (all orders). P3 confirmed: leading sets differ and the count is not constant for n>=4; the order-independent part is exactly the squares σ_i^2, which are the Hecke relation itself. P4 confirmed: Hilbert series order-independent, equal to the Coxeter-length series. P5 not computed; argued: H_n(q) generic is semisimple, k projective, Tor_i=0 for i>0, while Anick 2-chains equal the minimal leading monomials (3,7-8,13-20 > 0), so the Anick bound is strict for every order tested (ungraded Tor only).

Reading: the fan intersection of leading sets is just the relation-level data (squares); the braid-relation content is order-dependent. A fan-intersection "level" is thus trivial on these tested orders; a non-trivial invariant would have to be Hilbert-series-type or a different aggregate. Not tested: non-deglex orders, true Gröbner fan, roots of unity, symbolic h.
