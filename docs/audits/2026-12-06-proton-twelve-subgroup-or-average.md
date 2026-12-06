# Is the 12 in m_p = 2 m_mu F_Bor - 12 m_e a subgroup order or a vertex average?

**Date:** 2026-12-06 · Scope (a): probe only. Nothing wired, nothing Derived, no Conditional row. Probe: `computations/probes/proton_twelve_subgroup/`.
Process note: the candidate lists are fixed in the probe source; this document was written after the first run, so it is a record, not a preregistration. The `rgb_twelve_test` audit (2026-12-06) is the preregistered predecessor.

## Literature first
Held library (neutron thread's survey): arxiv-0903.0246v1 (divided powers), arxiv-1712.08953v1 (oriented skein), arxiv-q-alg-9707006v1 (Drinfeld twist su(2)), 18 Hopf-algebra documents; nothing held on KMS/Gibbs states, twisted traces, Radford, distribution algebras. Web search (titles only, NOT read, none ingested; arxiv.org is blocked): see "Reading list" below.

## Question and hypotheses
H-sub: 12 is the order of a finite symmetry group at the vertex, invariant on the attached electrons (stabiliser/centraliser reading). H-avg: 12 is a Gibbs-weighted average over vertex states, weights p+ = q/[2], p- = 1/(q[2]).

## Findings
**Part A (exact integers).** B3 -> SL2(Z/n), s0 -> [[1,1],[0,1]], s1 -> [[1,0],[-1,1]]; beta_Bor = (s0 s1^-1)^3, electron e = s0 s1 s0.
| n | image order | order-12 subgroups | inside C(e) | contain beta_Bor |
|---|---|---|---|---|
| 2 | 6 (S3) | 0 | 0 | 0 |
| 3 | 24 (SL2(3), has no order-12 subgroup) | 0 | 0 | 0 |
| 4 | 48 | 5 | 0 | 5 (beta_Bor is trivial here) |
| 6 | 144 | 19 | 0 | 1 |
|C(e)| is 2, 4, 8, 8, so no order-12 subgroup can centralise the electron image in any of these quotients. A4/Z12-type order-12 subgroups do occur in the n=4 and n=6 quotients, but these quotients are chosen by hand, not by the corpus, so their existence is not evidence.
Reading "12 = 2 x 6" (two nucleon vertices, six attachments each): 6 is also the crossing count of beta_Bor, |S3| and the order of the n=2 image; the integer has no unique group reading (same non-uniqueness as the RGB audit).

**Part B (q-dependence), mpmath 60 dps.** X(q) = (2 m_mu F_Bor - m_p)/m_e: X(q_p) = 12 exactly, X(q_mu) = 11.9995522354199 (the mu-p tension). Between the pins dq = 1.289e-8, so any candidate C(q) that replaces the 12 and is tested at q_mu would need slope dC/dq = -34733.7 (and C(q_p)=12). Gibbs-weight candidates have slope of order 1 (0 to 11) and, apart from the identically-normalised 12(p+ + p-) = 12, miss 12 at q_p by 1.2 to 10.8. So an average with q-dependent weights is excluded in kind: it either is the constant 12 (normalised, no information) or breaks the exact proton-pin round trip by O(h). Scope (a): this tests the listed forms only; it does not exclude a q-dependent average that is itself a fit of the pin.

## Verdict
Null for both readings as derivations. H-avg: cannot supply the 4.5e-4 and, if q-independent, reduces to the integer. H-sub: the integer 12 is compatible with finite-group orders but no electron-centralising order-12 subgroup exists in the tested quotients; no group is selected. The 12 stays a labelled fit (exact-fit constant 11.99955223542 at q_mu). Untested: centraliser of e in B3 or in the Hecke algebra at generic q (infinite; the question becomes a different one: which finite subgroup of the centraliser acts), characters of Dist(G)-type divided-power modules, words averaging (needs qou-ales).

## Reading list (titles from search, unread; user upload needed if wanted)
Etingof-Nikshych-Ostrik/Ostrik on pivotal fusion categories: arXiv 1904.02226 (conjugacy classes and centralizers for pivotal fusion categories); 1504.01178 (monoidal center and character algebra); 1605.04448 (non-semisimple Verlinde, pseudo-trace); 2209.12530 (Frobenius divisibility, premodular); 2005.08342 (Hopf structure of Lusztig divided-power algebras); 1406.0865 (divided powers context); math/0101048 (quantum invariant measures, Haar/averaging on quantum groups); 2304.00850 (centralisers and Hecke algebras, knots). arxiv.org blocked here: these need to be uploaded or fetched by the user.
