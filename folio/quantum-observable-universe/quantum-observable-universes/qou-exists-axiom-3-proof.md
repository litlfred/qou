*Proof.* The lemma transports a classical fact through the fibre functor. Categorical Chern classes are defined by applying $\tau$ and taking the Chern classes of the resulting vector bundle, $c_i(X) := c_i(\tau(X))$, so any statement about $c_i(\mathrm{Ad}(A))$ is a statement about the bundle $\tau(\mathrm{Ad}(A))$.

Chern classes depend only on the isomorphism class of a complex vector bundle: an isomorphism of bundles pulls back the classifying map up to homotopy, and the classes are pulled back from the classifying space. The hypothesis $\tau(\mathrm{Ad}(A)) \cong \mathrm{Ad}(P)$ therefore gives

$$
  c_i(\mathrm{Ad}(A)) = c_i(\tau(\mathrm{Ad}(A))) = c_i(\mathrm{Ad}(P)), \qquad i = 1, 2 .
$$

Each categorical class is zero exactly when the corresponding classical class is zero, so the categorical classes vanish if and only if $c_1(\mathrm{Ad}(P)) = c_2(\mathrm{Ad}(P)) = 0$. This is all the lemma asserts; the vanishing itself is the content of axiom (3), not a consequence of the argument.

The replacement described after the statement concerns the opposite case, $c_2(\mathrm{Ad}(P)) \neq 0$, and is not used here. There the base category becomes the modular tensor category $\mathbf{Rep}_k(\widehat{\mathfrak{g}})$ at level $k = \langle c_2, [M] \rangle$, the semisimple quotient of tilting modules of $U_q(\mathfrak{g})$ at the root of unity $q = e^{\pi i/(k + h^\vee)}$ \cite{reshetikhin1991}. Under the vanishing hypothesis of the lemma no such quotient is taken, and $q$ is not restricted. In particular the generic-$q$ case is not the member $k = 0$ of that family, since $e^{\pi i/h^\vee}$ is itself a root of unity.

The Lean theorem `exists_axiom_3_chern` proves the transport for any functor $\tau$ and any isomorphism invariant $c$: $\tau(\mathrm{Ad}(A)) \cong \mathrm{Ad}(P)$ gives $c(\mathrm{Ad}(A)) = c(\mathrm{Ad}(P))$, and the two vanish together. That Chern classes are isomorphism invariants is the cited input. $\square$
