Let $A_0 = \mathcal{O}(G)$ be a commutative Hopf algebra over a commutative ring $R$, the Hopf algebra of regular functions on an affine group $G$, and let $A_{n+1} = T(A_n)$ be its [recursive brane tower](#def:recursive-brane-tower). By [jet prolongation](#prop:jet-prolongation), $A_n = \mathcal{O}(G_n)$ with $G_n = T^n G$ the $n$-fold tangent group. For a presheaf $\mathcal{O}$ of commutative $R$-algebras on a topological space, let $G_n(\mathcal{O})$ be the presheaf of groups $V \mapsto G_n(\mathcal{O}(V))$. Then for every $n \ge 0$:

1. the projection $G_{n+1} \to G_n$ and the zero section give a split extension
$$
  1 \longrightarrow \mathrm{Lie}(G_n)(\mathcal{O}) \longrightarrow G_{n+1}(\mathcal{O}) \longrightarrow G_n(\mathcal{O}) \longrightarrow 1,
$$
and its kernel is central over an open set $V$ exactly when the adjoint action of $G_n(\mathcal{O}(V))$ on $\mathrm{Lie}(G_n)(\mathcal{O}(V))$ is trivial;
2. every Čech $1$-cocycle with values in $G_n(\mathcal{O})$ lifts to one with values in $G_{n+1}(\mathcal{O})$ on the same open sets, so a torsor of level $n$ always lifts to level $n+1$ and there is no obstruction class;
3. if $\mathcal{O}$ is the sheaf of smooth real functions on a Hausdorff, $\sigma$-compact smooth manifold $M$, on which $R$ acts through a homomorphism $R \to \mathbb{R}$, the lift is unique up to isomorphism: the projection induces a bijection
$$
  \check{H}^1(M, G_{n+1}(\mathcal{O})) \longrightarrow \check{H}^1(M, G_n(\mathcal{O}))
$$
of Čech classes over all open covers of $M$.
