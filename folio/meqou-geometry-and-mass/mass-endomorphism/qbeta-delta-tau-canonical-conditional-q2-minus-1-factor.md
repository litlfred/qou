**Canonical $(q^2 - 1)$ factor of the Markov trace difference**

Assume given canonical Wenzl–Markov weights $y_{(3)}(q)$, $y_{(2,1)}(q)$, and $y_{(1,1,1)}(q)$ satisfying the dimension normalisation $y_{(3)}(q) + 2 \, y_{(2,1)}(q) + y_{(1,1,1)}(q) = 1$ for $q > 0$. Write $\chi_\lambda(q)$ for the three rational functions given in [Per-block character closed forms](#conj:qbeta-per-block-chi-closed-forms); that they are the characters of $\Delta_{T_\beta}$ is conjectural, and the result below speaks about $\Delta_{T_\beta}$ only under that conjecture.

Define the canonical trace difference $\Delta\mathrm{tr}_M^{\text{can}}(q)$ as the weighted sum:

$$
  \Delta\mathrm{tr}_M^{\text{can}}(q) =
  y_{(3)}(q) \chi_{(3)}(q)
  + y_{(2,1)}(q) \chi_{(2,1)}(q)
  + y_{(1,1,1)}(q) \chi_{(1,1,1)}(q).
$$

For $q > 0$, the trace difference factors as:

$$
  \Delta\mathrm{tr}_M^{\text{can}}(q) = (q^2 - 1) P^{\text{can}}(q),
$$

where

$$
  P^{\text{can}}(q) = y_{(3)}(q) P_{(3)}(q) + y_{(2,1)}(q) P_{(2,1)}(q) + y_{(1,1,1)}(q) P_{(1,1,1)}(q).
$$

The per-block cofactors, with $\chi_\lambda(q) = (q^2 - 1) P_\lambda(q)$, are

$$
  P_{(3)}(q) = -\frac{(q^2+1)^2}{4q},
  \qquad
  P_{(1,1,1)}(q) = -\frac{(q^2+1)^2}{4q^5},
$$
$$
  P_{(2,1)}(q) = \frac{(q^4+1)\,(2q^{12} - 5q^{10} + 5q^{8} - 5q^{6} + 5q^{4} - 5q^{2} + 2)}{4q^9}.
$$

In particular, $\Delta\mathrm{tr}_M^{\text{can}}(1) = 0$.

The factorisation holds for arbitrary weights; the normalisation is not used in it. The same vanishing at the classical point for $\mathfrak{Q}_\beta/E_0$ is [the classical-point proposition](#meqou-standard-model:prop:q-beta-over-e0-classical-vanishing).
