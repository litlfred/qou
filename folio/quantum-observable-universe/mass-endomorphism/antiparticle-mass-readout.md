The **:defterm[antiparticle mass readout]{#antiparticle-mass-readout}** reads a particle word $\beta$ at $q$ and its [antiparticle](#def:antiparticle) $\bar\beta$, every crossing reversed, at $q^{-1}$:

$$
  \mathfrak m_{\mathrm{obs}}(\beta) = \mathfrak m(\beta)(q),
  \qquad
  \mathfrak m_{\mathrm{obs}}(\bar\beta) = \mathfrak m(\bar\beta)(q^{-1}),
$$

where $\mathfrak m$ is the [mass](#def:mass-identity), which is unchanged. It was named choice N32; under Route A it is derived ([named choices](#sec:introduction-named-choices), owner choice 2026-12-07): the [antiparticle](#def:antiparticle) is the same word with the dual weights, and dual weights leave every weighted and sector trace unchanged (`QOU.StandardModel.AntiparticleDualWeightTrace.trace_dual_weight`, `trace_dual_sector`). The readout at $q^{-1}$ below is then a statement about the mirror word, that is, about time reversal. The corpus reads crossing reversal as time reversal ([positron](#def:positron-knot)). The rule reads time reversal on the value as $q \mapsto q^{-1}$.

**Why.** For every three-strand word, $\mathfrak m(\bar\beta)(q) = \mathfrak m(\beta)(q^{-1})$ (`QOU.MassTheory.InvariantsBeyondMassTrace.mass3_mirror`), and on two strands for every power $\sigma_1^{w}$ (`mass2_mirror`). On the $(2,1)$ block, $\rho(\sigma)^{-1}$ at $q$ is $\rho(\sigma)$ at $q^{-1}$. The convention-D weights are invariant under $q \mapsto q^{-1}$, and reversal negates the writhe. Without the rule, the positron would weigh $q^6\,\mathfrak m(e^-)$, and the antimuon and the antitau would differ from the muon and the tau by factors that are not powers of $q$. That contradicts pair creation at $2m_e$ ([time-reversal barrier](#rem:time-reversal-energy-barrier)). With the rule, every antiparticle has its particle's mass exactly (`antiparticle_mass_eq`). No particle value moves and $q_0$ is unchanged. The proton and $4_1$ words are their own mirrors up to conjugation, so the rule does not change them.
