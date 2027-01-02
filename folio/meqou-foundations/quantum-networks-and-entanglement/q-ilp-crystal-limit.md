Let $S$ be a finite set of feasible points of a [confinement ILP](#def:confinement-ilp) with cost $c : S \to \mathbb{N}$, and let
$$
Z = \sum_{s \in S} X^{c(s)} \in \mathbb{Z}[X], \qquad X = q^{-1},
$$
be its *$q$-partition function*, so that $Z = \sum_{s \in S} q^{-c(s)}$.

1. The coefficient of $X^m$ in $Z$ is the number of points of $S$ of cost $m$.
2. If $m < c(s)$ for every $s \in S$, the coefficient of $X^m$ is $0$.
3. If $s_0 \in S$ is a ground state, then the lowest power of $X$ in $Z$ is $X^{c(s_0)}$, and its coefficient is the number of ground states, which is at least $1$.

So the ILP optimum and its degeneracy are the leading term of $Z$ in the crystal limit $q \to \infty$. The ILP pick is the ground state. The rest of $Z$ records the excited points and so measures the spread around that pick; it does not replace the pick.
