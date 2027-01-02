Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) over a commutative ring $R$, with :refterm[recursive brane tower]{#recursive-brane-tower} $\{A_n\}_{n \geq 0}$ and :refterm[aether deformation parameter]{#aether-parameter} $q$. Let $\tau \colon \mathcal{A}_\infty \to R$ be the vacuum state ([vacuum state](#prop:vacuum-state)), which exists under that proposition's hypotheses, including (H): ascent preserves units and retraction preserves counits. Assume (C): the restrictions of an observable satisfy $a|_n = \mathfrak{d}_{n+1}(a|_{n+1})$ for every $n$. A *weak equivalence* between :refterm[brane]{#meqou-annexes:brane} levels $n$ and $m$ is a zigzag of descent and prolongation maps between adjacent levels:

$$
  \mathrm{End}_{\mathbf{C}}(A_n)
  \xleftarrow{\mathfrak{d}}
  \mathrm{End}_{\mathbf{C}}(A_{k_1})
  \xrightarrow{\ell}
  \cdots
  \xrightarrow{\ell}
  \mathrm{End}_{\mathbf{C}}(A_m),
$$

where $\ell(\varphi) = \ell \circ \varphi \circ r$ is prolongation on endomorphisms.

For every observable $a \in \mathcal{A}_\infty$, the expectation value is invariant under weak equivalence:

$$
  \tau\!\bigl(\iota_n(a|_n)\bigr)
  = 
  \tau\!\bigl(\iota_m(a|_m)\bigr),
$$

where $\iota_n \colon \mathrm{End}_{\mathbf{C}}(A_n) \to \mathcal{A}_\infty$ is the canonical map to the direct limit and $a|_n$ restricts $a$ to level $n$.
