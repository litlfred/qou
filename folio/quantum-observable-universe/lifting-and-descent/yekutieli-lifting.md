For every $n \ge 0$ let
$$
  1  \longrightarrow  \mathcal{B}_n
   \longrightarrow  \mathfrak{G}'_n
   \longrightarrow  \mathfrak{G}_n
   \longrightarrow  1
$$
be a central extension of gerbes on a site $\mathcal{S}$, banded by a sheaf of abelian groups $\mathcal{B}_n$, and let $x_n$ be an object of $\mathfrak{G}_n$. Fix a covering $\mathcal{U}_n$ of $\mathcal{S}$ on which $x_n$ has local lifts to $\mathfrak{G}'_n$, the isomorphisms between local lifts needed below exist, and local objects of $\mathfrak{G}'_n$ glue. Write $\kappa_n \in \check{H}^2(\mathcal{U}_n, \mathcal{B}_n)$ for the [quantum characteristic class](#def:quantum-characteristic-classes) of $x_n$ on that covering. Then:

1. these extensions satisfy the [Quantum lifting condition](#def:yekutieli-lifting-condition): $x_n$ lifts to an object of $\mathfrak{G}'_n$ if and only if $\kappa_n$ vanishes;
2. if $\kappa_0 \neq 0$, and $\kappa_n \neq 0$ implies $\kappa_{n+1} \neq 0$ for every $n$, then $x_n$ lifts for no $n$. The second condition is a hypothesis on the sequence, not a property that holds in general.

For the :refterm[brane]{#brane} tower itself there is no such class: the extension of the group of level $n+1$ over the group of level $n$ splits, so [every torsor lifts](#prop:tangent-torsor-lifting).
