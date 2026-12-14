*For $n \geq 0$, a partition $\lambda \vdash n$ and a real number $q > 1$, the **Molien weight** is*

$$
  w_\lambda(q) \;=\; \frac{f^\lambda \, q^{-\kappa_\lambda} \, \dim_q V_\lambda}{[n]_q!},
  \qquad
  \dim_q V_\lambda \;=\; \frac{[n]_q!}{\prod_{x \in \lambda} [h_x]_q},
  \qquad
  \kappa_\lambda \;=\; \sum_{\square \in \lambda} c(\square),
$$

*where $f^\lambda$ is the number of standard Young tableaux of shape $\lambda$, $h_x$ is the hook length of the box $x$, $c(\square) = j - i$ is the content of the box in row $i$, column $j$, and $[m]_q = (q^m - q^{-m})/(q - q^{-1})$. Then:*

1. *$w_\lambda(q) > 0$ for every $\lambda \vdash n$;*
2. *$\sum_{\lambda \vdash n} w_\lambda(q) = 1$.*

*Consequently, for any grading $\mathrm{depth}$ of the partitions of $n$ by non-negative integers, the stratum masses $\sum_{\mathrm{depth}(\lambda) = k} w_\lambda(q)$ sum to $1$ over the strata that occur, and the functionals $\Phi_k = \sum_{\mathrm{depth}(\lambda) = k} w_\lambda(q)\log|P_\lambda|$ of [the curvature-rank residue functional](#conj:plancherel-term-7-formulation) sum over $k$ to the full Molien average $\sum_{\lambda \vdash n} w_\lambda(q)\log|P_\lambda|$, for any non-zero block values $P_\lambda$.*
