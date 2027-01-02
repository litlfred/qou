*Let $R$ be a commutative ring and $q \in R^\times$, with $\mathcal{O}_q(\mathrm{SU}(2))$, the torus automorphisms $\theta_{u,v}$ and the Haar functional $h$ as in [the Haar functional result](#prop:oq-su2-haar-functional), coproduct $\Delta$ and counit $\epsilon$. Put $T = \theta_{q^{-1}, q}$. The fields $X_+, X_-, X_0$ are the linear maps with $X(fg) = X(f)\,T(g) + f\,X(g)$ and*
$$
  X_+(\alpha,\beta,\gamma,\delta) = (0,\alpha,0,\gamma), \qquad X_-(\alpha,\beta,\gamma,\delta) = (\beta,0,\delta,0), \qquad (1 - q^{-1})\,X_0 = \mathrm{id} - T .
$$
*Suppose $q^n - 1$ is a unit of $R$ for every $n \ge 1$. Then:*

*(i) $h \circ X_+ = h \circ X_- = h \circ X_0 = 0$;*

*(ii) $(\mathrm{id} \otimes h)\Delta(x) = h(x)\,1 = (h \otimes \mathrm{id})\Delta(x)$ for every $x$;*

*(iii) a linear functional $g$ with $g \circ X_\pm = g \circ X_0 = 0$, or with $(g \otimes \mathrm{id})\Delta(x) = g(x)\,1$ for all $x$, is $g(1)\,h$.*

*Suppose instead that $R$ is a domain, $q^{2(N+1)} = 1$ for some $N \ge 0$ and $q^2 \ne 1$. Then:*

*(iv) every linear functional $g$ with $g(1) \ne 0$ has some $x$ with $g(X_+ x) \ne 0$, and it does not satisfy $(g \otimes \mathrm{id})\Delta(x) = g(x)\,1$ for all $x$.*

Under this hypothesis on $q$ the numbers $[k+1]_{q^2}$ are units, so $h$ is defined. Over $\mathbb{C}$ with $0 < q < 1$, (ii) and the uniqueness of the invariant functional in (iii) are Woronowicz's theorem \cite[eq.~(1.22)]{woronowicz1987-twisted-su2}, \cite{klimyk-schmudgen1997}. The ring version locates the obstruction exactly: an invariant functional must satisfy a recursion on the powers of $\beta\gamma$ whose coefficients are the numbers $[k+1]_{q^2}$, and at a root of unity one of them is zero. The cases $q = \pm1$ are outside both hypotheses. The three fields commute with left translation, $(f \otimes \mathrm{id})\Delta \circ X = X \circ (f \otimes \mathrm{id})\Delta$, and carry the energy budgets of [the $q$-Laplacian budget](#meqou-geometry-and-mass:prop:haar-energy-budget-q-laplacian).
