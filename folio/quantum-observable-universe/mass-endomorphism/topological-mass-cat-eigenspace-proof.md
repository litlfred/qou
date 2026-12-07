**Proof.** The idea is that an idempotent splits a space into its image and its kernel, and the splitting is orthogonal exactly when the idempotent is self-adjoint. Hypothesis (S) supplies that, which gives the first identity; the second follows from the first only after passing to traces, where a separate condition on two complex numbers is needed.

By the [mass identity](#def:mass-identity), the mass of $\varrho$ is $\mathfrak{m}(\varrho) = \lVert \mathrm{tr}(\alpha) \rVert$, and $\alpha$ is read as an element of $\mathrm{End}_{\mathbf{C}}(A_{n+1})$ as in the statement. The [descent projection](#def:descent-involution) $\hat{\tau}_n = \ell_n \circ \mathfrak{d}_{n+1}$ satisfies $\hat{\tau}_n^2 = \hat{\tau}_n$, because $\mathfrak{d}_{n+1} \circ \ell_n = \mathrm{id}$. Hence $\hat{\tau}_n(\alpha)$ lies in the image $\mathcal{A}_{n+1}^{\mathrm{desc}}$ and $\alpha - \hat{\tau}_n(\alpha)$ in the kernel $\mathcal{A}_{n+1}^{\mathrm{trans}}$, since $\hat{\tau}_n(\alpha - \hat{\tau}_n(\alpha)) = \hat{\tau}_n(\alpha) - \hat{\tau}_n^2(\alpha) = 0$. This is the splitting of the [descent eigenspaces](#prop:descent-eigenspaces).

The two pieces are orthogonal. Using (S) to move $\hat{\tau}_n$ across the inner product,

$$
  \langle \hat{\tau}_n(\alpha),\, \alpha - \hat{\tau}_n(\alpha) \rangle
  =
  \langle \alpha,\, \hat{\tau}_n(\alpha) - \hat{\tau}_n^2(\alpha) \rangle
  =
  0 .
$$

Expanding $\lVert x + y \rVert^2 = \lVert x \rVert^2 + 2\,\mathrm{Re}\langle x, y \rangle + \lVert y \rVert^2$ with $x = \hat{\tau}_n(\alpha)$ and $y = \alpha - \hat{\tau}_n(\alpha)$, the cross term vanishes and the first identity follows. Without (S) the image and kernel of an idempotent can meet at any angle, and the cross term need not vanish.

For the second identity pass to traces. The trace is linear, so $\mathrm{tr}(\alpha) = a + b$ with $a = \mathrm{tr}(\hat{\tau}_n(\alpha))$ and $b = \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha))$, two complex numbers. The same expansion in $\mathbb{C}$ gives $\lvert a + b \rvert^2 = \lvert a \rvert^2 + 2\,\mathrm{Re}(a \bar b) + \lvert b \rvert^2$. Orthogonality of $x$ and $y$ in $\mathrm{End}_{\mathbf{C}}(A_{n+1})$ says nothing about $\mathrm{Re}(a \bar b)$, which is why the statement assumes it vanishes; under that assumption

$$
  \mathfrak{m}(\varrho)^2
  =
  \lvert a + b \rvert^2
  =
  \bigl\lVert \mathrm{tr}(\hat{\tau}_n(\alpha)) \bigr\rVert^2
  +
  \bigl\lVert \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha)) \bigr\rVert^2 .
$$

$\square$
