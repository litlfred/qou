A loop can be closed on its left or on its right. If a strand and its antiparticle keep the same time, both ways give the same number.

Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe), and let $\lambda \colon A \to \emptystrand$ be a map, for example an invariant integral. Let $j \colon B \to A$ be a morphism, and let $k = \lambda \circ \mu \circ (j \otimes j) \colon B \otimes B \to \emptystrand$ be the pairing $\lambda(ab)$ restricted to $B$. Suppose:

1. $k$ is perfect: there is $c \colon \emptystrand \to B \otimes B$ with which it satisfies both [snake identities](#def:snake-identity). So $B$ is its own antiparticle.
2. A turn can be moved across it, $k \circ (T_B \otimes \mathrm{id}_B) = k \circ (\mathrm{id}_B \otimes T_B)$.

Then for every $f \colon B \to B$
$$
  k \circ (f \otimes \mathrm{id}_B) \circ c \;=\; k \circ (\mathrm{id}_B \otimes f) \circ c .
$$

In a [quantum observable universe](#def:quantum-observable-universe) condition 2 follows from condition 1, by axiom W0.

The main case is a **finite truncation** $B = A_{\le J}$ of the aether, a subobject on which the pairing $\int ab$ of an integral is perfect. The aether itself need not be one: over a commutative ring, a coevaluation on all of $A$ would force $A$ to be finitely generated and projective \cite{pareigis1971}.
