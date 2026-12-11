**Definition (formerly conjecture C1).** The :defterm[β-decay functional]{#decay-functional} $\varepsilon(M_p, M_n)$ of a proton element $M_p$ acting on the proton weight space and a neutron element $M_n$ acting on the neutron weight space is the difference of the two $T^3$ components of the $U_q(\mathfrak{sl}_2)$ quantum trace normalised by $[2]^3$:
$$\varepsilon(M_p, M_n) = \varepsilon_n(M_n) - \varepsilon_p(M_p),\qquad \varepsilon_p(M) = \frac{q\,\mathrm{tr}\,M}{[2]^3},\quad \varepsilon_n(M) = \frac{q^{-1}\mathrm{tr}\,M}{[2]^3}.$$

The normalisation is proved: the trace over the whole space is the convention-D Markov trace. The Lean class `DecayFunctionalIsWeightTrace` is satisfied by this functional by construction (`decayFunctionalIsWeightTrace_of_def`), so it is a definition, not a hypothesis.

**Reading as a mass difference (N33).** The functional is the [sector mass](#def:sector-labelled-mass) of the neutron sector $udd$ minus that of the proton sector $uud$: the $u/d$ refinement of the [labelled mass](#def:labelled-mass-trace), whose four sectors sum to the [mass](#def:mass-identity). This is named choice N33 (owner, 2026-12-04), and with it the class `DecayFunctionalIsWeightTrace` is a theorem about the sector masses (`sectorDecay_isWeightTrace`). The scored rows take $|\varepsilon|$ times the mass unit as $m_n - m_p$, so $Q_\beta$ is that minus $m_e$ (reading R2, owner 2026-12-07; [C3](#conj:decay-energy-scale)); the sign, which is the orientation of the doublet, is not adopted.

**What stays open.** Under reading R2 the $Q$-value needs no vertex amplitude. A weak β-decay amplitude built from a vertex governs the decay rate; deriving it, independently of the trace, is open.

Lean: `weightTraceFunctional` in [`BetaDecayConjectureAudit.lean`](../lean/QOU/Nuclear/BetaDecayConjectureAudit.lean); class `DecayFunctionalIsWeightTrace` in [`DecayConjectures.lean`](../lean/QOU/Nuclear/DecayConjectures.lean).
