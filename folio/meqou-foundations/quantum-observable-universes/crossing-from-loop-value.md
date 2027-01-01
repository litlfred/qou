Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_0 \in \mathbf{C}$ with $V = \tau(V_0)$ free of rank two. Let $\eta \colon \emptystrand \to V_0 \otimes V_0$ and $\epsilon \colon V_0 \otimes V_0 \to \emptystrand$ satisfy the [snake identity](#def:snake-identity) $(\mathrm{id} \otimes \epsilon) \circ (\eta \otimes \mathrm{id}) = \mathrm{id}_{V_0}$, let $\delta \in R$ be the transcription of the loop $\epsilon \circ \eta$, and put $e = \eta \circ \epsilon$. Suppose that

- the form is an eigenvector of the crossing: $\tau(\epsilon \circ \beta_{V_0,V_0}) = \lambda \cdot \tau(\epsilon)$ for some $\lambda \in R$;
- $\delta^2 - 4$ is not a zero divisor in $R$.

1. There is exactly one pair $(a, b) \in R^2$ with
$$
  \tau(\beta_{V_0,V_0}) = a \cdot \mathrm{id}_{V \otimes V} + b \cdot \tau(e) ,
$$
and $a b = 1$, $\delta = -(a^2 + a^{-2})$ and $\lambda = -a^{-3}$.
2. Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) over $R$ whose transcribed category $\mathcal{D}_R$ has a faithful $R$-linear monoidal functor to the $R$-modules, and let the fibre of the fundamental object $V_{\mathrm f}$ be free of finite rank. Work in $\mathcal{D}_R$. Let $s$ be the twist of $V_{\mathrm f}$, let $\epsilon$ be the volume form and $\eta$ the coform, and let $\delta$ be their loop value. If $\delta^2 - 4$ is not a zero divisor, then there is exactly one unit $a \in R$ with
$$
  \beta_{V_{\mathrm f},V_{\mathrm f}} = a \cdot \mathrm{id} + a^{-1} \cdot e ,
$$
and $s = a^3$, $\delta = -(a^2 + a^{-2})$. Moreover $\operatorname{End}(V_{\mathrm f}) = R \cdot \mathrm{id}$ and $\operatorname{End}(V_{\mathrm f} \otimes V_{\mathrm f}) = R \cdot \mathrm{id} \oplus R \cdot e$, free of ranks one and two.

So the value of one loop decides the form of the crossing of two fundamental strands. The [theorem on the Kauffman crossing](#thm:kauffman-crossing) and the [theorem on two strands](#thm:kauffman-fusion) assume that the crossing is a combination of the identity and the cup-cap. Here this is a conclusion. In the Kauffman bracket the same combination is the starting point: a crossing is replaced by a sum over its two smoothings \cite[§2]{kauffman1987}. Nothing is assumed about the endomorphisms of $V_0$ or of $V_0 \otimes V_0$, and no basis of $V$ is singled out. In item 2 the first condition is part of the volume constraint, with $\lambda = -s^{-1}$.

**Both conditions are needed.** Let $q, t \in R^\times$ with $q^4 \neq 1$. Take the $\mathbb{Z}$-graded $R$-modules with the braiding $x \otimes y \mapsto q^{\deg x \deg y}\, y \otimes x$, and let $\tau$ forget the grading. Let $V_0 = R e_0 \oplus R e_1$ be free on generators $e_0, e_1$ in the degrees $1$ and $-1$, and let
$$
  \epsilon(e_0 \otimes e_1) = t, \qquad \epsilon(e_1 \otimes e_0) = -1, \qquad \epsilon(e_i \otimes e_i) = 0, \qquad \eta(1) = t^{-1} e_1 \otimes e_0 - e_0 \otimes e_1 .
$$
The snake identity holds, and $\delta = -(t + t^{-1})$. The crossing is not a combination of $\mathrm{id}$ and $e$. The form is an eigenvector of the crossing if and only if $t^2 = 1$. So for $t = 1$ only the second condition fails, because $\delta^2 = 4$. If $t^2 - 1$ is not a zero divisor, then $\delta^2 - 4 = (t - t^{-1})^2$ is not one either, and only the first condition fails.
