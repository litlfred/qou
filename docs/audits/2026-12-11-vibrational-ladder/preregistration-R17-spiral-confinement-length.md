# Preregistration R17: bond length from the q-spiral and the Grobner-Shirshov confinement count
Written Dec 11 ~20:20Z after Carl 20:13Z "bond length -- use q-spiral ... GB confinement level gives a scalar
factor maybe" and 20:14Z "or spolys". Written BEFORE the count below is computed.

Word (fixed now): the H2 molecular braid in H4(q), strands [p1, e1, p2, e2], as the product of its six pair
crossings in the order of the corpus table (h2-molecular-braid-table-data):
  w = s0 . s1 . s2 . (s0 s1) . (s1 s2) . (s0 s1 s2), length 10.
Count (fixed now): GS basis of H4(q): s_i^2 -> h s_i + 1, s_{i+1} s_i s_{i+1} -> s_i s_{i+1} s_i, far commutation.
The number of quadratic (S-polynomial s_i^2) reductions on the leading branch is order-independent:
  L(w) = len(w) - len(Dem(w)), Dem = Demazure (0-Hecke) product. Also reported: the number of quadratic
reductions over ALL branches of the full normal-form expansion (information).
Readings (all reported, none chosen by miss):
  (a) q-spiral, ratio q0 per quadratic reduction: r_e/a0 = q0^L.
  (b) covalent-channel ratio (rem:h2-bond-length-interpretation, "q^2 determines the effective bond length"):
      r_e/a0 = q0^2, L-free.
  (c) Brocard q-spiral (FacetBrocardSpiral, cot omega = sqrt(q+1+1/q)): radius ratio per spiral angle theta is
      exp(theta cot omega); one facet angle per reduction is not defined in the corpus, so (c) is recorded as
      NOT DEFINABLE without a new choice (no number computed).
Observables, pass < 10 %: (i) r_e/a0 for H2 (obs 1.4011). Information: Delta = k r_e^2/(2 D) with Wang k and QOU
depth (R15 ingredients, only r_e replaced), compared to 1.994.
Disclosure: q0 = 1.10998 and r_e = 1.401 a0 are known to me, so for any integer L I can see the miss of (a) at once
(q0^3 = 1.368, q0^4 = 1.518). I also noticed, before computing, that len(w) = 10 and len(Dem) <= 6 force L >= 4.
(b) gives 1.232 (known before writing). Treat (i) as heavily contaminated; reading (a)'s exponent rule
(one factor q0 per quadratic reduction) is fixed here and will not be changed after the count.
