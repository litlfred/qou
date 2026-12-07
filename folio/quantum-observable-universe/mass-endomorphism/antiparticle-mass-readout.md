The **:defterm[antiparticle mass readout]{#antiparticle-mass-readout}** reads a particle word $\beta$ at $q$ and its [antiparticle](#def:antiparticle) $\bar\beta$, the CP image, at $q^{-1}$:

$$
  \mathfrak m_{\mathrm{obs}}(\beta) = \mathfrak m(\beta)(q),
  \qquad
  \mathfrak m_{\mathrm{obs}}(\bar\beta) = \mathfrak m(\bar\beta)(q^{-1}),
$$

where $\mathfrak m$ is the [mass](#def:mass-identity), which is unchanged. It is the named choice :refterm[N32]{#named-choice-n32} ([named choices](#sec:introduction-named-choices)), and it is not derived. The [antiparticle](#def:antiparticle) is the CP image of its particle, the mirror word with the dual weights. The dual weights leave every weighted trace unchanged (`QOU.StandardModel.AntiparticleDualWeightTrace.trace_dual_weight`), so they cannot compensate the mirror, and the mirror acts on the mass as $q \mapsto q^{-1}$: $\mathfrak m(\bar\beta)(q) = \mathfrak m(\beta)(q^{-1})$ (`QOU.StandardModel.AntiparticleCPImageMass.massCP_eq_bar`). The rule is the premise that the value of the antiparticle is read at $q^{-1}$.

**Why.** For every three-strand word, $\mathfrak m(\bar\beta)(q) = \mathfrak m(\beta)(q^{-1})$ (`QOU.MassTheory.InvariantsBeyondMassTrace.mass3_mirror`), and on two strands for every power $\sigma_1^{w}$ (`mass2_mirror`). On the $(2,1)$ block, $\rho(\sigma)^{-1}$ at $q$ is $\rho(\sigma)$ at $q^{-1}$. The convention-D weights are invariant under $q \mapsto q^{-1}$, and crossing reversal negates the writhe. Without the rule, the positron would weigh $q^6\,\mathfrak m(e^-)$, and the antimuon and the antitau would differ from the muon and the tau by factors that are not powers of $q$. That contradicts pair creation at $2m_e$ ([chirality barrier](#rem:time-reversal-energy-barrier)). With the rule, every antiparticle has its particle's mass exactly (`antiparticle_mass_eq`). No particle value moves and $q_0$ is unchanged. The proton and $4_1$ words are their own mirrors up to conjugation, so the rule does not change them.
