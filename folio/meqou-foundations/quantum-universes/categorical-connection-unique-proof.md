The Leibniz rule is linear in $\nabla$. Its solutions are therefore closed under sums, differences and scalars, and this is the whole of the affine structure.

*Item 1.* The rule reads $\omega \circ \mu = (\text{left action}) \circ (1 \otimes \omega) + (\text{right action}) \circ (\omega \otimes 1)$. Composition and $\otimes$ are additive, so sums of solutions are solutions, and so is $0$. For scalars, the action $r_X$ of $r \in R$ is natural in $X$: $f \circ r_X = r_Y \circ f$ for every $f \colon X \to Y$. It follows that $R$ acts on morphisms, additively and compatibly with composition. On a tensor product, $r_{X \otimes Y} = r_X \otimes 1$ by the coherence of the unit, and also $r_{X \otimes Y} = 1 \otimes r_Y$, because the braiding $X \otimes Y \cong Y \otimes X$ is natural and exchanges the two factors. This is the one place where the braiding is used. Now let $\omega$ be a derivation. By naturality $\omega \circ r_A \circ \mu = \omega \circ \mu \circ r_{A \otimes A}$. Expand $\omega \circ \mu$ by the Leibniz rule. In the first summand write $r_{A \otimes A} = 1 \otimes r_A$, and in the second $r_{A \otimes A} = r_A \otimes 1$. The result is the Leibniz rule for $\omega \circ r_A = r\,\omega$.

*Item 2.* Let $\nabla_1, \nabla_2$ be [categorical connections](#def:categorical-connection) and put $\omega = \nabla_2 - \nabla_1$. Subtracting the two Leibniz rules gives
$$
  \omega(ab)
  \;=\; \bigl(\nabla_2(a)\,b + a\,\nabla_2(b)\bigr) - \bigl(\nabla_1(a)\,b + a\,\nabla_1(b)\bigr)
  \;=\; \omega(a)\,b + a\,\omega(b),
$$
so $\omega$ is a derivation, and it is the only morphism with $\nabla_2 = \nabla_1 + \omega$. Conversely, adding a derivation to a connection gives a connection, by the same additivity.

*The space is nonempty.* The zero morphism satisfies the Leibniz rule, so it is a connection, and with it as origin the connections are the derivations themselves. More useful connections exist as well: for a commutative algebra those of the [existence result](#prop:categorical-connection-exists), and for any algebra object whose multiplication has a kernel the differential $d$ of the [universal first-order calculus](#prop:categorical-connection-exists-braided), which is a connection in the bimodule sense and is nonzero as soon as that calculus is.

*Other bimodules.* The argument uses only the two actions of $A$ on the target, so it holds for every bimodule object. $A \otimes \Omega^1(A)$ is one, with left action by multiplication and right action by moving $b$ past $\Omega^1(A)$ with the braiding and then multiplying.

*What the identification with $\Omega^1(A) \otimes \mathrm{Ad}(A)$ would need.* If $\Omega^1(A)$ is the universal first-order calculus, its universal property identifies $\mathrm{Der}(A, M)$ with the bimodule maps $\Omega^1(A) \to M$ for every bimodule $M$; here $M = A \otimes \Omega^1(A)$. Rewriting those bimodule maps as $\Omega^1(A) \otimes \mathrm{Ad}(A)$ needs further input, for instance that $\Omega^1(A)$ is finitely generated projective so that the hom can be written as a tensor product with a dual, and an identification of the resulting coefficient object with the adjoint object. Neither is established in this chapter, which is why the statement reads the difference as an $\mathrm{Ad}(A)$-valued $1$-form only where that identification is made. $\square$
