Taking a formal adjoint is linear in the operator and reverses the order of a composite. The $q$-exterior derivative is a linear combination of two operators, $d$ and the composite $\varTheta \wedge \mathcal{L}_\xi$, with scalar coefficients $q^{-1}$ and $1 - q^{-1}$, so its adjoint is the same combination of their adjoints. This is the replacement rule of the [Reeb decomposition](#ex:reeb-decomposition) made precise.

*The three adjoint pairs.* With respect to the Tanaka–Webster pairing on compactly supported forms, the codifferential $\delta$ is the formal adjoint of $d$, the contraction $\iota_\xi$ is the formal adjoint of $\varTheta \wedge (\cdot)$, and $\mathcal{L}_\xi^*$ is by definition the formal adjoint of $\mathcal{L}_\xi$.

*The composite.* For forms $\alpha, \beta$, moving $\varTheta \wedge$ across the pairing and then $\mathcal{L}_\xi$ gives
$$
  \langle \varTheta \wedge \mathcal{L}_\xi\alpha, \beta \rangle_\varTheta = \langle \mathcal{L}_\xi\alpha, \iota_\xi\beta \rangle_\varTheta = \langle \alpha, \mathcal{L}_\xi^*\iota_\xi\beta \rangle_\varTheta .
$$
So the adjoint of $\varTheta \wedge \mathcal{L}_\xi$ is $\mathcal{L}_\xi^* \circ \iota_\xi$, with the order of the two factors reversed.

*The combination.* The pairing is bilinear and $q^{-1}$, $1 - q^{-1}$ are real scalars, so for the [$q$-exterior derivative](#def:categorical-q-ext-deriv)
$$
  \langle d_q\alpha, \beta \rangle_\varTheta = q^{-1}\langle d\alpha, \beta \rangle_\varTheta + (1 - q^{-1})\langle \varTheta \wedge \mathcal{L}_\xi\alpha, \beta \rangle_\varTheta = \bigl\langle \alpha,\ q^{-1}\delta\beta + (1 - q^{-1})\mathcal{L}_\xi^*\iota_\xi\beta \bigr\rangle_\varTheta ,
$$
which is the adjoint relation with $\delta_q$ given by the closed formula.

*Uniqueness.* If $\delta_q'$ also satisfies the adjoint relation, then $\langle \alpha, \delta_q\beta - \delta_q'\beta \rangle_\varTheta = 0$ for every compactly supported $\alpha$. The Tanaka–Webster pairing is non-degenerate on compactly supported forms, so $\delta_q\beta = \delta_q'\beta$.

The Lean declaration `QOU.QuantumGeometry.q_codifferential_formula` proves the formula for every module with a bilinear pairing and six linear operators satisfying the three adjointness relations above (the structure `ContactFormAlgebra`), with no axiom; uniqueness is `δq_unique` under an explicit non-degeneracy hypothesis. The three adjointness relations are inputs to that structure, so the geometric facts that $\delta$, $\iota_\xi$ and $\mathcal{L}_\xi^*$ are the adjoints of $d$, $\varTheta \wedge$ and $\mathcal{L}_\xi$ on a contact manifold are taken from the classical theory, not reproved. $\square$
