For every $n \ge 0$ let
$$
  1  \longrightarrow  \mathcal{B}_n
   \longrightarrow  \mathfrak{G}'_n
   \longrightarrow  \mathfrak{G}_n
   \longrightarrow  1
$$
be a central extension of gerbes on a site $\mathcal{S}$ with a final object $X$, banded by a sheaf of abelian groups $\mathcal{B}_n$, and let $x_n$ be an object of $\mathfrak{G}_n$ over $X$. Suppose that, on some cover of $X$, $x_n$ has local lifts to $\mathfrak{G}'_n$ with isomorphisms between them on the overlaps, over the identity of $x_n$ and compatible with restriction. Let $\kappa_n \in \check{H}^2(X, \mathcal{B}_n)$ be the class of $x_n$ in the direct limit over all covers of $X$; it [depends on no choice](#prop:quantum-characteristic-classes-unique). Then:

1. these extensions satisfy the [Quantum lifting condition](#def:yekutieli-lifting-condition) at $x_n$: $x_n$ lifts to an object of $\mathfrak{G}'_n$ over $X$ if and only if $\kappa_n$ vanishes;
2. if $\kappa_0 \neq 0$, and $\kappa_n \neq 0$ implies $\kappa_{n+1} \neq 0$ for every $n$, then $x_n$ lifts for no $n$. The second condition is a hypothesis on the sequence, not a property that holds in general.

For the :refterm[brane]{#brane} tower itself there is no such class: the extension of the group of level $n+1$ over the group of level $n$ splits, so [every torsor lifts](#prop:tangent-torsor-lifting).
