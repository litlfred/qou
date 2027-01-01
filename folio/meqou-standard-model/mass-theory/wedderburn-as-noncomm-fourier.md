*Let $q \in \mathbb{C}^{\times}$ not be a root of unity. The irreducible representations $\rho_\lambda$ of $H_n(q)$, $\lambda \vdash n$, of dimension $d_\lambda$ and with character $\chi_\lambda$, give the isomorphism of algebras*

$$
  \mathcal{F} \colon H_n(q) \longrightarrow \bigoplus_{\lambda \vdash n} \mathrm{End}(S^\lambda), \qquad \beta \longmapsto \hat\beta = \bigl(\rho_\lambda(\beta)\bigr)_{\lambda \vdash n},
$$

*the non-commutative Fourier transform. Let $e_\lambda = \mathcal{F}^{-1}(\mathrm{id}_{S^\lambda})$ be the central idempotent of the block $\lambda$. Then the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace) is an inverse Fourier transform:*

$$
  \mathrm{tr}_M(\beta) = \sum_{\lambda \vdash n} \frac{P_\lambda}{d_\lambda}\, \mathrm{Tr}\,\hat\beta(\lambda) = \sum_{\lambda \vdash n} P_\lambda\, \frac{\chi_\lambda(\beta)}{d_\lambda}, \qquad P_\lambda = \mathrm{tr}_M(e_\lambda), \qquad \sum_{\lambda \vdash n} P_\lambda = 1 ,
$$

*and the $P_\lambda$ are the only weights with which this holds for all $\beta$.*

The mechanism and its role in the mass formula are described in
[the non-commutative-Fourier reading](#rem:wedderburn-as-noncomm-fourier-context).
