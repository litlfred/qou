The :defterm[β-decay functional]{#decay-functional} $\varepsilon(M_p, M_n)$ of a proton element $M_p$ acting on the proton weight space and a neutron element $M_n$ acting on the neutron weight space is the difference of the two $T^3$ components of the $U_q(\mathfrak{sl}_2)$ quantum trace normalised by $[2]^3$:
$$\varepsilon(M_p, M_n) = \varepsilon_n(M_n) - \varepsilon_p(M_p),\qquad \varepsilon_p(M) = \frac{q^{-1}\,\mathrm{tr}\,M}{[2]^3},\quad \varepsilon_n(M) = \frac{q\,\mathrm{tr}\,M}{[2]^3}.$$

Here the down quark is on the line $K = q$, as in the [sector mass](#def:sector-labelled-mass), so $K^{\otimes 3}$ is $q^{-1}$ on the proton weight space and $q$ on the neutron weight space.

The normalisation is proved: the trace over the whole space is the two-row Markov trace ($z = q^3/(q^2+1)$). That this functional is the weight-space trace holds by construction, so it is a definition, not a hypothesis.

**Reading as a mass difference (N33).** The functional is the [sector mass](#def:sector-labelled-mass) of the neutron sector $udd$ minus that of the proton sector $uud$: the $u/d$ refinement of the [labelled mass](#def:labelled-mass-trace), whose four sectors sum to the [mass](#meqou-geometry-and-mass:def:mass-identity). This is named choice N33, and with it the weight-trace property is a theorem about the sector masses. The scored rows take $|\varepsilon|$ times the mass unit as $m_n - m_p$, so $Q_\beta$ is that minus $m_e$ (reading R2, which is conjectural); the sign of $\varepsilon$ is fixed by the label of the two quark lines, and the scored rows use only $|\varepsilon|$.

**What stays open.** Under reading R2 the $Q$-value needs no vertex amplitude. A weak β-decay amplitude built from a vertex governs the decay rate; deriving it, independently of the trace, is open.

Formal statements: [the weight-trace functional](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean) and [the weight-trace property](../../quantum-observable-universe/lean/QOU/Nuclear/DecayConjectures.lean). The second is stated with the two labels exchanged. The exchange reverses the sign of the functional and exchanges its two arguments.
