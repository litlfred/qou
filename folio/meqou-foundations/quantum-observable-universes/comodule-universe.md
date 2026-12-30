Let $R$ be a commutative ring, $s \in R$ a unit and $q = s^2$. Let $\mathbf{C}$ be the category of all right comodules of $\mathcal{O}_q(\mathrm{SU}(2))$ over $R$, with generators $(u_{ij})$, $i, j \in \{0, 1\}$, and let $\tau$ be the forgetful functor to $R$-modules. Let $A$ be the braided form of $\mathcal{O}_q(\mathrm{SU}(2))$: the same coalgebra, with the adjoint coaction $a \mapsto a_{(2)} \otimes S(a_{(1)})\, a_{(3)}$ and the transmuted product \cite{majid1995}. Let $V = R^2$, with the coaction $e_j \mapsto \sum_i e_i \otimes u_{ij}$.

1. Let $h$ be a two-sided invariant functional on $\mathcal{O}_q(\mathrm{SU}(2))$ with $h(1) = 1$. Then $(\mathbf{C}, A, \tau)$, with $h$ as Haar integral, has the algebraic structure of a [model of a quantum universe](#def:quantum-universe-model): $\mathbf{C}$ is $R$-linear, balanced and braided, $A$ is a Hopf–Haar object of $\mathbf{C}$ with a frame coaction on every object, $\tau$ is faithful, linear and strong monoidal, $\mathrm{End}(\emptystrand) = R$, and the product of $A$ has a kernel.
2. Suppose that $R$ is nonzero and Noetherian and that every $q^n - 1$, $n \geq 1$, is a unit of $R$. Then $h$ exists, and $(\mathbf{C}, A, \tau)$ with fundamental object $V$ satisfies axioms N0 to N2 and W0 to W3 of a [quantum observable universe](#def:quantum-observable-universe). The volume form $\omega \colon V \otimes V \to \emptystrand$ is
$$
  \omega(e_0 \otimes e_1) = 1, \qquad \omega(e_1 \otimes e_0) = -q, \qquad \omega(e_0 \otimes e_0) = \omega(e_1 \otimes e_1) = 0,
$$
and the time operator acts on $V$ by the scalar $s^3$.

For example, $R = \mathbb{Q}$ and $s = 2$ satisfy the hypotheses of item 2.

**Remark.** The other conditions on a [quantum universe](#def:quantum-universe) and on its [models](#def:quantum-universe-model) are met as follows. The frame is universal, and time can be moved across every pairing, so an antiparticle keeps the time of its particle. Both hold over [every commutative ring](#prop:oq-su2-universal-frame). The vacuum rings on causal prefixes are [one copy of $R$ for each connected component](#prop:component-vacuum-sheaf), and with this choice chirality descent holds. The finite truncations are the [levels of $A$](#thm:aether-filtration). So under the hypotheses of item 2 $(\mathbf{C}, A, \tau)$ is a quantum observable universe in the full sense, with a universal frame. The Haar pairing is perfect on each level, so the left and right traces of an endomorphism of a level in $\mathbf{C}$ [agree](#prop:left-trace-equals-right-trace).

**Remark.** Measurability, the condition $c_1 = c_2 = 0$, refers to a realisation of the adjoint object as a bundle and is not part of the statement ([measurability condition](#lem:qou-exists-axiom-3)).
