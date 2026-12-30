Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_{\mathrm f} \in \mathbf{C}$, let $V = \tau(V_{\mathrm f})$ be free with basis $e_0, e_1$, and let $q, r \in R^\times$. Suppose that $\tau(\beta_{V_{\mathrm f},V_{\mathrm f}}) = r\,c_q$, where
$$
  c_q(e_i \otimes e_i) = q\, e_i \otimes e_i, \qquad c_q(e_0 \otimes e_1) = e_1 \otimes e_0, \qquad c_q(e_1 \otimes e_0) = e_0 \otimes e_1 + (q - q^{-1})\, e_1 \otimes e_0 ,
$$
and that $q^2 - 1$ is not a zero divisor. Put $v = e_0 \otimes e_1 - q^{-1} e_1 \otimes e_0$, and let $E \in \operatorname{End}(V \otimes V)$ be the map that sends $e_0 \otimes e_1$ to $v$, $e_1 \otimes e_0$ to $-q^{-1}v$, and $e_0 \otimes e_0$ and $e_1 \otimes e_1$ to $0$.

1. For every $f \in \operatorname{End}_{\mathbf{C}}(V_{\mathrm f} \otimes V_{\mathrm f})$ there is exactly one pair $(s, t) \in R^2$ with $\tau(f) = s \cdot \mathrm{id} + t\, E$.
2. Consequently $\tau(f)$ commutes with the coaction $e_i \otimes e_j \mapsto \sum_{k,l} e_k \otimes e_l \otimes u_{ki}u_{lj}$ of $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2))$ on $V \otimes V$, where $u$ is the matrix of generators, and with the coaction of $H$ for every homomorphism of algebras $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2)) \to H$.
3. Let $\mathbf{C}$ and $\tau$ be $R$-linear, let $\tau$ be injective on $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f} \otimes V_{\mathrm f})$, and let $\epsilon \colon V_{\mathrm f} \otimes V_{\mathrm f} \to \emptystrand$ and $\eta \colon \emptystrand \to V_{\mathrm f} \otimes V_{\mathrm f}$ satisfy $\epsilon \circ \eta = \delta \cdot \mathrm{id}_{\emptystrand}$ with $\delta \in R^\times$. Then
$$
  \operatorname{End}_{\mathbf{C}}(V_{\mathrm f} \otimes V_{\mathrm f}) \cong R \times R
$$
as $R$-algebras, and $\eta \circ \epsilon$ corresponds to $(\delta, 0)$.

The braiding does all the work. No assumption is made on $\operatorname{End}_{\mathbf{C}}(V_{\mathrm f})$. Item 2 supplies the hypothesis on the coaction in the [fusion rule with semisimplicity](#prop:fusion-rule-semisimple) whenever the coend $H$ there receives a homomorphism of algebras from $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2))$ under which its coaction on $V$ is the image of this one. When $R$ is a domain, the condition on $q$ says that $q^2 \neq 1$. It implies the two-strand chirality of a [quantum observable universe](#def:quantum-observable-universe), that is $(r\,c_q)^2 \neq \mathrm{id}$, and is equivalent to it when $r^2 = 1$.
