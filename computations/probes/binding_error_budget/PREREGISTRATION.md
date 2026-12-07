# Preregistration: term-by-term binding error budget (2026-12-05)

Question (owner): which terms carry the production binding error, and where would each be fixed?

Production model: B_pred = strong_contact_budget(share 1/2) - E_C(corpus coulomb_energy_mev) + shell (folded-Yukawa, A>=16),
placement radial, conditional on BondShareIsContactCount. Reference: AME2020 (comparison side only).

Method (all diagnostic, nothing wired, nothing enters a derivation):
1. Recompute the model per nucleus (edge part s*E_uncapped, cell part face+tet+hinge, Coulomb, shell) and check the
   sum against the committed mass-table witness B_pred_MeV.
2. Classes: light A<=20; alpha multiples (N=Z, A%4==0, 8<=A<=40); medium 20<A<60; heavy A>=60; near magic
   (min distance of Z or N to {2,8,20,28,50,82,126} <= 2); N=Z; N>Z; even-even; odd-A; odd-odd.
3. Attribution one term at a time, two ways, both labelled comparison:
   (a) switch a model term off (Coulomb, shell, cells, edge) and report the change in SSE;
   (b) leave-one-in / leave-one-out regression of the residual on six AME-side shapes
       (volume A, surface A^(2/3), asymmetry (N-Z)^2/A, Coulomb Z(Z-1)/A^(1/3), pairing, shell distance).
   Report MeV rms and share of total squared error per class.
4. Edge share: S(s) for s = 1/2 and z_D(q0); and the diagnostic least-squares s*.
Predictions registered before running: P1 the dominant global term is the missing volume/surface (strong deficit),
not Coulomb; P2 pairing is the dominant error for even-even/odd-odd subclasses in medium A; P3 the shell term
reduces total SSE only near magic numbers and adds error elsewhere; P4 alpha multiples are dominated by inter-alpha edges.
A prediction that fails is reported as failed. Scope (a): measures where the miss sits; selects no fix.
