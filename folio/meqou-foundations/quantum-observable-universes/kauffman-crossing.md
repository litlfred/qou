Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_0 \in \mathbf{C}$ with $V = \tau(V_0)$ free of rank two. Let $\eta \colon \emptystrand \to V_0 \otimes V_0$ and $\epsilon \colon V_0 \otimes V_0 \to \emptystrand$ satisfy the [snake identity](#def:snake-identity) $(\mathrm{id} \otimes \epsilon) \circ (\eta \otimes \mathrm{id}) = \mathrm{id}_{V_0}$, and let $\delta \in R$ be the transcription of the loop $\epsilon \circ \eta$. Suppose that
$$
  \tau(\beta_{V_0,V_0}) = a \cdot \mathrm{id}_{V \otimes V} + b \cdot \tau(\eta \circ \epsilon), \qquad a, b \in R .
$$

1. $a b = 1$ and $\delta = -(a^2 + a^{-2})$. So $a^2$ is a root of $x^2 + \delta x + 1$, and it has the unit square root $a$ in $R$.
2. Suppose that $\delta^2 - 4$ is not a zero divisor. Then for every $f \in \operatorname{End}_{\mathbf{C}}(V_0)$ there is exactly one $s \in R$ with $\tau(f) = s \cdot \mathrm{id}_V$. If also $\mathbf{C}$ and $\tau$ are $R$-linear and $\tau$ is injective on $\operatorname{End}_{\mathbf{C}}(V_0)$, then $\operatorname{End}_{\mathbf{C}}(V_0) = R \cdot \mathrm{id}_{V_0} \cong R$.
3. Suppose instead only that $\tau(\beta_{V_0,V_0}) = r\,c_q$ in some basis of $V$, where $q, r \in R^\times$, $c_q$ is the [standard rank-two braiding](#thm:vacuum-ring-sqrt-q), and $q^2 - 1$ is not a zero divisor. Then the braiding has the form above, with $a = r q$ and $b = r$.

The crossing of item 1 is the crossing $A + A^{-1} e$ of the Kauffman bracket, with $A = a$. There the relations $A B = 1$ and $\delta = -A^2 - A^{-2}$ are imposed to make the bracket invariant under the second Reidemeister move \cite[Lemma 2.3]{kauffman1987}. Here they follow from the naturality of the braiding on the cup.

No basis of $V$ is singled out in items 1 and 2, and nothing is assumed about the shape of $\epsilon$. Item 3 shows that the hypothesis covers the braiding for which the [square root of $q$](#thm:vacuum-ring-sqrt-q) and the [simplicity of $V_0$](#thm:fundamental-object-simple) are stated. For $\delta = -(q + q^{-1})$ the element $\delta^2 - 4 = (q - q^{-1})^2$ is not a zero divisor if and only if $q^2 - 1$ is not one.

**The condition in item 2 is needed.** Let $\mathbf{C}$ be the category of $R$-modules with the flip as braiding and let $\tau$ be the identity. Let $V_0 = R^2$, let $\epsilon(x \otimes y) = x_0 y_1 - x_1 y_0$ and let $\eta(1) = e_1 \otimes e_0 - e_0 \otimes e_1$. The snake identity holds, and the flip is $\mathrm{id} + \eta \circ \epsilon$, so $a = b = 1$ and $\delta = -2$. Here $\delta^2 - 4 = 0$, and $\operatorname{End}(V_0)$ is the ring of all $2 \times 2$ matrices.
