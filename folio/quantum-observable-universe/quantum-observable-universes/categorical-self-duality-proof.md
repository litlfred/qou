**Proof.** The idea is the Bogomolny argument \cite{belavin-polyakov-schwartz-tyupkin1975}: split the curvature into its self-dual and anti-self-dual parts, and observe that the action and the topological term are two different combinations of the same two squared norms. Their difference is then a non-negative multiple of the anti-self-dual part, which gives both the bound and the case of equality.

*Splitting the curvature.* The Hodge operator $\star_q$ on $2$-forms squares to the identity, so it has eigenvalues $\pm 1$ and the projections $P^{\pm} = \tfrac12(1 \pm \star_q)$ split every $2$-form as $F_\nabla = F_\nabla^+ + F_\nabla^-$ with $\star_q F_\nabla^{\pm} = \pm F_\nabla^{\pm}$. In the dagger category the pairing $(\alpha, \beta) \mapsto \int_A(\alpha^* \cdot \beta)$ is positive definite, and $\star_q$ is self-adjoint for it, so the two eigenspaces are orthogonal. Write $|\alpha|^2 = \int_A(\alpha^* \cdot \alpha) \geq 0$.

*Two combinations of the same norms.* The action pairs $F_\nabla$ with itself, so by orthogonality $S[\nabla] = |F_\nabla^+|^2 + |F_\nabla^-|^2$. The topological term pairs $F_\nabla$ with $\star_q F_\nabla = F_\nabla^+ - F_\nabla^-$, so $\int_A(F_\nabla \wedge_q F_\nabla) = |F_\nabla^+|^2 - |F_\nabla^-|^2$. Subtracting,

$$
  S[\nabla]
  =  2\,|F_\nabla^-|^2
        + \int_A(F_\nabla \wedge_q F_\nabla).
$$

*The bound and its equality case.* The topological term depends only on the class $[F_\nabla] \in \Omega^2(A)/\mathrm{exact}$, because $\int_A$ annihilates exact forms; so within a fixed class it is a constant. The remaining term $2|F_\nabla^-|^2$ is non-negative, so $S[\nabla] \geq \int_A(F_\nabla \wedge_q F_\nabla)$ on the class. Equality holds exactly when $|F_\nabla^-|^2 = 0$, and positive definiteness turns this into $F_\nabla^- = 0$, which is the defining condition of an [instanton](#def:categorical-instanton).

*Scope.* The argument says nothing about critical points that do not reach the bound, which is why the statement excludes them; classically, non-self-dual critical points of the Yang–Mills functional exist. The argument uses three structural inputs: $\star_q^2 = 1$ on $2$-forms, self-adjointness of $\star_q$ for the positive-definite pairing, and the vanishing of $\int_A$ on exact forms. The Lean theorem `QOU.CategoricalSelfDuality.Bogomolny.categorical_self_duality` proves the bound and the equality case over an ordered commutative ring: with a symmetric positive-definite pairing preserved by $\star_q$ and $F = F^+ + F^-$, $\star_q F^\pm = \pm F^\pm$, the two parts are orthogonal, $S - \int F\wedge_q F = 2\langle F^-, F^-\rangle \geq 0$, and equality holds exactly when $F^- = 0$. $\square$
