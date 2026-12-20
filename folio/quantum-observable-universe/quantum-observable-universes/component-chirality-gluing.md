Let $\delta = (\delta_1, \delta_2)$ in a product ring $A_1 \times A_2$, as for a category whose unit splits, $\mathrm{End}(\mathbf 1) = A_1 \times A_2$, into two components (a multi-fusion decomposition in the sense of \cite{etingof-nikshych-ostrik2002}, §2.4). Write $\mathrm{Root}(\delta)$ for the solutions of $u^2 + \delta u + 1 = 0$. Then:

1. $u = (u_1, u_2)$ is a root of $\delta$ if and only if each $u_i$ is a root of $\delta_i$; so the chirality is chosen independently on each component;
2. if $u$ is a root then so is $u^{-1} = -u - \delta$, and over a domain these are the only two roots;
3. any ring map $f \colon A_1 \times A_2 \to D$ into a domain kills one factor: $f(1,0) = 0$ or $f(0,1) = 0$;
4. (gluing obstruction) let $B$ be a later, connected stage of the filtration: a domain with restriction maps $g_i \colon B \to A_i$ to two components. If $u$ and $v$ are roots of $\delta$ in $B$, and a single root $v$ restricts to the same chirality as $u$ on the first component, $g_1(v) = g_1(u)$, but to the opposite one on the second, $g_2(v) = g_2(u^{-1})$, then $h = 2u + \delta = u - u^{-1}$ restricts to $0$ on one of the components, so $\delta^2 = 4$ there.

So the scalars $\mathrm{End}(\mathbf 1)$ need not be $\mathbb Z[\delta]$: a root is picked per connected component, and when components that are disconnected at one stage of the filtration connect later, the choices must agree. Away from the branch points $\delta = \pm 2$ two opposite choices cannot be glued. The [braiding quadratic](#prop:tl-braiding-quadratic) is the reason the per-component root is a chirality.
