The source states as Theorem 7.2: *The tetraplectic leaves of $\kappa$ on $\mathrm{Sp}(n)$ are the orbits of the dressing action of $\mathcal{R}\mathcal{U}$ on $\mathrm{Sp}(n)$.* This is false for every $n\ge2$ and is withdrawn.

**The printed argument.** We already know that the leaves are parametrized by $S_n$ and $\Sigma$. More precisely, we define the center of any leaf as the element $P_w\sigma$, where $w$ as usual is the permutation matrix corresponding to $w\in S_n$, and $\sigma\in\Sigma$. The dressing action can be rewritten as $(G,K)\mapsto GKG'\in\mathrm{Sp}(n)$, for $G,G'\in\mathcal{R}\mathcal{U}$, which leaves us in the same (open) submanifold of the Bruhat decomposition.

Taking $K=\sigma P_w$, we see that the orbit of a dressing action on a cell remains in that cell as there are no permutations appearing in $G$ or $G'$. Further, the fact that the orbit is contained within a single leaf follows from $G$ and $G'$ being upper triangular with real diagonal, and thus the dressing action does not introduce any non-trivial elements of $\Sigma$.

For the opposite inclusion, suppose we are given two points $K_1,K_2$ of a tetraplectic leaf. As the $K_i$ are in the same leaf, this implies that the $K_i$'s have the same permutation type $w$ in the Bruhat decomposition, so we write $K_i=B_iP_wV_i$ for some $B_i\in\mathcal{B}$ and some $V_i\in\mathcal{V}_w$. Then we have $B_2B_1^{-1}K_1=K_2V_2V_1^{-1}$ with $V_2V_1^{-1}\in\mathcal{V}_w$. Now, as $B_i\in\mathcal{B}$, we may write

$$
B_i=\mathrm{diag}(d_1^i,\dots,d_n^i)\,\mathrm{diag}(r_1^i,\dots,r_n^i),\qquad r_j^i\in\mathbb{R}_+,\ d_j^i\in\mathrm{Sp}(1).
$$

But as the orbits are parametrized by $\Sigma$, we know that $d_j^1$ corresponds to $d_j^2$, which implies that $B_2B_1^{-1}$ must be in $\mathcal{R}$, from which it follows that the $K_i$'s lie in the same orbit. $\square$

> **Erratum E7.1** *(settled by the author, 2026-12-22)*. False for every $n\ge2$. The proof assumes at the start that the leaves fill $\mathrm{Sp}(n)$, and by [erratum E5.5](#rem:fl-leaves-in-cells-known) they do not.

**Check (this edition, erratum E7.1).** The orbits of the dressing action cover $\mathrm{Sp}(n)$. So if the leaves were the orbits, every point would lie on a leaf. By [erratum E5.5](#rem:fl-leaves-in-cells-known) no leaf passes through $f_{1,2}(A)$, where $A$ is a real rotation by $\theta\notin\tfrac{\pi}{2}\mathbb{Z}$.
