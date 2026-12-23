Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_0 \in \mathbf{C}$ with $V = \tau(V_0)$ free of rank two. Let $\eta \colon \mathbf{1} \to V_0 \otimes V_0$ and $\epsilon \colon V_0 \otimes V_0 \to \mathbf{1}$ satisfy the [snake identity](#def:snake-identity) $(\mathrm{id} \otimes \epsilon) \circ (\eta \otimes \mathrm{id}) = \mathrm{id}_{V_0}$, let $\delta \in R$ be the transcription of the loop $\epsilon \circ \eta$, and put $e = \eta \circ \epsilon$. Suppose that
$$
  \tau(\beta_{V_0,V_0}) = a \cdot \mathrm{id}_{V \otimes V} + b \cdot \tau(e), \qquad a, b \in R ,
$$
and that $\delta(\delta^2 - 4)$ is not a zero divisor in $R$.

1. For every $f \in \operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0)$ there is exactly one pair $(s, t) \in R^2$ with $\tau(f) = s \cdot \mathrm{id} + t \cdot \tau(e)$.
2. Let $\mathbf{C}$ and $\tau$ be $R$-linear, and let $\tau$ be injective on $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0)$. Then $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0) = R \cdot \mathrm{id} \oplus R \cdot e$, free of rank two.
3. If in addition $\epsilon \circ \eta = \delta \cdot \mathrm{id}_{\mathbf{1}}$ and $\delta$ is a unit, then $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0) \cong R \times R$ as $R$-algebras, and $e$ corresponds to $(\delta, 0)$.

This is the two-strand companion of the [theorem on the Kauffman crossing](#thm:kauffman-crossing), where only the scalars are left on one strand. No basis of $V$ is singled out, and nothing is assumed about the shape of $\epsilon$. When the crossing is a multiple $r\,c_q$ of the standard rank-two braiding in some basis, item 1 gives the same maps as the [theorem on two fundamental strands](#thm:fusion-from-simple-fundamental-object). The hypotheses on the parameter agree too: for $\delta = -(q + q^{-1})$,
$$
  \delta(\delta^2 - 4) = -q^{-3}\,(q^2 + 1)(q^2 - 1)^2 ,
$$
which is a zero divisor if and only if $q^4 - 1$ is one.

**The case $\delta^2 = 4$ must be excluded.** Let $\mathbf{C}$ be the category of $R$-modules with the flip as braiding, let $\tau$ be the identity and $V_0 = R^2$, with $\epsilon(x \otimes y) = x_0 y_1 - x_1 y_0$ and $\eta(1) = e_1 \otimes e_0 - e_0 \otimes e_1$. The flip is $\mathrm{id} + \eta \circ \epsilon$ and $\delta = -2$. Here $\operatorname{End}(V_0 \otimes V_0)$ is the ring of all $4 \times 4$ matrices, which is free of rank $16$.
