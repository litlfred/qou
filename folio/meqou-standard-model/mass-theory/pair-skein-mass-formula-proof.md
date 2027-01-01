A pair of strands that crosses once each way has a crossing element $\mu_a\sigma + \mu_b\sigma^{-1}$ in the two-strand Hecke algebra, and the only work is to rewrite $\sigma^{-1}$ in the basis $\{1, \sigma\}$ so that the Markov trace can be read off. The quadratic relation does this, and the Markov value $z = q^3/(q^2+1)$ then makes $z - h$ collapse to a single term.

Work in the rank-two Hecke algebra $H_2(q) = \mathrm{span}\{1, \sigma\}$, where $\sigma^2 = h\,\sigma + 1$ with $h = q - q^{-1}$. The inverse crossing is $\sigma^{-1} = \sigma - h$, since $\sigma(\sigma - h) = 1$. The Markov trace on $H_2(q)$ is $\mathrm{tr}_M(a + b\,\sigma) = a + z\,b$, with $z = q^3/(q^2+1)$.

The Borromean braid of a nucleon with quarks $(q_1, q_2, q_3)$ has six crossings organised into three pairs of strands. Each pair crosses once positively and once negatively, so its linking number is zero. As in the statement, the positive crossing carries the weight $\mu_a$ of the first strand and the negative crossing the weight $\mu_b$ of the second; the computation uses only that these are scalars. By definition the pair Skein mass is the Markov trace of the weighted crossing element, and linearity of the trace splits it into the two crossings:

$$
  \mathcal{S}_{ab}(q)
  = \mathrm{tr}_M\!\left(\mu_a\,\sigma + \mu_b\,\sigma^{-1}\right)
  = \mu_a\,\mathrm{tr}_M(\sigma) + \mu_b\,\mathrm{tr}_M(\sigma - h)
  = \mu_a\, z + \mu_b\,(z - h).
$$

Now $z = q^3/(q^2+1)$ and

$$
  z - h = \frac{q^3}{q^2+1} - q + q^{-1} = \frac{q^{-1}}{q^2+1},
$$

so

$$
  \mathcal{S}_{ab}(q) = \frac{q^{3}\mu_a + q^{-1}\mu_b}{q^{2} + 1}.
$$

At $q = 1$ this is $(\mu_a + \mu_b)/2$, the mean of the two strand masses, as expected when the Hecke algebra becomes the group algebra of $S_2$ and the two crossings are indistinguishable. Exchanging the species measures the deviation from that symmetric limit: $\mathcal{S}_{ab} - \mathcal{S}_{ba} = (q^3 - q^{-1})(\mu_a - \mu_b)/(q^2+1) = (q - q^{-1})(\mu_a - \mu_b)$, since $q^3 - q^{-1} = (q - q^{-1})(q^2+1)$. The Skein coefficient $h = q - q^{-1}$ appears because it is exactly the difference between $\sigma$ and $\sigma^{-1}$.

The second display of the statement, $m_N = \mathcal{S}_{q_1 q_2} + \mathcal{S}_{q_1 q_3} + \mathcal{S}_{q_2 q_3}$, is a definition, which assembles the three pairs of the [Borromean topology](#lem:nucleon-borromean-topology) additively, so it needs no proof; the closed form above evaluates each of its three terms. $\square$
