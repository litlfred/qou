# Class-pair rule: spin and isospin content of a pair of SU(4) basis states (2026-12-05)

Issue #11902 (strong-volume deficit), bean qou-h1e0 / qou-brng. Blind: no measured value enters.

## Result (Derived, scope (b) for single labels; product label Open)

For two distinct basis states (s,t) and (s',t') of the SU(4) fundamental 4 = 2 (spin) x 2 (isospin), the weight of the spin-zero (antisymmetric) projection of a factor is (c01 - c10)^2 / 2, where c are the coordinates of the product vector. Lean (`QOU/Nuclear/ClassPairSpinIsospinContent.lean`, axioms propext, Classical.choice, Quot.sound only):

* `antiWeight_eq_half_of_ne`: factors in different basis states give 1/2 (a mixture of singlet and triplet).
* `antiWeight_eq_zero_of_eq`: equal factors give 0 (definite triplet).
* `no_single_factor_label`: for every pair x != y, exactly one of three kinds holds: spin-only difference (T=1 definite, spin mixed), isospin-only difference (S=1 definite, isospin mixed), or both differ (both mixed).

Consequence: a class pair is not an eigenstate of pair spin or pair isospin separately, so no single SU_q(2) label (spin alone or isospin alone) can carry the pair rule. A label has to be a pair (S,T) of SU_q(2) x SU_q(2), and even then a class pair is a mixture, not a single (S,T).

## Status
* Derived: the three-kind split and the absence of a single-factor label.
* Open: whether the product-group 6j state sum factorises into spin and isospin parts, and which mixture weights to assign (that is a Reading, not derived here).

## Tools used
SU_q(2) block eigenspaces: yes (spin/isospin factor decomposition). Duality, Dirac operator, step equations: not applicable to this finite-dimensional decomposition. Gröbner/tower/network results: none used.

No production row is changed.
