# Preregistration: can the strand tube radius r_s plus the contact-ball class fix the wall R_N? (bean qou-mbfv)
Committed before code. Scope (a), probe only, nothing wired, nothing Derived. Follows PR 12349. The n-p EM band and the proton radius are comparison columns only.

## Literature first
Corpus: NucleonContactGeometry.lean and audit 2026-12-03-np-em-nucleon-cell-and-strand-size: contact ball R_N^3 = eta R_cell^3, three equal strand balls touching each other and the nucleon sphere give r_s = (2 sqrt3 - 3) R_N; the hypothesis NucleonContactBall has no instance. Literature: the Gasser-Leutwyler / BMW / Walker-Loud EM neutron-proton splitting band (-0.58 to -1.30 MeV, as recorded in that audit); sphere packing (three circles in a circle, Graham et al.; Bezdek-Reid contact numbers): purely metric, degree-one homogeneous in lengths. Held papers: none derives a nucleon or strand radius from the pion length (audit 2026-12-05 coulomb-bond literature review).

## Question
Does the contact geometry (contact ball + three-in-one) together with a corpus dynamical length (the strand-pair bond range a = lambda-bar/2, single-strand Yukawa range lambda-bar) fix R_N, hence d = 2 R_N, in units of lambda-bar_pi?

## Predictions (fixed now)
- S1 (exact): every relation of the contact class (contact_ball_cube, packing_two_forms, three_in_one, three_in_one_radius) is homogeneous of degree one in lengths, so the class alone fixes NO ratio R_N/lambda-bar; r_s/R_N = 2 sqrt3 - 3 exactly (Fractions with s=sqrt3 symbolic check R = r(1 + 2/sqrt3)).
- S2: a dynamical link is a premise: the implied d for r_s in {a/2, lambda/3, a, lambda/(2 sqrt2), ...} is tabulated; at most one of 8 candidate links lands within 3 % of 3/2 (any hit is a selection hazard).
- S3: d = 3/2 needs r_s = (3/4)(2 sqrt3 - 3) = 0.3481 lambda-bar, not a corpus integer or q-number combination p/r*q0^a (a in -4..4, p,r <= 6) within 0.5 %.
- S4 (comparison only): with the n-p EM energy -(11/30) alpha hbar c / r_s the literature band maps to an r_s window; d = 3/2 lies inside that window, but so does a factor-2.2 range of d (the window is wide: not selective).

## Disposition
Expected: R_N is not fixed; the contact class transfers the one datum from R_N to r_s (scale-homogeneity), and the n-p EM band is too wide to select. Report the datum as the single ratio (strand tube radius in pion units).
