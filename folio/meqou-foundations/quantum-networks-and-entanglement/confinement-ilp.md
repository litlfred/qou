Let $\iota$ and $\kappa$ be finite sets and let $g : \kappa \times \iota \to \mathbb{Z}$ be a family of *constraint rows*, one row $g_k = (g_{k,i})_{i \in \iota}$ for each $k \in \kappa$. The :defterm[confinement ILP]{#confinement-ilp} with rows $g$ is the problem whose :defterm[feasible set]{#ilp-feasible-set} is
$$
F(g) = \Bigl\{\, x \in \mathbb{Z}^{\iota} \;:\; \sum_{i \in \iota} g_{k,i}\, x_i \ge 0 \ \text{for every } k \in \kappa \Bigr\},
$$
the integer points of the dual cone of the rows. Given in addition a *cost* $c : F(g) \to \mathbb{N}$ and a finite set $S \subseteq F(g)$ of admissible points, a :defterm[ground state]{#ilp-ground-state} is a point $s_0 \in S$ with $c(s_0) \le c(s)$ for every $s \in S$, and the *ILP optimum* is the value $c(s_0)$.

The index set $\iota$ stands for the simple objects of the vacuum category, or the vertices of a network, and $\kappa$ for the constraints. Nothing in the definition refers to a basis of an algebra or a ring beyond $\mathbb{Z}$. A *finer level* means more rows: a family $g' : \kappa' \times \iota \to \mathbb{Z}$ whose rows include every row of $g$.
