# The T = 0 pn pair in odd-odd N = Z nuclei: measured falls with A, production carries a cell cusp instead (2026-12-19)

Bean qou-8d6i, open item "T = 0 pn pair term". Scope (a), diagnostic; nothing wired, no measured value in any derived
statement. Preregistration, probe and outcome: `computations/probes/np_pair_double_difference/`. Lean:
`QOU/Nuclear/NpPairDoubleDifference.lean`.

## Literature
Zhang-Casten-Brenner 1989 (pn interaction as a binding double difference); Jänecke 1965 and Satuła et al. 1997 (Wigner
energy, falling roughly as 1/A); Frauendorf-Macchiavelli 2014 (T = 0 versus T = 1 pn pairing). None held in `library/`;
cited, not used in any computation. Corpus: conj:t1-interface-pairing, prop:isospin-singlet-binds-more, PR 16029.

## Derived (Lean, sorry-free)
On odd-odd N = Z nuclei the double difference D = B(Z,Z) − B(Z−1,Z) − B(Z,Z−1) + B(Z−1,Z−1) cancels the like-pair count and
any affine function of A (`likePairs_double_difference`, `massTerm_double_difference`, `affine_second_difference`).

## Measured
D_AME falls from 6.77 MeV at A = 10 to 2.18 MeV at A = 58 (6.40 at ⁶Li). Production's D runs from −15.8 to +24.1 MeV, set
by the face, tetrahedron and hinge cells. The constant singlet reading P0 = 6.29 MeV matches the AME − production gap at none
of 13 nuclei. Post hoc, it lies within 1 MeV of D_AME itself at A = 6, 10 and 14 only.

## Verdict
The corpus has no stable T = 0 pn pair term. Production's odd-odd double difference is the mixed-cell cusp, and its sign
changes from one odd-odd nucleus to the next. The singlet reading P0 is A-independent while the measured term falls with
A, so it can match at the light end only. Two things stay open: a derived A-dependence for the pair term, and a base whose
cell counts do not jump between neighbours.
