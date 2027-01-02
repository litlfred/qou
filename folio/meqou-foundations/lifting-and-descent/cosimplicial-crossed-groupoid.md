Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with recursive brane tower $\{A_n\}_{n \geq 0}$ ([recursive brane tower](#def:recursive-brane-tower)) and :refterm[aether deformation parameter]{#aether-parameter} $q$. Equip the levels with the Yekutieli triples $(x^{(n)}, g^{(n)}, a^{(n)})$ ([Yekutieli triple](#def:yekutieli-triple)), and let $\mathfrak{G}_n$ be the gerbe on $M$ at level $n$ of the tower. The tower carries the coface and codegeneracy maps of the [cosimplicial group of iterated tangent groups](#prop:tangent-cosimplicial-group). Then, for every triple at level $0$, the triples at levels $n \ge 1$ can be chosen so that these maps lift to the gerbes, with the cosimplicial identities holding up to coherent $2$-morphisms: the assignment

$$
  [n]  \longmapsto  \mathfrak{G}_{n+1}
$$

from the simplex category $\Delta$ to the $2$-category of gerbes on $M$ extends to a *cosimplicial crossed groupoid*, coaugmented by $\mathfrak{G}_0$, in which:

1. The coface maps $\delta^i \colon \mathfrak{G}_{n+1} \to \mathfrak{G}_{n+2}$, $0 \le i \le n+1$, lift the maps dual to $T^i(r)$, which insert a zero tangent vector.
2. The codegeneracy maps $\sigma^j \colon \mathfrak{G}_{n+2} \to \mathfrak{G}_{n+1}$, $0 \le j \le n$, lift the maps dual to $T^j(\nu)$, which add two tangent vectors.
3. The crossed structure is furnished by the (trivial, since the scalars are central) conjugation action of the $1$-morphisms $g_{ij}^{(n)}$ on the $2$-morphisms $a_{ij}^{(n)}$ via the adjoint representation of $\mathrm{SU}_{q_n}(2)$, and the maps $\delta^i$ and $\sigma^j$ respect it.

For a commutative Hopf algebra, and gerbes given by twisted cocycles on a cover with affine double and triple overlaps, [the transition functions and the twist lift](#prop:twisted-cocycle-lift), compatibly with all cofaces and codegeneracies. It does not reach the quantum directions of $\mathcal{O}_{q_n}(\mathrm{SU}(2))$: a homomorphism from this algebra to a commutative ring in which $q_n^2 - 1$ is not a zero divisor sends $\beta$ and $\gamma$ to $0$ and $\alpha\delta$ to $1$. So over commutative overlaps a cocycle for the quantum group is a cocycle for its diagonal torus, and for that torus the lift exists. The open case needs overlaps whose function rings are not commutative. So the statement at quantum levels assumes a tower that is not constructed here. The lift when the algebra is not commutative or the gerbes are not of this form, and the compatibility of the maps with the crossed structure of item 3, remain conjectural.
