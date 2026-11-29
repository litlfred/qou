Let $\mathbf{C}$ be an $R$-linear rigid :refterm[monoidal category]{#monoidal-category}. Let
$$
  1  \longrightarrow  \mathcal{B}
   \longrightarrow  \mathfrak{G}'
   \longrightarrow  \mathfrak{G}
   \longrightarrow  1
$$
be a central extension of gerbes on a site $\mathcal{S}$, banded by an abelian sheaf $\mathcal{B}$. One says that $\mathbf{C}$ satisfies the **:defterm[Quantum Lifting Condition]{#yekutieli-lifting-condition}** with respect to $(\mathfrak{G}', \mathfrak{G}, \mathcal{B})$ if, for every object $x \in \mathrm{Ob}(\mathfrak{G})$, the obstruction to lifting $x$ to an object $x' \in \mathrm{Ob}(\mathfrak{G}')$ is classified by a single cohomology class
$$
  \kappa(x)  \in  H^2(\mathcal{S}, \mathcal{B}),
$$
and $x$ admits a lift if and only if $\kappa(x) = 0$.

This is the categorical form of the gerbe central-extension obstruction of Yekutieli \cite{yekutieli2010}; one adopts the name *Quantum Lifting Condition* to emphasise its role in specialising the categorical :refterm[aether]{#aether}.

**Proposition.** Let $1 \to A_n \to E_n \to G_n \to 1$ ($n \in \mathbb{N}$) be central extensions of groups, $A_n$ commutative, and let $\varphi_n \colon H_n \to G_n$ be homomorphisms. Put $\kappa(\varphi_n) \in H^2(H_n, A_n)$ (trivial action) for the class of the obstruction cocycle of $\varphi_n$. Then $\varphi_n$ lifts to a homomorphism $H_n \to E_n$ if and only if $\kappa(\varphi_n) = 0$. Hence the data $\bigl(\prod_n H^2(H_n, A_n),\ n \mapsto \kappa(\varphi_n)\bigr)$ satisfy the Quantum Lifting Condition, with both directions proved rather than assumed.

*Proof.* Choose a set-theoretic section $\sigma_n$ of $E_n \to G_n$ and define $c(g,h) \in A_n$ by $\sigma_n(\varphi_n g)\,\sigma_n(\varphi_n h) = c(g,h)\,\sigma_n(\varphi_n(gh))$. Centrality of $A_n$ makes $c$ a 2-cocycle, and another section changes $c$ by the coboundary of $t\colon H_n \to A_n$ with $\sigma'_n = t\,\sigma_n$; so $\kappa(\varphi_n) = [c]$ in the commutative group $Z^2/B^2$ is independent of $\sigma_n$. If $\psi$ is a lift, write $\sigma_n(\varphi_n g) = y(g)\,\psi(g)$; comparing the two expansions of $\sigma_n(\varphi_n g)\sigma_n(\varphi_n h)$ gives $c = \delta y$. Conversely, if $c = \delta x$ then $g \mapsto x(g)^{-1}\sigma_n(\varphi_n g)$ is multiplicative and lies over $\varphi_n$. A class is trivial exactly when its representative is a coboundary, which gives the criterion. The obstruction of level $n$ is placed in the $n$-th factor of $\prod_n H^2(H_n, A_n)$, so it vanishes iff $\kappa(\varphi_n)$ does. $\square$

This is the group-level (one-object groupoid) case of Yekutieli's Thm 4.17 \cite{yekutieli2010}. More generally, let $1 \to \mathcal{A}_n \to \mathcal{E}_n \to \mathcal{G}_n \to 1$ ($n \in \mathbb{N}$) be central extensions of gerbes on Grothendieck sites $(\mathcal{C}_n, J_n)$, banded by abelian group sheaves $\mathcal{A}_n$, and let $x_n \in \mathrm{Ob}(\mathcal{G}_n)$ admit local object and overlap-isomorphism lifts over a $J_n$-covering family $U^{(n)}$ on which $\mathcal{E}_n$ satisfies effective object descent. By Yekutieli's Construction 4.9 and Theorem 4.17 \cite{yekutieli2010}, the triple-overlap composition defect defines a cohomology class $\mathrm{cl}^2(x_n) \in \check{H}^2(U^{(n)}, \mathcal{A}_n)$ in the commutative Čech second cohomology group, and $x_n$ lifts globally to $\mathcal{E}_n$ if and only if $\mathrm{cl}^2(x_n) = 1$ (twisting the local overlap lifts by the trivialising 1-cochain, descending in $\mathcal{E}_n$, and amalgamating the global comparison isomorphism in the sheaf of isomorphisms of $\mathcal{G}_n$). Placing $\mathrm{cl}^2(x_n)$ in the $n$-th factor of $\prod_n \check{H}^2(U^{(n)}, \mathcal{A}_n)$ therefore satisfies the Quantum Lifting Condition at the site-level gerbe generality as well, whereas persistence of a non-trivial class across successive tower levels remains an independent hypothesis rather than a consequence of the lifting criterion alone.
