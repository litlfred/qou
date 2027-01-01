The Borromean braid of a nucleon with quarks $(q_1, q_2, q_3)$ has three pairs of strands, and each pair meets at one positive crossing $\sigma$ and one negative crossing $\sigma^{-1}$. To each strand $a$ attach a weight $\mu_a$, an element of the coefficient field of $H_2(q)$; the weights are parameters of the lemma and are not fixed by it. Define the **pair Skein mass** of the pair $(a, b)$ as the Markov trace, at the Markov parameter $z = q^3/(q^2+1)$, of the crossing element that weights the positive crossing by $\mu_a$ and the negative crossing by $\mu_b$. It has the closed form

$$
  \mathcal{S}_{ab}(q)
  =
  \mathrm{tr}_M\!\left(\mu_a\,\sigma + \mu_b\,\sigma^{-1}\right)
  =
  \frac{q^{3}\mu_a + q^{-1}\mu_b}
       {q^{2} + 1}.
$$

The nucleon's pair Skein mass is **defined** as the sum over the three pairs:

$$
  m_N
  =
  \mathcal{S}_{q_1 q_2}(q)
  + \mathcal{S}_{q_1 q_3}(q)
  + \mathcal{S}_{q_2 q_3}(q).
$$

The sum is a definition: the Markov trace of the full three-strand braid is not in general the sum of the traces of its crossing pairs. At $q = 1$ the pair Skein mass is the mean $(\mu_a + \mu_b)/2$. Exchanging the two species gives $\mathcal{S}_{ab} - \mathcal{S}_{ba} = (q - q^{-1})(\mu_a - \mu_b)$, the Skein coefficient.
