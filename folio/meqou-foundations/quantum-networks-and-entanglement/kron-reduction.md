Let $c$ be a connected passive network on $V$ over an ordered field $K$ ([the definition](#def:electrical-network)), and let $S \subseteq V$ be nonempty. Call the vertices of $S$ *kept*.

1. *Dirichlet problem.* Every $f \colon S \to K$ has exactly one extension $h_f$ to $V$ that is harmonic off $S$, meaning $(\Delta h_f)(x) = 0$ for $x \notin S$. If $f \ge 0$ then $h_f \ge 0$, and if $f \le 1$ then $h_f \le 1$.
2. *Kron reduction.* For distinct $a, b \in S$ put $c_S(a,b) = -(\Delta h_{\mathbf 1_b})(a)$. Then $c_S$ is a network on $S$, the *Kron reduction* of $c$ onto $S$. Its Laplacian is the response (Dirichlet-to-Neumann) map
$$
\Delta_S\, g = (\Delta h_g)\big|_S \qquad (g \colon S \to K).
$$
In matrix form, with $U = V \setminus S$, the Laplacian matrix of $c_S$ is the Schur complement $L_{SS} - L_{SU}\,L_{UU}^{-1}\,L_{US}$ of the Laplacian matrix $L$ of $c$; the identity holds with any left inverse of the block $L_{UU}$ in place of $L_{UU}^{-1}$.
3. *Resistance is kept.* The network $c_S$ is connected and has the same effective resistance as $c$: $R_{c_S}(a,b) = R_c(a,b)$ for $a, b \in S$. Reduction only adds conductance: $c_S(a,b) \ge c(a,b)$.
4. *Transitivity.* Reducing onto $S$ and then onto $S' \subseteq S$ gives the same network as reducing onto $S'$ directly.
5. *Star–mesh.* Eliminating one vertex $u$ with $d_u = \sum_{y \ne u} c(u,y) > 0$ gives
$$
c_{V\setminus\{u\}}(a,b) = c(a,b) + \frac{c(a,u)\,c(u,b)}{d_u}.
$$
If no two vertices outside $S$ are joined and each of them has positive degree, the reduction onto $S$ adds the star–mesh terms of all eliminated vertices independently: $c_S(a,b) = c(a,b) + \sum_{u \notin S} c(a,u)\,c(u,b)/d_u$.
6. *Monotonicity.* Let $\pi \colon V \to W$ be any map and $c'$ a Liouville network on $W$ such that, for $u \ne v$, the total conductance of $c$ between the fibres $\pi^{-1}(u)$ and $\pi^{-1}(v)$ is at most $c'(u,v)$. Then $R_{c'}(\pi a, \pi b) \le R_c(a,b)$. With $\pi$ the identity this is Rayleigh's law: raising conductances lowers effective resistances. With $\pi$ injective it says that embedding a network in a larger one lowers resistance, and with $\pi$ surjective it covers shorting vertices together. In the same direction, $R_c(a,b)$ is at most the resistance between $a$ and $b$ in the subnetwork induced on $S$, whenever that subnetwork is Liouville.

The one-vertex step is a polynomial in the conductances and $d_u^{-1}$. It makes sense over any ring in which $d_u$ is invertible, and it commutes with every ring homomorphism. Over a ring $A[[t]]$ of power series this means that eliminating a vertex commutes with truncation modulo $t^{k+1}$ whenever the constant term of $d_u$ is a unit of $A$. Over a noncommutative ring the elimination $L_{ab} - L_{au}\,p\,L_{ub}$, with $p$ a two-sided inverse of the pivot $L_{uu}$, is the block Schur complement. If $L_{uu}$, $L_{vv}$ and the second pivot of one order are invertible, then so is the second pivot of the other order, and eliminating $u$ then $v$ gives the same result as eliminating $v$ then $u$.
