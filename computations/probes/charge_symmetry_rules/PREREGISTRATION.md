# Preregistration: p-n invariant placement rules for the strong binding term (qou-1pig, qou-o16c, qou-r6r0)

Written before the run. Follow-up to ../charge_symmetry_strong (P1 failed: 9/12 mirror pairs differ > 2 %).

Literature first: charge symmetry of the NN force to a few percent (Nolen-Schiffer 1969; Auerbach, Phys. Rep. 98, 1983).
So the strong part S must satisfy S(Z,N) = S(N,Z). This is a structural requirement, not a fit.

Rules (all fixed here, none selected by accuracy):
- R0 production: S(Z,N) with protons on p_pref first.
- R1 minority-first: S_min(Z,N) = S(min(Z,N), max(Z,N)); depends only on the unordered pair.
- R2 mirror average: S_avg(Z,N) = (S(Z,N) + S(N,Z)) / 2, the Z2 group average.
Both R1 and R2 are exactly charge symmetric by construction. They are two different symmetric rules; the derivation does not choose between them.

Predictions.
P1: R1 and R2 give zero mirror difference (sanity, exact).
P2: over all AME2020 nuclei 5 <= A <= 60 with Z,N >= 1, mean |rel err| (corpus lattice Coulomb column coul_cas) of R1 and R2 differ from R0 by less than 1 point (symmetrising removes a convention, it is not a new binding mechanism).
P3: the sign of the R2 - R0 change is mass-dependent (helps N>Z, hurts N<Z or the reverse), i.e. R0's error has a Z-N odd component.
Scope (a): diagnostic of the evaluator. Nothing wired. AME2020 is the comparison boundary only. mpmath 50 dps, proton pin.

Amendment (after the run, same day): the first run used the evaluator's lattice Coulomb column; production uses corpus coulomb_energy_mev. The run was repeated with `COULOMB=corpus` and both are reported. Rules and predictions unchanged.
