Let $(\mathbf{C}, \varTheta, G, \mathcal{S})$ be an archimedean :refterm[quantum observable universe]{#quantum-observable-universe} ([$\mathbb{C}$-quantum observable universe](#ex:c-quantum-observable-universe)) equipped with an :refterm[instanton]{#categorical-instanton} connection $A$ on the principal bundle $P$ and a metric $g$ on $\mathcal{S}$. One denotes the total space of $\mathcal{S}$ by $\widetilde{M} = \mathcal{S}$. Let $\nabla^A$ be the connection on $\mathcal{S}$ induced by $A$, let $\nabla^g$ be the Levi-Civita connection of the metric $g_M$ induced by $g$ on the base $M$, and let $P'$ be the frame bundle and $\mathcal{S}'$ the bundle of orthonormal frames of the first jet bundle $J^1 \mathcal{S}$. The data $(A, g)$ determine a canonical connection $A'$ on $P'$, namely the connection of the covariant derivative

$$
  \nabla' \;=\; \nabla^A \,\oplus\, \bigl(\nabla^g \otimes 1 + 1 \otimes \nabla^A\bigr)
  \quad\text{on}\quad
  J^1 \mathcal{S} \;\cong\; \mathcal{S} \oplus \bigl(T^*M \otimes \mathcal{S}\bigr),
$$

where the isomorphism is the splitting of the jet sequence $0 \to T^*M \otimes \mathcal{S} \to J^1\mathcal{S} \to \mathcal{S} \to 0$ given by $j^1_x s \mapsto (s(x), \nabla^A s(x))$. The connection $\nabla'$ preserves the metric $g \oplus (g_M^{-1} \otimes g)$ and so reduces to $\mathcal{S}'$. That $(\mathbf{C}, \tilde\varTheta, G, \mathcal{S}')$ satisfies the analytic conditions of an archimedean quantum observable universe is not asserted.

Dimension preservation is one of the **defining conditions** of a jet prolongation, not a consequence of the others: `prolonged` and `base` are independent data, so nothing forces their CR dimensions to agree except the condition itself. The statement returns that condition under a readable name and derives nothing. Read the statement as fixing what a prolongation *is*, not as a corollary of the construction.
