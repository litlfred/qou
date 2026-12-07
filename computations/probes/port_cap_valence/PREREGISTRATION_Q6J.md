# Preregistration: q-6j cell weight vs production rho (2026-12-05) — NOT YET RUN
Written before any q-6j value is computed. Scope (a), exact `Fraction` arithmetic at the proton-pin q (rational), no float64,
no AME. Follows the face-port work (PREREGISTRATION_FACE_PORTS.md).
Question: is production's cell ladder w_tet/w_face = w_face/w_edge = rho, rho^2 = [2][3]/[4], the unitary U_q(sl2) tetrahedron weight?
Declared family (fixed now): all colourings of the six tetrahedron edges by spin in {1/2, 1} (Kauffman–Lins colours 1, 2) with every
vertex triple admissible (sum even, triangle inequality). Count them first and report the count N before computing.
Statistic for each admissible colouring c: T(c) = Tet(c)^2 / (theta_1 theta_2 theta_3 theta_4) (unitary normalisation, the squared
6j symbol), Tet and theta in the KL bracket, Fraction values since all Delta are rational in rational q.
Comparisons declared: T(c) = rho^2 exactly, for each of the N colourings (equality at the rational q; also report |T/rho^2 - 1| for the closest).
Predictions: P1 no colouring gives exact equality (rho^2 involves [4] in a denominator that a squared 6j need not produce);
P2 the all-1 colouring is the unique one with every vertex triple of 'three equal spins'; P3 N is reported before any T.
Classification: a match would be scope (a) evidence about the cell weight, not a derivation of rho; no match is a scope (a) negative
for the identification with the spin-{1/2,1} family only (the family is not exhaustive: higher spins and colour labels are untested).
