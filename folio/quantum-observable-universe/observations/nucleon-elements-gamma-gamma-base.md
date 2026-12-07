**Selection (formerly conjecture C2).** The :defterm[proton and neutron elements]{#nucleon-decay-elements} on which the [β-decay functional](#def:decay-functional-weight-trace) is evaluated are chosen to be the two-photon base $V^3$ on their weight spaces.

With this selection the functional takes the proved closed form $f(q) = (q^2-1)P(q)/(q^4(q^2+1)^3)$ (`decayFunctional_eq_fV3`). Selecting $V^3$ on the Hoefsmit representation of $H_3$ is proved for $V^k$ with $k \le 10$; the selection on the weight-space matrices is a choice, and the Lean class `NucleonElementsAreGammaGammaBase` is satisfied by it by construction (`nucleonElementsAreGammaGammaBase_of_def`).

Lean: [`BetaDecayConjectureAudit.lean`](../lean/QOU/Nuclear/BetaDecayConjectureAudit.lean); class in [`DecayConjectures.lean`](../lean/QOU/Nuclear/DecayConjectures.lean).
