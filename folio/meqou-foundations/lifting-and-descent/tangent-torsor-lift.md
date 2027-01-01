Let $R$ be a commutative ring, let $G$ be an affine group over $R$ with commutative Hopf algebra $A$, and let $TG$ be its tangent group, with algebra of regular functions the tangent algebra $T(A)$ of [jet prolongation](#prop:jet-prolongation). Let $\mathcal{O}$ be a presheaf of commutative $R$-algebras on a topological space $Y$. Write $G(\mathcal{O})$ for the presheaf of groups $V \mapsto G(\mathcal{O}(V))$, and $\check{H}^1(Y, G(\mathcal{O}))$ for its non-abelian Čech cohomology: 1-cocycles $(\gamma_{ij})$ on covers, up to gauge equivalence $\gamma'_{ij} = h_i\gamma_{ij}h_j^{-1}$ and refinement.

1. The projection $TG \to G$ and its zero section give a split extension of presheaves of groups
$$
  1 \to \mathrm{Lie}(G)(\mathcal{O}) \to TG(\mathcal{O}) \to G(\mathcal{O}) \to 1 .
$$
2. Every 1-cocycle of $G(\mathcal{O})$ on a cover lifts to a 1-cocycle of $TG(\mathcal{O})$ on the same cover. There is no obstruction, whatever $G$ and $\mathcal{O}$ are.
3. Suppose a cover $(U_i)$ admits a *linear contraction*: additive maps $P_T \colon \prod_i \mathcal{O}(T \cap U_i) \to \mathcal{O}(T)$, for open $T$, with $P_T(b|_{T \cap U_i} \cdot f_i) = b\,P_T(f)$ and $P_T(1) = 1$, natural in $T$: for $T' \subseteq T$, $P_T(f)|_{T'} = P_{T'}\bigl((f_i|_{T' \cap U_i})_i\bigr)$. A partition of unity $P_T(f) = \sum_i \varphi_i f_i$ is an example. Then two 1-cocycles of $TG(\mathcal{O})$ on that cover are gauge equivalent exactly when their images in $G(\mathcal{O})$ are.
4. Hence, if every cover in the system admits a linear contraction, $\check{H}^1(Y, TG(\mathcal{O})) \to \check{H}^1(Y, G(\mathcal{O}))$ is a bijection. The same holds at every step of the tower $A_0 = A$, $A_{n+1} = T(A_n)$.

So a $G$-torsor has a $TG$-torsor over it, and on a space with partitions of unity it has exactly one up to isomorphism.
