Let $R$ be any commutative ring, let $q \in R^\times$, and let $w$ be a braid word in $\sigma_0^{\pm 1}, \dots, \sigma_{n-1}^{\pm 1}$ on $n + 1$ strands with all component labels equal to $q$. Write $E_1(w)$ for the first elementary ideal of its Alexander matrix and $M(w)$ for the $(0, 0)$-minor of $I - B(w)$ at $q$ \cite{lickorish1997}.

1. **Principal ideal.** $E_1(w) = M(w)\,R$, with no condition on $R$ or $q$; hence $\Delta \in R$ is an Alexander polynomial of the closure iff $\Delta$ and $M(w)$ are associates by divisibility.
2. **Two-strand torus links.** For every $m \ge 0$, both $T(2, m)$ (closure of $\sigma_0^m$) and its mirror (closure of $\sigma_0^{-m}$) satisfy $E_1 = \Delta_m(q)\,R$, where $\Delta_m(q) = \sum_{j=0}^{m-1} (-q)^j$ (and $\Delta_{2k}(q) = (1 - q)\sum_{j=0}^{k-1} q^{2j}$).
3. **Three-strand torus links.** For every $m \ge 0$, the minor $M = M\bigl((\sigma_0 \sigma_1)^m\bigr)$ of $T(3, m)$ satisfies

$$
  (1 + q + q^2)\, M \;=\;
  \begin{cases}
    1 + q^m + q^{2m}, & 3 \nmid m, \\
    (1 - q^m)^2, & 3 \mid m.
  \end{cases}
$$

4. **Explicit $T(3, 4)$ and $T(3, 5)$.** $T(3, 4)$ has Alexander polynomial $1 - q + q^3 - q^5 + q^6$, and $T(3, 5)$ has Alexander polynomial $1 - q + q^3 - q^4 + q^5 - q^7 + q^8 = \Phi_{15}(q)$.
