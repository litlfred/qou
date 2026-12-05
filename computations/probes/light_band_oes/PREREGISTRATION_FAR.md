# Addendum 2026-12-05 (written before `far_curvature_probe.py` ran): why the model's smooth curvature vanishes far from N=Z

Context. D19 (`PREREGISTRATION_ZN.md`): model signature near |N-Z|<=2 is 2.7-3.3 MeV, far is 0.04;
AME far is 0.59 (N), 1.47 (Z). Question: why is the model's second difference along N (and Z) ~0 far from N=Z?

Literature first. Odd-even mass staggering filters (Bender et al. EPJA 8 (2000) 59; Satula et al.
PRL 81 (1998) 3599) assume the smooth part has negligible second difference; the liquid-drop symmetry
term a_sym (N-Z)^2/A has second difference 2 a_sym/A per direction, so a smooth model with a
quadratic symmetry term has a far-from-N=Z signature of 2 a_sym/A (~1.3 MeV at A=36 for the SEMF
a_sym = 23.7, comparison value only, not used in any model arm).

Hypothesis (mechanism, to be tested, not fitted). The production strong part is an FCC cluster bond
count; adding a neutron beyond the proton sublattice adds a fixed number of bonds, so B is piecewise
linear in N far from N=Z and curvature appears only at sublattice-filling kinks near N=Z.

Arms (no fit): D18 nuclide set, A 17-56, centres with all three neighbours; model strong part only
(B_pred + E_C) along N and along Z; d2 = B(x-1)+B(x+1)-2B(x) per centre; groups near |N-Z|<=2, far >2.

Predictions.
- P36. In the far group, at least 60 % of centres have |d2_model| < 0.1 MeV along N.
- P37. In the far group the AME mean of -d2 (average of N and Z directions) lies within [0.5, 1.5]
  times the mean over centres of 2*23.7/A (comparison boundary only).
- P38. The std of d2_model in the near group exceeds 3 times that in the far group (kinks live near N=Z).
If P36 holds the vanishing is a linearity of the bond count, not noise; if it fails the cause is not
bond-count linearity. Scope-(a); nothing wired.
