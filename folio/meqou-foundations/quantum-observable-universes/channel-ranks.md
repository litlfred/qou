Let $R$ be a commutative ring and let $\tau$ be a monoidal functor from a braided category $\mathbf{C}$ to the $R$-modules. Let $V_0 \in \mathbf{C}$ with $V = \tau(V_0)$ free of rank $n \ge 1$. Let $\eta \colon \emptystrand \to V_0 \otimes V_0$ and $\epsilon \colon V_0 \otimes V_0 \to \emptystrand$ satisfy the [snake identity](#def:snake-identity) $(\mathrm{id} \otimes \epsilon) \circ (\eta \otimes \mathrm{id}) = \mathrm{id}_{V_0}$, let $\delta \in R$ be the transcription of the loop $\epsilon \circ \eta$, and put
$$
  P_+ = \ker \tau(\epsilon) \subset V \otimes V, \qquad P_- = R \cdot \tau(\eta)(1) \subset V \otimes V .
$$

1. The module $P_+$ is free of rank $n^2 - 1$, and $P_-$ is free of rank one.
2. Suppose that $\tau(\beta_{V_0,V_0}) = a \cdot \mathrm{id} + a^{-1} \cdot \tau(\eta \circ \epsilon)$ for a unit $a \in R$. Then $P_+$ is the eigenspace of the crossing for $a$. If $\delta$ is not a zero divisor, then $P_-$ is its eigenspace for $a + a^{-1}\delta$, and $P_+ \cap P_- = 0$. One has $P_+ + P_- = V \otimes V$ exactly if $\delta$ is a unit.
3. Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) over $R$, let the fibre of the fundamental object $V_{\mathrm f}$ be free of finite rank $n$, and let $\epsilon$ be the volume form and $\eta$ the coform. Then $n = 2$, $P_+$ is free of rank three and $P_-$ is free of rank one. If $\delta^2 - 4$ is not a zero divisor, then item 2 applies to the crossing of two fundamental strands, and the two eigenvalues are $a$ and $-a^{-3}$.

So, if $\delta$ and $\delta^2 - 4$ are not zero divisors, the crossing of two fundamental strands has the *channel ranks* $s = 3$ and $r = 1$. These are the ranks of the symmetric and the antisymmetric tensors for a space of dimension two:
$$
  s + r = n^2, \qquad s - r = n . \tag{N}
$$
No limit $q \to 1$ is used. The ranks come from the form, and $n = 2$ comes from the Noetherian condition and from chirality.

**Condition (N) is special.** For a self-dual object as in item 1 the ranks are $n^2 - 1$ and $1$. They satisfy (N) only for $n = 2$. Every rank $n \ge 2$ occurs over an algebraically closed field: there the Temperley–Lieb category with loop value $\delta = -(a^2 + a^{-2})$, whose crossing is $a \cdot \mathrm{id} + a^{-1} \cdot \eta \circ \epsilon$, has [fibre functors of every such rank](#prop:fibre-functors-from-forms). Condition (N) also fails for symmetries, as the next example shows.

**Example.** Let $R \neq 0$, and let $2$ be a unit in $R$. Take the $\mathbb{Z}$-graded free $R$-modules of finite rank with the braiding $x \otimes y \mapsto (-1)^{\deg x \deg y}\, y \otimes x$, and let $\tau$ forget the grading. Let $V_0 = R e_0 \oplus R e_1$ be free on generators $e_0$ in degree $0$ and $e_1$ in degree $1$. The square of the crossing is the identity, and the eigenspaces for $1$ and $-1$ are
$$
  R\, e_0 \otimes e_0 \oplus R\,(e_0 \otimes e_1 + e_1 \otimes e_0), \qquad
  R\, e_1 \otimes e_1 \oplus R\,(e_0 \otimes e_1 - e_1 \otimes e_0) .
$$
So $n = 2$ and $s = r = 2$, and $s - r = 0 \neq n$. A quadratic relation for the crossing is therefore not enough for (N).
