For $n \ge 0$ let $B_{n+1}$ be the braid group on $n + 1$ strands, with Artin generators $\sigma_0, \ldots, \sigma_{n-1}$ and relations $\sigma_i \sigma_j = \sigma_j \sigma_i$ for $|i - j| \ge 2$ and $\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$ \cite{artin1925, kassel2008}, as in Definition \ref{def:braid-group} for three strands, whose generators $\sigma_1, \sigma_2$ are here $\sigma_0, \sigma_1$. Let $w \colon B_{n+1} \to \mathbb{Z}$ be the writhe, the exponent sum, the homomorphism with $w(\sigma_i) = 1$ for every $i$. The assignment $\sigma_i \mapsto \sigma_i^{-1}$ extends to a group homomorphism $\beta \mapsto \bar\beta$ of $B_{n+1}$, the *mirror*.

1. $w(\bar\beta) = -w(\beta)$ for every braid $\beta$.
2. If $\beta$ is conjugate to its mirror, that is, $\bar\beta = c \beta c^{-1}$ for some $c \in B_{n+1}$, then $w(\beta) = 0$.
3. In particular no square $\sigma_i^2$ is conjugate to its mirror, since $w(\sigma_i^2) = 2$. On the other hand, for $i + 1 < n$ the braid $V_i^3$, with $V_i = \sigma_i \sigma_{i+1}^{-1}$, is conjugate to its mirror: with $\Delta_i = \sigma_i \sigma_{i+1} \sigma_i$,
$$
  \overline{V_i^3} \;=\; \bigl(\sigma_i^{-1} \sigma_{i+1}\bigr)^3 \;=\; c\, V_i^3\, c^{-1},
  \qquad c = \Delta_i^{-1} \sigma_{i+1}^{-1} .
$$

The writhe is constant on conjugacy classes and changes sign under the mirror, so being conjugate to one's own mirror forces writhe $0$. The converse is not claimed: writhe $0$ is a necessary condition only, and $V_i^3$ is an example where it is met and the conjugacy does hold.
