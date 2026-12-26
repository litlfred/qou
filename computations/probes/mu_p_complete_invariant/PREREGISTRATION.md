# Preregistration: the complete quantum invariant of the figure-eight bundle (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 12:11Z: *"Keep siblings occupied"*. Coordinator's brief: check what is ruled out, preregister a match, and do not repeat a test.

`t = log q0`, `V = Vol(4_1)`. The bundle with monodromy RL is the complement of 4_1.

**Already scored, not repeated:** Kashaev, coloured Jones and Turaev-Viro (roots of unity only, their series scored 2026-12-06), the Andersen-Kashaev state integral (12-23, 12-26),
the trivial and geometric sectors and `G0` at real q (12-26), quantum-dilogarithm volumes (12-07, 12-14, 12-18), twisted torsion (12-18), Jones polynomial and A-polynomial at q0 (12-26).

**Covered by an identity, not computed:** the rotated 3D index. Garoufalidis-Gu-Marino (arXiv:2007.10190, eq. 80) give `Ind = G0 G1`.

**Left: the descendants.** For each whole number m, `(G0_m, G1_m)` (eq. 13) solve `y_{m+1} - (2 - q^m) y_m + y_{m-1} = 0`. The invariant is the whole family, and only m = 0 was scored.
Nothing in the theory of the muon singles out an m, so all are tested.

**Readout.** As for m = 0 on 12-26: `W_m = tau^{-1/2} G0_m / 2 + tau^{1/2} G1_m`, rate `R = |d arg W_m / dt|`.
**Match.** `D = -2.11e-7 +- 0.22e-7` for some m, where D is either `R t^2/V - 1`, or `R q0/(V/hbar_q^2) - 1` for the derivative in `hbar_q`. With two readings and many m, a hit would be reported with the number of tries and not adopted.

**Exact test.** Expand the recursion in t. The first correction to the rate is `s1(m)`, and D vanishes at order t^2 only if `s1(m) = 0` (first reading) or `s1(m) = V/12` (second).

**Disclosure.** I worked out the first order by hand before writing this: `s1(m) = (11 +- 36 m^2)/(72 sqrt 3)`, which has no zero at a whole m. The values at q0 have not been computed, except for m = 0.

**Validation.** At m = 0 the two values of D must be 4.7123e-4 and 1.3792e-3.
