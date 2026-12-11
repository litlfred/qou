Under the branching identification of the $Q$-value, the $Q$-value for tritium :refterm[beta decay]{#beta-decay-skein} ${}^3\mathrm{H} \to {}^3\mathrm{He} + e^- + \bar\nu_e$ is an exact rational function of $q$ times $m_e$.

## Statement

*Let $q > 1$ be real and let $a = -(q^2-1)/(2q)$ and $b = -3(q^2-1)(q^2+1)^2/(4q^3)$ be the proton and neutron channel sums of the [spectator normalisation](#def:spectator-normalization). Assume the branching identification at $(Z, N) = (1, 2)$, $A = 3$ (the odd regime):*

$$
  Q({}^3\mathrm{H} \to {}^3\mathrm{He}) = a\,b\,(a - b)\, m_e .
$$

*Then*

$$
  Q({}^3\mathrm{H} \to {}^3\mathrm{He})
  = \frac{3(q^2-1)^3(q^2+1)^2(3q^4+4q^2+3)}{32q^7}
    \times m_e .
$$

The branching identification combines the [branching factorization](#prop:branching-qvalue-factorization), which reduces the sum over the $4^3$ channel configurations to

$$
  \sum_{4^3 \text{ configs}} \Delta m_e
  = a^1 \cdot b^{1} \cdot (a - b)
  = ab(a - b),
$$

with the modelling step that reads this configuration sum, times $m_e$, as the $Q$-value. The second step is the hypothesis; the statement is the closed form it gives.

## Remark on the measured value (a measured comparison)

At the aether parameter $q_0$ the closed form gives $Q({}^3\mathrm{H} \to {}^3\mathrm{He}) \approx 0.0179$ MeV, against the experimental value $Q_{\mathrm{exp}} = 0.0186$ MeV, an error of $-3.64\%$. Fixing $q_0$ uses three CODATA \cite{codata2022} inputs and no other fitted value. This comparison is not part of the statement or its proof.
