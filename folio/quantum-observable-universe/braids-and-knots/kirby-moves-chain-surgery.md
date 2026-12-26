A framed link $L \subset S^3$ presents a closed 3-manifold $M_L$ by surgery. Its linking matrix $A$, with the framings on the diagonal and the linking numbers off it, is a symmetric integer matrix. By Kirby's theorem, two framed links present homeomorphic manifolds exactly when they are related by blow-ups and handle slides \cite{kirby1978}, and Fenn and Rourke reduced the two moves to one local move \cite{fennrourke1979}. The theorem is cited here; nothing below uses it.

**The linking matrix.** A blow-up replaces $A$ by $A \oplus (\pm 1)$, and a handle slide replaces $A$ by $P A P^{\mathsf{T}}$ with $P$ an integer transvection. Both keep $A$ symmetric and leave $|\det A|$ unchanged, and both induce isomorphisms of $H_1(M_L) = \operatorname{coker} A$. So the order of $H_1(M_L)$, its rank and its torsion do not change under the moves.

**Chains of unknots.** A linear chain of unknots with framings $a_1, \dots, a_n$, each linked once with its neighbours, presents a lens space, with $p/q$ the continued fraction of the framings \cite{lickorish1997}. Its Reshetikhin–Turaev evaluation \cite{reshetikhin1991} is the vacuum entry of
$$
  S\,T^{a_1} S\,T^{a_2} S \cdots S\,T^{a_n} S .
$$
Take $S$ and $T$ over a commutative ring, subject to the modular relations with denominators cleared,
$$
  \kappa_+ (ST)^3 = p_+ S^2, \qquad \kappa_- (ST^{-1})^3 = p_- S^2, \qquad \kappa_0 S^2 = c \cdot 1,
$$
with $S$ left-cancellable. Then a $\pm 1$-framed blow-up at any place in the chain multiplies the evaluation by exactly $p_\pm/\kappa_\pm$, and a slam-dunk ($a, 0, b \mapsto a + b$, or a $0$-framed unknot at the end of the chain cancelling its neighbour) multiplies it by $c/\kappa_0$. No factor is inverted, so the normalised evaluation is invariant under these moves wherever $p_\pm$ and $c$ are units. The same relations give the killing property
$$
  \kappa_0 \sum_\lambda S_{0\lambda} S_{\lambda\mu} = c\,\delta_{\mu 0} :
$$
a $0$-framed unknot carrying the Kirby colour around a strand kills every colour on that strand except the vacuum. This is the algebraic core of handle-slide invariance. The $\mathrm{SU}(2)_k$ modular data satisfy all of these relations, at every level $k$ and over every commutative ring containing an element $\omega$ of order $4(k+2)$ such that $\omega^j - 1$ is not a zero divisor for $0 < j < 4(k+2)$ (in an integral domain: a primitive $4(k+2)$-th root of unity), so the hypotheses are not vacuous.

The surgery sum extends to weighted plumbing trees, and it is invariant, up to the same factors $p_\pm/\kappa_\pm$ and $c/\kappa_0$, under Neumann's blow-up and zero-weight moves at any vertex \cite{neumann1981}; the Poincaré homology sphere $\Sigma(2,3,5)$ arises as the boundary of the $E_8$ plumbing, whose linking matrix is proved unimodular, so that $\Sigma(2,3,5)$ is a homology sphere.

**What is not proved.** Invariance of the normalised sum under handle slides and blow-ups for an arbitrary framed link is not proved. It is the named hypothesis `RTKirbyInvariance`, and what is derived from it is only that the normalised sum is constant on Kirby-equivalence classes. A proof for general links needs the Reshetikhin–Turaev functor on the category of framed tangles. That surgery on the plumbing linking matrix presents the boundary of the plumbing, and that Neumann's moves preserve that manifold, are cited \cite{neumann1981}, not proved. The signature $b_\pm$ of the linking matrix is not tracked.
