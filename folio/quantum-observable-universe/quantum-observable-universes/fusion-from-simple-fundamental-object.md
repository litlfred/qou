Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_0 \in \mathbf{C}$, let $V = \tau(V_0)$ be free with basis $e_0, e_1$, and let $q, r \in R^\times$. Suppose that $\tau(\beta_{V_0,V_0}) = r\,c_q$, where
$$
  c_q(e_i \otimes e_i) = q\, e_i \otimes e_i, \qquad c_q(e_0 \otimes e_1) = e_1 \otimes e_0, \qquad c_q(e_1 \otimes e_0) = e_0 \otimes e_1 + (q - q^{-1})\, e_1 \otimes e_0 ,
$$
and that $q^4 - 1$ is not a zero divisor. Put $v = e_0 \otimes e_1 - q^{-1} e_1 \otimes e_0$, and let $E \in \operatorname{End}(V \otimes V)$ be the map that sends $e_0 \otimes e_1$ to $v$, $e_1 \otimes e_0$ to $-q^{-1}v$, and $e_0 \otimes e_0$ and $e_1 \otimes e_1$ to $0$.

1. For every $f \in \operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0)$ there is exactly one pair $(s, t) \in R^2$ with $\tau(f) = s \cdot \mathrm{id} + t\, E$.
2. Consequently $\tau(f)$ commutes with the coaction of $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2))$ on $V \otimes V$, and with the coaction of $H$ for every homomorphism of algebras $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2)) \to H$.
3. Let $\mathbf{C}$ and $\tau$ be $R$-linear, let $\tau$ be injective on $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0)$, and let $\epsilon \colon V_0 \otimes V_0 \to \mathbf{1}$ and $\eta \colon \mathbf{1} \to V_0 \otimes V_0$ satisfy $\epsilon \circ \eta = \delta \cdot \mathrm{id}_{\mathbf{1}}$ with $\delta \in R^\times$. Then
$$
  \operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0) \cong R \times R
$$
as $R$-algebras, and $\eta \circ \epsilon$ corresponds to $(\delta, 0)$.

The braiding does all the work. No assumption is made on $\operatorname{End}_{\mathbf{C}}(V_0)$, and item 2 supplies the hypothesis on the coaction in the [fusion rule with semisimplicity](#prop:fusion-rule-semisimple). When $R$ is a domain, the condition on $q$ says that $q^2 \neq 1$, which is the two-strand chirality of a [quantum observable universe](#def:quantum-observable-universe), and that $q + q^{-1} \neq 0$.
