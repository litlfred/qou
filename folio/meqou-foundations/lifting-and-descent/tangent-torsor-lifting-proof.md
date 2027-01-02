The tangent group carries a copy of the group it came from, as its zero section. This is why torsors always lift. That the lift is unique on a manifold is a different matter: it uses partitions of unity, and it works because the adjoint action is linear over functions. Fix $n$, write $G$ for $G_n$ and $A$ for $A_n$, so that $G_{n+1} = TG$ and $A_{n+1} = T(A)$.

*Item 1.* On points, the pull-back along $\ell \colon A \to T(A)$ is the projection $p \colon TG \to G$, the pull-back along $r \colon T(A) \to A$ is the zero section $s \colon G \to TG$, and $p \circ s = \mathrm{id}$ because $r \circ \ell = \mathrm{id}_A$. Both are homomorphisms, natural in the algebra, since $\ell$ and $r$ are maps of Hopf algebras. The kernel of $p$ consists of the points $1 + \epsilon v$ with $v$ a tangent vector at the identity, and conjugation by $F \in TG$ acts on it by the adjoint action of $p(F)$; both are proved with the [jet prolongation](#prop:jet-prolongation) for $F = s(g)$, and an element $1 + \epsilon u$ of the kernel acts trivially because the kernel is commutative. So the kernel is central exactly when the adjoint action is trivial.

*Item 2.* Let $\gamma_{ij}$ be a $1$-cocycle with values in $G(\mathcal{O})$. Since $s$ is a homomorphism, $s(\gamma_{ij})$ is again a $1$-cocycle, and $p(s(\gamma_{ij})) = \gamma_{ij}$.

*Item 3.* Surjectivity is item 2, on each cover. For injectivity it is enough to show that every $1$-cocycle $\gamma$ of $TG(\mathcal{O})$ on an open cover $\{U_i\}$ is equivalent to $m = s(p(\gamma))$. Then $\gamma \mapsto p(\gamma)$ and $s$ induce maps on classes that are inverse to each other.

Compare $\gamma$ with $m$: the quotient $n_{ij} = \gamma_{ij}\, m_{ij}^{-1}$ lies in the kernel of $p$. The cocycle rules for $\gamma$ and $m$ combine to
$$
  n_{ik} = n_{ij} \cdot \bigl( m_{ij}\, n_{jk}\, m_{ij}^{-1} \bigr).
$$
This is a cocycle rule twisted by conjugation. An honest additive cocycle would be split by averaging over the last index, and the same works here. Choose a smooth partition of unity $\{\rho_k\}$ subordinate to the cover. The kernel is $\mathrm{Lie}(G)(\mathcal{O})$, whose elements are $R$-linear maps $A \to \mathcal{O}(V)$, so a family of tangent vectors $v_k$ over $V \cap U_k$ has an average $P(v) = \sum_k \rho_k v_k$ over $V$, each term extended by zero. The average is again a derivation at the identity, it is additive, it commutes with restriction, and it returns $v$ when all $v_k$ are restrictions of one $v$. It also commutes with conjugation by a section of $TG(\mathcal{O})$ over $V$. Indeed the adjoint action
$$
  (g \cdot v)(a) = \sum g(a_{(1)})\, v(a_{(2)})\, g(S a_{(3)})
$$
multiplies the values of $v$ by functions on $V$, and $P$ is linear over those.

Put $h_i = P(k \mapsto n_{ik})$, a section over $U_i$ of the kernel. Averaging the twisted rule over $k$ gives, on $U_i \cap U_j$,
$$
  h_i = n_{ij} \cdot \bigl( m_{ij}\, h_j\, m_{ij}^{-1} \bigr),
  \qquad\text{that is,}\qquad
  h_i\, m_{ij} = \gamma_{ij}\, h_j .
$$
So $h$ is an equivalence from $m$ to $\gamma$. $\square$

*Remark.* The argument for item 3 uses only an average that is linear over functions, so it holds for any presheaf $\mathcal{O}$ and any class of covers that have one. For holomorphic functions there is none in general, and the lift need not be unique: for the additive group $G$, $TG = G \times G$, and the lifts of the trivial torsor are classified by $\check{H}^1(M, \mathcal{O}_M)$, which is nonzero on a compact Riemann surface of positive genus.
