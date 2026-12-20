Let $\pi\colon G' \to G$ be a homomorphism of groups whose kernel $\mathcal{B}$ is central in $G'$, and let $\{U_\alpha\}_{\alpha \in I}$ be a cover with $G$-valued transition data $g_{\alpha\beta}$ satisfying the cocycle identity $g_{\alpha\beta}\, g_{\beta\gamma} = g_{\alpha\gamma}$. Choose lifts $\xi_{\alpha\beta} \in G'$ with $\pi(\xi_{\alpha\beta}) = g_{\alpha\beta}$, and put
$$
  c_{\alpha\beta\gamma} \;=\; \xi_{\alpha\beta}\,\xi_{\beta\gamma}\,\xi_{\alpha\gamma}^{-1}.
$$
Then:

1. $c$ takes values in $\mathcal{B}$;
2. $c$ is a Čech $2$-cocycle: $c_{\alpha\beta\gamma}\, c_{\alpha\gamma\delta} = c_{\beta\gamma\delta}\, c_{\alpha\beta\delta}$;
3. $c$ is the coboundary of a $\mathcal{B}$-valued cochain exactly when $g$ lifts, that is, when some lifts $\xi'_{\alpha\beta}$ of the $g_{\alpha\beta}$ satisfy the cocycle identity in $G'$.

So the [quantum characteristic class](#def:quantum-characteristic-classes) $\kappa(g) = [c] \in \check{H}^2(I, \mathcal{B})$ exists, and it vanishes exactly when $g$ lifts along $\pi$. That it does not depend on the lifts chosen is the [uniqueness](#prop:quantum-characteristic-classes-unique) statement.

The class lives in degree $2$ because it obstructs lifting an *object*, glued on double overlaps. Lifting the extension of the band itself would be obstructed in degree $3$; that is not the question here. For the gerbes $\mathfrak{G}_n$ of the :refterm[recursive brane tower]{#recursive-brane-tower}, the class $\kappa_n$ is this one, read on Čech data; see the [remark on the gerbe form](#rem:quantum-characteristic-classes-gerbe).
