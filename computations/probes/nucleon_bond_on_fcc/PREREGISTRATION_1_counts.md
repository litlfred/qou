# The ruled bond e = q - sigma on FCC contacts, beside today's bond counts

Written 2026-12-27, before any script here ran. Exploratory. No measured value and no energy scale is used: every number is a count.

**Operator.** One nucleon per site, each an isospin doublet. S = sum over touching pairs of e, at q = 1, where e = 1 - (swap) is twice the projector on isospin 0. At q = 1 the order of the strands does not matter. At other q a rule for strands that are not neighbours is missing, so it is not tested.
**Assumed, not derived:** the energy is -g S with g > 0, and only touching pairs count. Then the ground state has the largest eigenvalue of S. One deuteron pair counts 2.
**Left out:** spin, motion to empty sites, triangle and tetrahedron terms, the Coulomb energy.

**Today's count for comparison:** the bond part only. An unlike contact counts 1 and a like contact counts w (the code's own ratio, near 0.79), for the best labelling.

## By hand, before running
- H1. Any set of neutrons gives S = 0.
- H2. A tetrahedron with isospin 0 gives 6. Every FCC contact lies in two tetrahedra and there are two per site, so in the bulk S is at most 6 per nucleon. The best labelling gives 4 per nucleon. So 4 <= S/A <= 6 in the bulk: the bond saturates.
- H3. One proton in bulk neutrons gives 16 (top of the FCC graph Laplacian), against 12 for a proton that stays put.

## Expectations to be scored
- E1. For A = 2 to 7, the best connected FCC cluster has the most contacts possible for that A.
- E2. The best state has the least isospin allowed (0 for even A, 1/2 for odd A), for the best cluster at A = 2 to 7 and for the code's site order at A = 2 to 16.
- E3. S rises more from odd to even A than from even to odd (odd-even staggering) at every step up to A = 16 in the code's site order.
- E4. With Z + N fixed at 12, S falls at every step as T rises from 0 to 6.
- E5. Today's bond count and S order the best clusters at each A = 4 to 7 the same way at the top (same best contact graph).
