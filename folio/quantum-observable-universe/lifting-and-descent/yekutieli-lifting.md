For every $n \ge 0$ let
$$
  1  \longrightarrow  \mathcal{B}_n
   \longrightarrow  \mathfrak{G}'_n
   \longrightarrow  \mathfrak{G}_n
   \longrightarrow  1
$$
be a central extension of gerbes on a site $\mathcal{S}$, banded by a sheaf of abelian groups $\mathcal{B}_n$, and let $x_n$ be an object of $\mathfrak{G}_n$. Fix a covering $\mathcal{U}_n = \{U_i\}$ of $\mathcal{S}$ and assume:

- $x_n$ has a local lift $y_i$ to $\mathfrak{G}'_n$ over each $U_i$;
- over each overlap there is an isomorphism $y_j \to y_i$ over the identity of $x_n$, compatible with restriction;
- every lift of $x_n$ to $\mathfrak{G}'_n$ is isomorphic to $y_i$ over $U_i$, by an isomorphism over the identity of $x_n$;
- local objects of $\mathfrak{G}'_n$ given on $\mathcal{U}_n$ with compatible isomorphisms on overlaps glue.

For a gerbe the first three hold locally; that one covering serves for all of them is an assumption. Write $\kappa_n \in \check{H}^2(\mathcal{U}_n, \mathcal{B}_n)$ for the [quantum characteristic class](#def:quantum-characteristic-classes) of $x_n$ on that covering. Then:

1. these extensions satisfy the [Quantum lifting condition](#def:yekutieli-lifting-condition): $x_n$ lifts to an object of $\mathfrak{G}'_n$ if and only if $\kappa_n$ vanishes;
2. if $\kappa_0 \neq 0$, and $\kappa_n \neq 0$ implies $\kappa_{n+1} \neq 0$ for every $n$, then $x_n$ lifts for no $n$. The second condition is a hypothesis on the sequence, not a property that holds in general.

For the :refterm[brane]{#brane} tower itself there is no such class: the extension of the group of level $n+1$ over the group of level $n$ splits, so [every torsor lifts](#prop:tangent-torsor-lifting).
