# Preregistration: no-derivative Molien count of the SM single-generation operator ring (SM-36 completeness, section 9)

Committed before the run. Scope (a). Nothing wired; no measured value is an input.

Question. For the corpus field content (Lambda^even K^5 without nu_R, one Higgs doublet), how many independent gauge-invariant Lorentz-scalar monomials with NO derivatives and NO field strengths exist at each dimension 2d <= 12? These are exact (no EOM or IBP redundancy acts on them). They cover the Warsaw classes H^6, psi^2 H^3, psi^4 and everything of lower dimension, and not X^3, X^2H^2, psi^2XH, H^4D^2, psi^2H^2D.
Predictions fixed now: 2d=2: 1; 2d=4: 1; 2d=8 Yukawa-type psi^2 H: 6; 2d=10 psi^2 H^2: 2 (Weinberg + h.c.); 2d=6: 0 (no gauge-invariant d=3 bilinear). H^6 contributes 1 and psi^2 H^3 contributes 6 to 2d=12.
Method: character of the Fock space (fermions Grassmann, Higgs bosonic) in weights of SU(3) x SU(2)_L x SL(2)_L x SL(2)_R x U(1)_Y, singlet multiplicity by the Weyl alternating sum.
Pass: the d<=5 predictions hold exactly. The d=6 psi^4 number is reported with no prediction made.

## Result (appended after the run; the predictions above stand unedited)
Output: `molien_nod.out.txt`. 2d=0: 1; 2d=2: 0; 2d=4: 1; 2d=6: 0; 2d=8: **7**; 2d=10: 2; 2d=12: 45.
**One preregistered prediction failed.** I predicted 6 at 2d=8 (the Yukawa-type psi^2 H terms). The count is 7: the extra one is (H^dagger H)^2, which I left out of the prediction. The six Yukawa-type terms are present (fermion number 2: 6) and the 2d=10 prediction (2, Weinberg and h.c.) held.
2d=12 splits as: H^6 = 1 (fermion number 0), psi^2 H^3 = 6, psi^4 = 38, of which 8 violate baryon number and 30 conserve it.
