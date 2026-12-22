Let $g : \kappa \times \iota \to \mathbb{Z}$ be constraint rows of the [confinement ILP](#def:confinement-ilp) with feasible set $F(g)$.

1. $0 \in F(g)$, and if $x, y \in F(g)$ then $m x + n y \in F(g)$ for all $m, n \in \mathbb{N}$. So $F(g)$ is a cone and its points form a semigroup.
2. If a family $g'$ indexed by $\kappa'$ contains every row of $g$, that is $g'_{f(k)} = g_k$ for some map $f : \kappa \to \kappa'$, then $F(g') \subseteq F(g)$. A finer level has fewer feasible points.
3. For a network with edges $\varepsilon$, endpoints $\mathrm{src}, \mathrm{tgt}$ and integer conductances $c$, the Laplacian form $L_c(x) = \sum_{e} c_e \,(x_{\mathrm{src}(e)} - x_{\mathrm{tgt}(e)})^2$ satisfies $L_c(x) \ge 0$ whenever every $c_e \ge 0$, and $L_{c + c'} = L_c + L_{c'}$. So the conductance vectors of passive [electrical networks](#def:electrical-network) with integer conductances also form a cone.
4. The star-triangle move does not preserve integer conductances. With unit star conductances the triangle conductance $c_a c_b / (c_a + c_b + c_c)$ is $1/3$: there is no integer $n$ with $3n = 1$.
