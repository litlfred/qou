# Pre-registration: a spin that acts independently of isospin

Written 2026-12-27, before any number of this test was computed. litlfred: "work it like with the photon isospin work".
No measured value is used. Setting: q a unit; V the rank-two module read as isospin, crossing sigma with eigenvalues q, -1/q; W colour,
rank three, with a volume form (N34); a quark strand is W (x) V.

## A. Backwards: what the three needs force

Let each strand carry one extra factor S of rank k on which isospin acts trivially.

* **A1 (nucleon).** Colour singlet and strand exclusion leave a symmetric part of (V (x) S)^3. For k = 1, 2, 3 list its isospins. Need: isospin 1/2 occurs.
* **A2 (level size).** Number M of states of the isospin 1/2 triple for each kind of nucleon. Need for closures and the odd-odd count: M = 2.
* **A3 (q not 1).** Which crossings on S, with sigma on V, leave a non-zero part fixed by both exchanges? Classes tested: trivial, sigma, inverse of sigma.
* **A4 (one per particle).** Can one factor for the whole particle do it?
* **A5 (nuclei).** With the S found, which (isospin, spin) occur for 2, 3, 4, 5 nucleons in one level, at q = 1 and for the q-relations at random q modulo a prime?

Expected: A1 fails for k = 1 and holds for k >= 2 (sure). A2: only k = 2 (90 %). A3: only the inverse (90 %, from NucleonBraidStatistics.lean). A4: no (90 %).
A5: 2 nucleons give (0,1) and (1,0), 4 give (0,0) only, 5 none (85 %).

## B. Forwards: does the framework already hold such an S?

Candidates, each one tested against A1 to A4: (1) the spinor strand; (2) the colour sheets; (3) right translations of one aether factor for the whole particle;
(4) the second leg of the frame coaction of each strand, V (x) V* -> A, which the paper already has as the matrix-coefficient map (`coeff`,
T0FrameMatrixCoefficients.lean), with right translations acting on V*.

For (4), three exact checks:
* B1. Right translations commute with left ones (isospin) and act on V* as spin 1/2, with -1 in the centre acting as -1.
* B2. The product of A, which is given, imposes on a pair of strands the exchange "sigma on V, inverse on V*". If it imposes the same direction on both, (4) fails A3.
* B3. The degree-three part of the algebra is (3/2, 3/2) + (1/2, 1/2) and nothing else.

Expected: B1 to B3 hold (80 %).

## C. Does the spin close the three gaps?

For each of shell closures, binding of the lightest nuclei and the proton-neutron pull: put the S found into the paper's energy operator and
see whether the wanted statement follows. Expected: none closes by spin alone (75 %), since the operator reads isospin only.

A negative result for any item is reported as such. Every added statement is listed.
