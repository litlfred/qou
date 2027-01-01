The isogeny from the Jacobian to $\mathcal E^4$, where $\mathcal E$ has $j = -\frac{25}{2}$, exists over $\mathbb{C}$. All curves here are defined over number fields, so the isogeny is defined over a number field too. Take a finite extension $K$ of $\mathbb{Q}_\ell$ over which the isogeny from the Jacobian $J$ to $\mathcal E^4$ is defined and $B$, $J$ and $\mathcal E$ have semistable reduction. The identity component of the reduction of an abelian variety is then an extension of an abelian variety by a torus. Call the dimension of the torus the toric rank. We use four known facts.

1. The toric rank of an elliptic curve is $1$ if $v_\ell(j) < 0$, and $0$ if $v_\ell(j) \ge 0$ \cite{silverman2009, silverman1994}.
2. The toric rank of a product is the sum of the toric ranks.
3. Isogenous abelian varieties have the same toric rank \cite{sga7-ix, serre-tate1968}.
4. The toric rank of the Jacobian of a curve is the number of independent loops in the graph of the stable reduction \cite{raynaud1970}.

Since $-\frac{25}{2} = -5^2\cdot2^{-1}$, we have $v_2(j) = -1$, $v_5(j) = 2$ and $v_\ell(j) = 0$ for the other primes. So the toric rank of $J$ is $4$ for $\ell = 2$ and $0$ for every other prime. By fact 4 this is the number $b$ of loops in the graph.

The genus of $B$ is $4$, and for a stable curve it is the sum of $b$ and the genera of the components:
$$
  4 = b + \sum_vg_v .
$$
For $\ell = 2$ we get $\sum_vg_v = 0$, so all components are rational. For $\ell \ne 2$ we get $b = 0$, so the graph is a tree, and $\sum_vg_v = 4$. $\square$
