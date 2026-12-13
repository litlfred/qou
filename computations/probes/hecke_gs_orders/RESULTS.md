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

## Graded Tor vs Anick chains (tor.py; preregistration addendum in PREREG.md)
Tor^{N_n}_{i}(k,k), N_n = nilCoxeter algebra = word-length gr of H_n(q), exact mod 32003, normalized bar complex.
- N_3: Tor_1=2, Tor_2=3, Tor_3=4, Tor_4=5 (bidegrees (1,1):2, (2,2):2, (2,3):1, (3,3):2, (3,4):2, (4,4):2, (4,5):2, (4,6):1). Anick chain counts (deg<=9) in both orders: 2,3,5,9.
- N_4 (internal degree <=8): Tor_1=3, Tor_2=6, Tor_3=10 (the 3 generators, and 6 = 3 squares + 2 braid + 1 commutation relation). Anick counts per order, chains 1,2,3: orders with 7 leading monomials: 3,7,18; with 8: 3,8,24..26.
Reading: Q1 confirmed (Anick >= Tor, every order). Q3 confirmed (Tor is order independent, Anick counts are not). Q2 fails in the interesting way: for N_4 NO order reaches Tor_2=6 (minimum is 7), so the minimum over these orders of the Anick count is not the Tor degree. Gap is already at the 2-chains: one superfluous leading monomial in every order. Caveats: my Anick chain enumerator is my own implementation of the standard definition, not cross-checked (3-chain counts especially); internal degree capped at 8; n=5 not run; gr A is not H_n(q) (at generic q, Tor_{>0}(H_n)=0). So the faithful statement is: Tor of the filtered-graded object is an order-free invariant and is the candidate "level"; Gröbner leading monomials only bound it.

## Addendum 3 result (iadic.py; exact mod 32003; run after the prereg addendum was committed)

a_k = rank of the ħ^k-coefficients of all length-k products of (A_ij − 1) in the regular representation
of H_n(e^ħ):

* n = 3 (k ≤ 6): 1, 3, 3, 3, 3, 3, 3
* n = 4 (k ≤ 5): 1, 6, 12, 12, 12, 12

Neither equals the Coxeter-length series (1,2,2,1 / 1,3,5,6,5,3,1). The I-adic graded image stabilises at
a constant (3, then 12): it is the (t_ij)-algebra acting on the regular representation, it does not
terminate with length, and it has the wrong shape for a length filtration. Negative as a match
(scope (a): the I-adic image, as measured here, is not the NF-length filtration of any GS order).
Caveats: left-multiplication regular representation only; a_k counts length-k products, not the full
ħ-valuation filtration of the image algebra; rank mod p; K ≤ 6 (n = 3), 5 (n = 4).

## Addendum 4 result (frows.py): Frobenius-positivity rows are order-independent, n=3,4
All rankings of the generators: NF kept = n! words, every image a single T_w, depths = Coxeter lengths, sorted Gram identical. See audit 15.5. Caveats: q=2 only; deglex-by-ranking only; n<=4.
## Addendum 5 result (tor.py 5 2 4): Tor_{1,1}=4, Tor_{2,2}=7, Tor_{2,3}=3 (total Tor_2=10), as predicted.
