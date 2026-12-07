**Proof.** The Leibniz rule is additive in $\nabla$, so the difference of two connections is again a derivation, and adding a derivation to a connection gives a connection. This is all the affine structure needs.

*The difference is a derivation.* Let $\nabla_1, \nabla_2$ be [categorical connections](#def:categorical-connection) and put $\omega = \nabla_2 - \nabla_1$, a morphism $A \to A \otimes \Omega^1(A)$; forming it uses the $R$-linear structure on hom-sets. Both connections satisfy the same Leibniz rule, and the rule is additive in $\nabla$, so subtracting the two instances gives
$$
  \omega(ab)
  \;=\; \bigl(\nabla_2(a)\,b + a\,\nabla_2(b)\bigr) - \bigl(\nabla_1(a)\,b + a\,\nabla_1(b)\bigr)
  \;=\; \omega(a)\,b + a\,\omega(b).
$$
So $\omega$ lies in the $R$-module $\mathrm{Der}\bigl(A, A \otimes \Omega^1(A)\bigr)$ of morphisms satisfying the Leibniz rule. Conversely, adding such a derivation to a connection gives a connection, by the same additivity. The set of connections is therefore closed under the translations by $\mathrm{Der}(A, A \otimes \Omega^1(A))$, and any two connections differ by exactly one of them, which is the affine structure in the statement. Existence of at least one connection is the [existence result](#prop:categorical-connection-exists), so the space is nonempty.

*What the identification with $\Omega^1(A) \otimes \mathrm{Ad}(A)$ would need.* If $\Omega^1(A)$ is the universal first-order calculus, its universal property identifies $\mathrm{Der}(A, M)$ with the bimodule maps $\Omega^1(A) \to M$ for every bimodule $M$; here $M = A \otimes \Omega^1(A)$. Rewriting those bimodule maps as $\Omega^1(A) \otimes \mathrm{Ad}(A)$ needs further input, for instance that $\Omega^1(A)$ is finitely generated projective so that the hom can be written as a tensor product with a dual, and an identification of the resulting coefficient object with the adjoint object. Neither is established in this chapter, which is why the statement reads the difference as an $\mathrm{Ad}(A)$-valued $1$-form only where that identification is made.

The Lean declaration `QOU.CategoricalConnection.unique_up_to_gauge` proves a different and narrower fact: when the multiplication $\mu$ is an epimorphism, two connections with the same $1$-form object and the same right-hand side of the Leibniz rule are equal, because the rule fixes $\mu \circ \nabla$ and $\mu$ can be cancelled. It does not form differences of connections and does not state the affine structure. $\square$
