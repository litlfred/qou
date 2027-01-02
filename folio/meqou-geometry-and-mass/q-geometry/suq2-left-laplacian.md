Let $R$ be a commutative ring and $q \in R$ a unit. Let $X_+$ and $X_-$ be the raising and lowering fields on $\mathcal{O}_q(SU(2))$, as in [the Podleś spinor curvature](#prop:podles-spinor-curvature-trace), and let $F_0$ be the functions of weight $0$. Let $E$ be an $R$-algebra, the constant endomorphisms of a free spinor module, and let $c_+, c_- \in E$ be the Clifford elements of the two horizontal one-forms, with $c_+^2 = 0$. Let $g_1, g_2 \in R$ and put $\kappa = g_1 + q^2 g_2$.

Suppose that on $F_0$ the second-order part of the squared Dirac operator minus that of the Laplacian has order zero: there is an element $C$ of $D = \mathcal{O}_q(SU(2)) \otimes E$ with
$$
  X_-X_+x \otimes c_-c_+ + X_+X_-x \otimes c_+c_- - (g_1\, X_-X_+ + g_2\, X_+X_-)\,x \otimes 1 = (x \otimes 1)\, C
  \qquad (x \in F_0).
$$
Then
$$
  (q^2 - 1)\,\kappa^2 = 0 \quad \text{in } E .
$$

So if $E$ is non-zero and torsion-free over a domain $R$ and $q^2 \ne 1$, then $\kappa = 0$, and the Laplacian has no horizontal part on $F_0$.

**Remark (not part of the statement).** The two terms with $g_1$ and $g_2$ are the horizontal second-order part of a Laplacian that contracts two derivatives with a metric that is linear over functions on the left, in a left-invariant frame. The condition $c_+^2 = 0$ says that the form dual to $X_+$ has length zero, as invariance under the weight circle requires. The result does not concern a contraction that involves the braiding or is linear on the right. The Laplacian on the Podleś sphere \cite{mesland-rennie2024} and the [Casimir](#prop:suq2-weitzenbock) are not of the excluded form.
