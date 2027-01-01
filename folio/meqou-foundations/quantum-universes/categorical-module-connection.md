Let $(\mathbf{C}, A, \tau)$ be a :refterm[quantum universe]{#quantum-universe} over $R$ with differential forms $\Omega^1(A)$ ([higher forms](#def:higher-forms)), and let $\nabla \colon A \to A \otimes \Omega^1(A)$ be a :refterm[categorical connection]{#categorical-connection}. Let $E$ be a left $A$-module object, with action $\rho_E \colon A \otimes E \to E$, written $a \cdot s$.

A **:defterm[categorical module connection]{#categorical-module-connection}** on $E$ is a morphism $\nabla_E \colon E \to E \otimes \Omega^1(A)$ satisfying the one-sided Leibniz rule
$$
  \nabla_E(a \cdot s) = \nabla(a) \cdot s + a \cdot \nabla_E(s).
$$
In the first term the element $s$ is moved past the one-form by the braiding, so as a morphism $A \otimes E \to E \otimes \Omega^1(A)$ the rule reads
$$
  \nabla_E \circ \rho_E
  = (\rho_E \otimes 1) \circ \alpha^{-1} \circ \bigl(1_A \otimes \beta_{\Omega^1(A), E}\bigr) \circ \alpha \circ (\nabla \otimes 1_E)
  + (\rho_E \otimes 1) \circ \alpha^{-1} \circ (1_A \otimes \nabla_E).
$$

The regular module $E = A$, with $\rho_E = \mu$ and $\nabla_E = \nabla$, is the categorical connection itself, whose Leibniz rule is two-sided. Being two-sided is a real restriction: putting $a = b = 1$ in it gives $\nabla(1) = 2\nabla(1)$, so $\nabla \circ \eta = 0$, and a connection on $A$ cannot be shifted by a one-form ([twist proposition](#prop:module-connection-twist)). For a one-form $a \colon \emptystrand \to \Omega^1(A)$ the **twist** of $\nabla_E$ by $a$ is
$$
  \nabla_E^{a}(s) = \nabla_E(s) + s \otimes a .
$$
It acts on the whole module $E$. On a line bundle over a manifold, $\nabla_E^{a} = d + a$ is the covariant derivative of a gauge potential $a$, and on a cell complex it is the edge phase of a lattice gauge field.
