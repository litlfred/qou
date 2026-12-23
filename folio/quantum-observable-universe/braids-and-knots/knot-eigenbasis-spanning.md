Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum observable universe]{#quantum-observable-universe} with $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_q(2))$, let $V$ be the fundamental representation over a field $R$, and let $q \in R$ be nonzero and not a root of unity. Fix a nonzero $v_0 \in V$ and let the physical state space be the algebraic direct limit

$$
  V_{\mathrm{phys}} \;:=\; \varinjlim V^{\otimes n}, \qquad
  \iota_n \colon V^{\otimes n} \to V^{\otimes (n+1)}, \quad x \mapsto x \otimes v_0 .
$$

1. Each $\iota_n$ is injective and intertwines the action of $H_n(R, q)$ with its restriction from $H_{n+1}(R, q)$ along $H_n \subset H_{n+1}$. It is not $\mathrm{SU}_q(2)$-equivariant: it does not commute with the Cartan element.
2. The blocks $V_\lambda \otimes S_\lambda \subseteq V^{\otimes n}$ of [the tensor tower](#prop:knot-eigenbasis-complete), over all $n \geq 1$ and all $\lambda \vdash n$ with at most two parts, span $V_{\mathrm{phys}}$. Every vector is a finite sum of block components taken from one level $n$, so no metric completion is needed.
