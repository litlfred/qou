The categorical mass descends to the Iwahori–Hecke algebra. The single-level categorical mass is defined as the Markov trace of the braid.

**Statement**

*Let $K$ be a field of characteristic zero and $q \in K$ non-zero and not a root of unity. Let $\int \colon H_n(K, q) \to K$ be the Jones–Markov trace at $z = q^3/(q^2+1)$, let $\mathrm{rad} = \{x : \int xy = 0 \text{ for all } y\}$ be the radical of its pairing (a two-sided ideal, by cyclicity), and put $A := H_n(K, q)/\mathrm{rad}$, on which $\int$ descends to $\int_A$. For $n \geq 2$:*

1. *the pairing $(x, y) \mapsto \int_A xy$ is non-degenerate on $A$, so $(A, \int_A)$ is a Frobenius algebra;*
2. *$\int_A$ is not an algebra homomorphism $A \to K$, so it is not the counit of any bialgebra structure on $A$.*

*For $n \geq 3$ the quotient is necessary:*

3. *the pairing $(x, y) \mapsto \int xy$ is degenerate on $H_n(K, q)$ itself; a witness is the central idempotent of the three-row shape $(n-2, 1, 1)$, whose Ocneanu weight vanishes at this $z$.*

*Let $(\mathbf{C}, A, \tau)$ form a [model of a quantum universe](#meqou-foundations:def:quantum-universe-model) over $K$ in which $A$ carries the descended Frobenius [invariant integral](#meqou-foundations:def:quantum-universe) $\int_A \colon A \to K$, and let $\varrho \colon \emptystrand \to A$ form a closed cycle representing the knot $\mathcal{K}$ with braid representative $\beta_\mathcal{K} \in B_n$. The single-level categorical mass is defined by*

$$
  \mathfrak{m}_{q,\mathcal{K}}\big|_{\text{single level}}
  \;:=\; \int_A \rho(\beta_\mathcal{K}) \;\in\; K,
$$

*where $\rho(\beta_\mathcal{K})$ denotes the image of the braid in $A$ under $\sigma_i \mapsto T_i$.*
