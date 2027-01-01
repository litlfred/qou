> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:demazure-fiber-principal-specialisation](#meqou-foundations:prop:demazure-fiber-principal-specialisation); here we record its Standard Model reading.

*Let $\lambda$ be a partition and let $S_n$ permute the variables of $\mathbb{Z}[x_1, \dots, x_n]$. For $w \in S_n$ with reduced word $s_{i_1} \cdots s_{i_k}$ put $\pi_w = \pi_{i_1} \cdots \pi_{i_k}$, where*

$$
  \pi_i f \;=\; \frac{x_i f - x_{i+1}\, s_i(f)}{x_i - x_{i+1}} .
$$

*This does not depend on the reduced word. Let $D_w(\lambda) = \pi_w(x^\lambda)$ be the Demazure character. Define the Demazure-fiber functional via principal specialisation $x_i \mapsto q^{i-1}$:*

$$
  \boxed{\;
    T^{\mathrm{Dem}}(\lambda;\, w)
    \;:=\;
    y_\lambda
    \cdot
    \frac{D_w(\lambda)}{D_{w_0}(\lambda)}.
  \;}
$$

*Assume $\ell(\lambda) \le n$ and $q > 0$. Then $D_{w_0}(\lambda)$ is the sum of $x^T$ over the semistandard tableaux $T$ of shape $\lambda$ with entries in $\{1, \dots, n\}$. At the principal specialisation it is non-zero, so the functional is defined, and at the longest element it saturates to the Jones–Markov coefficient:*

$$
  T^{\mathrm{Dem}}(\lambda;\, w_0) \;=\; y_\lambda .
$$

*Its values at $w < w_0$, read as $q$-weighted shares of the tableaux of shape $\lambda$, are described in [the Demazure-fiber share](#rem:demazure-fiber-share).*
