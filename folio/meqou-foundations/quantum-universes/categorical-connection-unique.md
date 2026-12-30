*Let $A$ and $\Omega^1(A)$ be as in the definition of a [categorical connection](#def:categorical-connection), with $R = \mathrm{End}_{\mathbf{C}}(\emptystrand)$, and let $\mathrm{Der}\bigl(A, A \otimes \Omega^1(A)\bigr)$ be the set of morphisms $\omega \colon A \to A \otimes \Omega^1(A)$ with $\omega(ab) = \omega(a) \cdot b + a \cdot \omega(b)$. An element $r$ of $R$ acts on a morphism $f \colon X \to Y$ by $r f = f \circ r_X$, where $r_X \colon X \cong \emptystrand \otimes X \xrightarrow{\,r \otimes 1\,} \emptystrand \otimes X \cong X$.*

1. *$\mathrm{Der}\bigl(A, A \otimes \Omega^1(A)\bigr)$ is an $R$-submodule of the $R$-module of all morphisms $A \to A \otimes \Omega^1(A)$.*
2. *Two categorical connections $\nabla_1, \nabla_2$ on $A$ differ by exactly one derivation:*
$$
  \nabla_2 - \nabla_1 \;\in\; \mathrm{Der}\bigl(A, A \otimes \Omega^1(A)\bigr),
$$
*and adding a derivation to a categorical connection gives a categorical connection. So the categorical connections form a nonempty affine space over this $R$-module.*

*The same holds with $A \otimes \Omega^1(A)$ replaced by any $A$-bimodule object.*

The zero morphism satisfies the Leibniz rule, so a categorical connection on $A$ is the same thing as a derivation $A \to A \otimes \Omega^1(A)$, and the affine space is the module itself. A connection is thus unique only up to translation by a derivation. The difference is a categorical gauge potential: wherever $\mathrm{Der}(A, A \otimes \Omega^1(A))$ is identified with $\Omega^1(A) \otimes \mathrm{Ad}(A)$, it is an $\mathrm{Ad}(A)$-valued $1$-form.
