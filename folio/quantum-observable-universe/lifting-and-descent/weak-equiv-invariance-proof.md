**Proof.** The vacuum state is built from functionals on the individual levels that are compatible with descent, and a weak equivalence moves between levels one step at a time. Invariance under a zigzag therefore reduces to invariance under a single step, and a single step is exactly the compatibility that defines the vacuum.

*The vacuum at each level.* By hypothesis 1 and the [vacuum state](#prop:vacuum-state) construction, $\varphi$ restricts on level $n$ to the functional $\varphi^{(n)}(\alpha) = \varepsilon_n \circ \alpha \circ \eta_n$, and these satisfy $\varphi^{(n)} \circ \mathfrak{d}_{n+1} = \varphi^{(n+1)}$, because for $A = \mathcal{O}(G)$ the ascent and restriction maps preserve the unit and counit. Since $\iota_n$ is the embedding of level $n$ into the [direct limit algebra](#def:direct-limit-algebra), $\varphi(\iota_n(x)) = \varphi^{(n)}(x)$ for every $x$ at level $n$.

*One step.* By hypothesis 2, the restriction $a|_n$ of an observable to level $n$ is obtained from its restriction to level $n+1$ by the [descent](#lem:descent) homomorphism, $a|_n = \mathfrak{d}_{n+1}(a|_{n+1})$. Then
$$
  \varphi\bigl(\iota_n(a|_n)\bigr) = \varphi^{(n)}\bigl(\mathfrak{d}_{n+1}(a|_{n+1})\bigr) = \varphi^{(n+1)}(a|_{n+1}) = \varphi\bigl(\iota_{n+1}(a|_{n+1})\bigr).
$$
So the expectation value of $a$ does not change when the level is raised or lowered by one.

*A zigzag.* In the [cosimplicial crossed groupoid](#prop:cosimplicial-crossed-groupoid) each coface raises the level by one through jet prolongation, and each codegeneracy lowers it by one through descent. Along a zigzag from level $n$ to level $m$ the expectation value is therefore unchanged at every step by the previous paragraph, and induction on the length of the zigzag gives $\varphi(\iota_n(a|_n)) = \varphi(\iota_m(a|_m))$.

*GNS vectors.* Positivity of $\varphi$ is what makes $\langle [a], [b] \rangle = \varphi(a^* b)$ a positive semi-definite form, so the GNS construction applies. The GNS space $\mathcal{H}_\varphi$, the completion of $\mathcal{A}_\infty/\{a : \varphi(a^*a) = 0\}$ with inner product $\langle [a], [b] \rangle = \varphi(a^* b)$, and its cyclic vector $\Omega = [1]$, are built from $\varphi$ on the whole direct limit and do not refer to a level. Since every expectation value is the same whichever level it is computed at, the GNS data seen from level $n$ and from level $m$ agree.

The two hypotheses enter at the two steps: hypothesis 1 gives descent compatibility of the vacuum, and hypothesis 2 relates the restrictions of one observable at neighbouring levels. $\square$
