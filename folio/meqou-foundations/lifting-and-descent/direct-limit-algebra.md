Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over a commutative ring $R$, with :refterm[aether deformation parameter]{#aether-parameter} $q$ and [recursive brane tower](#def:recursive-brane-tower) $\{A_n\}_{n \geq 0}$. The **:defterm[direct limit algebra]{#direct-limit-algebra}** of the brane tower is the colimit in the category of associative $R$-algebras, not necessarily with a unit:
$$
  \mathcal{A}_\infty
  = 
  \varinjlim_{n}
  \mathrm{End}_{\mathbf{C}}(A_n),
$$
taken over the tower of endomorphism algebras with transition maps $\alpha \mapsto \ell_{n+1} \circ \alpha \circ r_{n+1}$, where $\ell_{n+1} \colon A_n \hookrightarrow A_{n+1}$ is the ascent embedding and $r_{n+1}$ its retraction. These maps are multiplicative because $r_{n+1} \circ \ell_{n+1} = \mathrm{id}$, and they send the identity of $A_n$ to the idempotent $\ell_{n+1} \circ r_{n+1}$, which is not the identity of $A_{n+1}$ in general.
