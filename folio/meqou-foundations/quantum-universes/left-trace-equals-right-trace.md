A loop may be closed on its left or on its right. Whenever a strand and its antiparticle keep the same time, both closures yield the same scalar.

Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe), and let $\lambda \colon A \to \emptystrand$ be any morphism, for example an :refterm[invariant integral]{#invariant-integral}. Let $j \colon B \to A$ be a morphism, and let $k = \lambda \circ \mu \circ (j \otimes j) \colon B \otimes B \to \emptystrand$ be the pairing $\lambda(ab)$ restricted to $B$. Suppose:

1. $k$ is perfect: there exists a coevaluation $c \colon \emptystrand \to B \otimes B$ with which $k$ satisfies both [snake identities](#def:snake-identity), exhibiting $B$ as its own dual.
2. A turn slides across the pairing: $k \circ (T_B \otimes \mathrm{id}_B) = k \circ (\mathrm{id}_B \otimes T_B)$.

Then for every endomorphism $f \colon B \to B$,
$$
  k \circ (f \otimes \mathrm{id}_B) \circ c \;=\; k \circ (\mathrm{id}_B \otimes f) \circ c .
$$

In a :refterm[quantum observable universe]{#quantum-observable-universe}, condition 2 follows automatically from condition 1 by axiom W0.

The primary instance is a **finite truncation** $B = A_{\le J}$ of the :refterm[aether]{#meqou-annexes:aether}, a subobject on which the pairing $\int ab$ of an invariant integral is perfect. The full aether need not be a finite truncation: over a :refterm[commutative ring]{#meqou-annexes:commutative-ring}, a global coevaluation on $A$ would force $A$ to be finitely generated and projective \cite{pareigis1971}.
