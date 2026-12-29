*Let $\mathbf{C}$ be a braided monoidal category whose hom-sets are abelian groups, with composition and the tensor product additive in each variable. Let $A$ be an algebra object with multiplication $\mu$ and unit $\eta$, let $\Omega$ be an object, and let $d \colon A \to A \otimes \Omega$ be a morphism. Then:*

1. *(The unit is flat.) If $d$ satisfies the two-sided Leibniz rule $d(ab) = d(a)\cdot b + a \cdot d(b)$, then $d \circ \eta = 0$.*
2. *(Twists of module connections.) If $\nabla_E$ is a [module connection](#def:categorical-module-connection) on a left $A$-module $E$ relative to $d$, then for every one-form $a \colon \emptystrand \to \Omega$ the twist $\nabla_E^{a}(s) = \nabla_E(s) + s \otimes a$ is again a module connection on $E$ relative to $d$.*
3. *(No twist on the algebra.) If $d$ and its twist $d^{a}$ on the regular module both satisfy the two-sided Leibniz rule, then $\eta \otimes a = 0$. If moreover $A$ has a morphism $\varepsilon \colon A \to \emptystrand$ with $\varepsilon \circ \eta = 1$, then $a = 0$.*
4. *(The twisted Reeb term.) Let $\iota \colon \Omega \to A$ be an interior product and $r \colon E \otimes A \to E$ a right action, and put $P(\nabla_E) = r \circ (1_E \otimes \iota) \circ \nabla_E$. Then*
$$
  P(\nabla_E^{a}) = P(\nabla_E) + r \circ \bigl(1_E \otimes \iota(a)\bigr) \circ \rho_E^{-1},
$$
*where $\rho_E \colon E \otimes \emptystrand \to E$ is the right unitor: the twist adds right multiplication by the element $\iota(a)$ of $A$. If $\mathbf{C}$ is $R$-linear and $q \in R$ is a unit, the operator $q^{-1}N + (1 - q^{-1})P(\nabla_E)$ of the [categorical Dirac operator](#def:categorical-dirac-operator), with the same representative $N$, changes under the twist by $(1 - q^{-1})$ times that right multiplication.*

So a twist by a one-form is carried by a module, never by the algebra itself. A Frobenius–Hopf object has such an $\varepsilon$, its counit, so on $A$ item 3 leaves only the untwisted connection.
