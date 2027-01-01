Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) with recursive brane tower $\{A_n\}_{n \geq 0}$ ([recursive brane tower](#def:recursive-brane-tower)) of Frobenius--Hopf objects $A_n$ and :refterm[aether deformation parameter]{#aether-parameter} $q$. Let $\mathfrak{G}_n$ be gerbes on the underlying site $\mathcal{S}$ banded by a sheaf of abelian groups $\mathcal{B}$. Let $\{U_i\}$ be a covering of $\mathcal{S}$ trivialising every level of the tower. The **:defterm[quantum lifting triple]{#yekutieli-triple}** at level $n$ over an intersection $U_i \cap U_j$ is the datum $(x_{ij}^{(n)}, g_{ij}^{(n)}, a_{ij}^{(n)})$, where:

1. **Objects.** $x_i^{(n)} \in \mathrm{Ob}(\mathfrak{G}_n|_{U_i})$ are local trivialisations of the Frobenius--Hopf object $A_n$.
2. **$1$-morphisms.** $g_{ij}^{(n)} \colon x_i^{(n)} \to x_j^{(n)}$ are the transition automorphisms in $\mathrm{Aut}_{\mathbf{C}}(A_n|_{U_i \cap U_j})$.
3. **$2$-morphisms.** $a_{ij}^{(n)} \colon g_{ij}^{(n)} \Rightarrow g_{ij}^{(n+1)}$ are the deformation parameters living in the band $\mathcal{B}$.

The gerbes $\mathfrak{G}_n$ are given data, not supplied by the tower ([quantum characteristic classes](#def:quantum-characteristic-classes)).
