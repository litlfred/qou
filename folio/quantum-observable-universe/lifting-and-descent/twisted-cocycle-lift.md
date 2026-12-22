Let $A$ be a commutative Hopf algebra over a commutative ring $R$, let $G = \operatorname{Spec} A$, and let $\partial \colon B \to G$ be a homomorphism of affine group schemes over $R$, for example the inclusion of central scalars $\mathbb{G}_m \to G$. For a cover $\{U_i\}$ of an $R$-scheme with affine double and triple overlaps, a *twisted cocycle* for $\partial$ consists of transition functions $g_{ij} \in G(U_{ij})$ and a twist $e_{ijk} \in B(U_{ijk})$ with

$$
  g_{ij}\, g_{jk} = \partial(e_{ijk})\, g_{ik} \quad \text{on } U_{ijk}.
$$

Let $\zeta_0 \colon G \to TG$ be the coaugmentation of the [cosimplicial group of iterated tangent groups](#prop:tangent-cosimplicial-group), and let $\zeta_{n+1} = \delta^0 \circ \zeta_n \colon G \to T^{n+2}G$. So $\zeta_n$ is the zero section of $T^{n+1}G$.

1. *Existence.* For every twisted cocycle $(g, e)$ for $\partial$ and every $n \ge 0$, the pair $(\zeta_n(g), e)$ is a twisted cocycle for $\zeta_n \circ \partial$. Every coface $\delta^i$ carries the pair at $n$ to the pair at $n+1$, and every codegeneracy $\sigma^j$ carries the pair at $n+1$ to the pair at $n$.
2. *Uniqueness.* Let $S$ be a commutative $R$-algebra, and let $h_n \in T^{n+1}G(S)$, $n \ge 0$, satisfy $\delta^i(h_n) = h_{n+1}$ for all $0 \le i \le n+1$. Then there is exactly one $h \in G(S)$ with $h_n = \zeta_n(h)$ for all $n$.
