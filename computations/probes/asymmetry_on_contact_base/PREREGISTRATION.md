# Preregistration: which part of the asymmetry energy is missing on the contact-budget base (bean qou-o16c)

Written before any residual is computed. Follows PR 12115 (contact-dependent bond budget, reading R-b, Conditional),
PR 12110 (levers), PR 12049 (charge-symmetric placement), PR 11262 (Pauli ladder), PR 12085/12087/12092
(isospin two-coupling class). Scope (a) diagnostic. Nothing is wired and nothing enters a proof.

## Literature first (recorded before the probe)
Weizsäcker/Bethe-Bacher: E_sym = a_A (N-Z)^2/A, a_A ~ 23 MeV; Wigner 1937 SU(4) supermultiplet energy: the symmetry
energy is a Casimir of SU(4) (spin-isospin) and reads a_W [T(T+1) + S(S+1) + (1/4)... ] / A in the supermultiplet
formula, with a Wigner cusp ~ |N-Z| for even-even; Franzini-Radicati 1963 for the mass formula;
Satula-Dobaczewski-Nazarewicz 1997 (Wigner energy, pn pairing); Jensen-Hansen-Jonson 1984 and Danielewicz-Lee 2009
(surface symmetry energy: a_A(A) = a_V/(1 + (a_S/a_V) A^{-1/3}) so the asymmetry coefficient is itself A dependent).
Danielewicz-Lee give 31.1 MeV volume and surface ratio ~ 2.3, so the asymmetry energy has volume and surface parts.
Literature values are context only; they are NOT inputs to any computation below (no empirical input).

## Question
On the production base S_R-b(Z,N) - C_corpus(Z,A) (radial placement, bond share 1/2, no shell term), what is the
isobar curvature in T_z = (N-Z)/2 of the model, of AME2020, and of their difference; is the missing part quadratic in
T_z (Bethe-Weizsäcker), linear in |T_z| (Wigner cusp / T(T+1)), or neither?

## Trials (5, fixed now; no others scored)
Data: AME2020 entries with A >= 16 (2542-row set of PR 12115, A >= 16), residual r = B_AME - B_model.
For each A with >= 4 isobars: exact least squares in Fractions.
* T1 curvature: model B_model(T_z) = m0 + m2 T_z^2 versus AME B_AME(T_z) = e0 + e2 T_z^2 per isobar chain;
  report median over A of m2*A, e2*A and the fraction f = m2/e2 captured. (Coulomb included, as in production;
  also S alone and -C alone.)
* T2 shape of the missing part: fit r = c0 + c1 |T_z| + c2 T_z^2 per chain; report medians of c1*A and c2*A, and which
  of the two the residual prefers by exact R^2 gain over the c2-only fit. A Wigner cusp (T(T+1) with T = |T_z|) is
  c1 = c2.
* T3 A-scaling: median c2 over A-bands (16-40, 41-90, 91-150, 151-250) tested against 1/A (bulk Bethe-Weizsäcker) and
  against 1/(A (1 + k A^{-1/3})) shape reported as diagnostic; no k is chosen by fit, k is read as a ratio only.
* T4 scale in the model's own constants: ratio of the missing curvature (c2 A) to b_pair(q0) = 2.278 MeV
  and to the two-coupling class value mu/kappa = -0.786 (PR 12092): report the ratios; no ratio is adopted.
* T5 where does the model put its own isospin dependence: decompose m2 into the edge-weight part (pn edges b_pair
  against like-pair edges b_like) and the cell part (faces/tets/hinges) and the Coulomb part, at the exact level.

## Predictions (before running)
* The model captures roughly half the AME curvature (binding-error anatomy, 2026-12-04: "half of a_A missing").
* The missing part is mostly c2 (quadratic) with a smaller |T_z| piece; its A dependence is closer to 1/A than constant.
* No corpus constant fixes the scale (T4 will return ratios, not a derivation); conditional on a Casimir derivation of
  the two-coupling class (g, PR 12092) stays not derivable.

A negative or partial result is reported as scope (a). Exact arithmetic (Fraction / mpmath), no float64.
