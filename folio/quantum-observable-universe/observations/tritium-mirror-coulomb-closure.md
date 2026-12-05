**Conjecture (strong charge symmetry on the three-nucleon triangle).** On the fifteen-strand $K_3$ model of ${}^3\mathrm{H}$ and ${}^3\mathrm{He}$, the strong bond conductances are charge symmetric: $\chi_{pp} = \chi_{nn}$.

**What is proved.** The endpoint identity $Q_\beta({}^3\mathrm{H}) = Q_\beta(n) - \bigl(B({}^3\mathrm{H}) - B({}^3\mathrm{He})\bigr)$ is kinematic and holds for every binding (`qValueTritium_eq_kinematic`). Writing each binding as strong minus Coulomb, $Q_\beta({}^3\mathrm{H}) = Q_\beta(n) - \Delta E_C$ holds if and only if the strong bindings are equal (`tritium_closure_iff_strong_equal`), and on $K_3$ the conjecture gives that equality (`fifteen_strand_tritium_qbeta_reduction`). The former class `TritiumMirrorCoulombClosure` only named $\Delta E_C = E_C({}^3\mathrm{He}) - E_C({}^3\mathrm{H})$ and held by construction.

**Literature.** Of the measured 764 keV mirror difference, the Coulomb force accounts for about 650–690 keV; the rest is charge-symmetry breaking of the strong force (Okamoto–Nolen–Schiffer; Nogga et al. 2003; Miller, Opper, Stephenson 2006). So the conjecture is expected to fail at about the 10 % level of the mirror difference.

**Scoring.** The row uses the production derived Coulomb energy, not the measured mirror split; with the measured split the row only restates the neutron row (owner card 2026-12-04).

Lean: class `StrongChargeSymmetryK3` in [`NineStrandConditionalDischarge.lean`](../lean/QOU/Nuclear/NineStrandConditionalDischarge.lean); identities in [`BetaDecayConjectureAudit.lean`](../lean/QOU/Nuclear/BetaDecayConjectureAudit.lean).
