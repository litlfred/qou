**Proof.** The vacuum state is built from functionals on the individual levels that are compatible with descent, and a weak equivalence moves between levels one step at a time. Invariance under a zigzag therefore reduces to invariance under a single step, and a single step is exactly the compatibility that defines the vacuum.

*The vacuum at each level.* By the [vacuum state](#prop:vacuum-state) construction, $\tau$ restricts on level $n$ to the functional $\tau^{(n)}(\alpha) = \varepsilon_n \circ \alpha \circ \eta_n$, and these satisfy $\tau^{(n)} \circ \mathfrak{d}_{n+1} = \tau^{(n+1)}$, because the ascent and restriction maps preserve the unit and counit. Since $\iota_n$ is the embedding of level $n$ into the [direct limit algebra](#def:direct-limit-algebra), $\tau(\iota_n(x)) = \tau^{(n)}(x)$ for every $x$ at level $n$.

*One step.* The restriction $a|_n$ of an observable to level $n$ is obtained from its restriction to level $n+1$ by the [descent](#lem:descent) homomorphism, $a|_n = \mathfrak{d}_{n+1}(a|_{n+1})$. Then
$$
  \tau\bigl(\iota_n(a|_n)\bigr) = \tau^{(n)}\bigl(\mathfrak{d}_{n+1}(a|_{n+1})\bigr) = \tau^{(n+1)}(a|_{n+1}) = \tau\bigl(\iota_{n+1}(a|_{n+1})\bigr).
$$
So the expectation value of $a$ does not change when the level is raised or lowered by one.

*A zigzag.* In the [cosimplicial crossed groupoid](#prop:cosimplicial-crossed-groupoid) each coface raises the level by one through jet prolongation, and each codegeneracy lowers it by one through descent. Along a zigzag from level $n$ to level $m$ the expectation value is therefore unchanged at every step by the previous paragraph, and induction on the length of the zigzag gives $\tau(\iota_n(a|_n)) = \tau(\iota_m(a|_m))$.

*GNS vectors.* The GNS space $\mathcal{H}_\tau$, the completion of $\mathcal{A}_\infty/\{a : \tau(a^*a) = 0\}$ with inner product $\langle [a], [b] \rangle = \tau(a^* b)$, and its cyclic vector $\Omega = [1]$, are built from $\tau$ on the whole direct limit and do not refer to a level. Since every expectation value is the same whichever level it is computed at, the GNS data seen from level $n$ and from level $m$ agree.

This argument is conditional in two places. It uses the vacuum family constructed for $A = \mathcal{O}(G)$, where the ascent and restriction maps are Hopf maps, and it uses that the cofaces and codegeneracies act on observables through prolongation and descent, which is the part of the cosimplicial crossed groupoid whose cosimplicial identities remain unverified. The Lean declaration `QOU.Torsion.WeakEquiv.weak_equiv_invariance_of_descent` checks the one-step and zigzag arguments for any family of level functionals and maps: from $\tau^{(n)} \circ \mathfrak{d}_{n+1} = \tau^{(n+1)}$ and $a|_n = \mathfrak{d}_{n+1}(a|_{n+1})$ it derives that the expectation value is the same at the two ends of every zigzag of unit steps. The two conditional inputs named above are its hypotheses. $\square$
