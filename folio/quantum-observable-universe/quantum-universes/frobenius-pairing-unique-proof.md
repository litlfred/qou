The idea is that a non-degenerate form identifies the algebra with its dual, so any second form is the first one twisted by a unique element $a$ of the algebra. Symmetry of both forms forces $a$ to commute with everything, and centrality of the algebra then makes $a$ a scalar.

Write $\lambda_i := \tau\bigl(\int_A^{(i)}\bigr) \colon B \to R$, using $\tau(\mathbf{1}) = R$. Non-degeneracy of $\lambda_1$ means that $B \to B^{*}$, $a \mapsto \lambda_1(a\,\cdot\,)$, is an isomorphism of $R$-modules ($B$ is finitely generated projective). Hence there is a unique $a \in B$ with $\lambda_2(x) = \lambda_1(a x)$ for all $x \in B$; since $\lambda_2$ is also non-degenerate, the same argument with the roles exchanged gives $a' \in B$ with $\lambda_1(x) = \lambda_2(a' x) = \lambda_1(a a' x)$, so $a a' = 1$ by uniqueness, and likewise $a' a = 1$.

Symmetry of both forms gives, for all $x, y \in B$,

$$
  \lambda_1(a x y) = \lambda_2(x y) = \lambda_2(y x) = \lambda_1(a y x) = \lambda_1(x a y),
$$

the last step by symmetry of $\lambda_1$. Thus $\lambda_1\bigl((a x - x a) y\bigr) = 0$ for every $y$, and non-degeneracy gives $a x = x a$. So $a \in Z(B) = R \cdot 1_B$, say $a = c \cdot 1_B$. The same argument with the two forms exchanged shows that $a'$ is central, $a' = d \cdot 1_B$. Then $(cd - 1)\cdot 1_B = a a' - 1 = 0$; the structure map $R \to Z(B)$ is an isomorphism by hypothesis, in particular injective, so $cd = 1$ and $c \in R^{\times}$.

Therefore $\lambda_2(x) = \lambda_1(c x) = c\,\lambda_1(x)$ for every $x$, that is, $\tau\bigl(\int_A^{(2)}\bigr) = c\,\tau\bigl(\int_A^{(1)}\bigr)$. This is the first claim. For the second, $c\,\tau\bigl(\int_A^{(1)}\bigr) = \tau\bigl(c \int_A^{(1)}\bigr)$, using that $\tau$ is $R$-linear and $\mathrm{End}_{\mathbf{C}}(\mathbf{1}) \cong R$, and faithfulness of $\tau$ on morphisms $A \to \mathbf{1}$ gives $\int_A^{(2)} = c \int_A^{(1)}$, with $c \in \mathrm{Aut}_{\mathbf{C}}(\mathbf{1})$. Composing with $\mu$ gives $\langle\cdot,\cdot\rangle_2 = c\,\langle\cdot,\cdot\rangle_1$. The two hypotheses enter at separate points: symmetry is what makes $a$ commute with every $x$, and centrality is what turns a commuting element into a scalar. The counterexamples break exactly one of these steps each. They follow from $\mathrm{tr}(a\,xy) \neq \mathrm{tr}(a\,yx)$ for suitable $x, y$ when $a$ is not central, and from a direct check for $R \times R$. $\square$
