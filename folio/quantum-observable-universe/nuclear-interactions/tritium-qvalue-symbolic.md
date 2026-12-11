The $Q$-value for tritium :refterm[beta decay]{#beta-decay-skein} ${}^3\mathrm{H} \to {}^3\mathrm{He} + e^- + \bar\nu_e$ has a closed form as a rational function of $q$, once the $Q$-value is identified with the configuration sum of the branching factorisation.

## Statement

*Let $q > 1$ be real, $h = q - q^{-1}$, and let $a = -h/2$ and $b = -3(q^2-1)(q^2+1)^2/(4q^3)$ be the proton and neutron channel sums of the [spectator normalisation](#def:spectator-normalization). Assume that the tritium $Q$-value is the branching configuration sum at $(Z, N) = (1, 2)$ times $m_e$, $Q = a\,b\,(a - b)\,m_e$, which is the [parity offset](#rem:positron-correction) identification $Q = (\Sigma_{\mathrm{char}} + \delta_A)\,m_e$ with $\delta_3 = 0$, a modelling input that is not derived (tracked in bean `qou-ue9e`). Then*

$$
  Q({}^3\mathrm{H} \to {}^3\mathrm{He}) = a\,b\,(a - b)\, m_e .
$$

The configuration sum $ab(a-b)$ is the branching factorization with $(Z, N) = (1, 2)$ and $A = 3$ (the odd regime).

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

Substituting the channel sums yields the stated closed form.

The evaluation at the aether parameter and the comparison with experiment are in [Tritium Q-value at the aether parameter](#rem:tritium-qvalue-evaluation).
