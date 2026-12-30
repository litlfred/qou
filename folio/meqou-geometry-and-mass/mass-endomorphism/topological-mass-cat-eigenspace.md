*Let $\alpha = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho$
form the categorical :refterm[mass integrand]{#mass-identity} of a closed cycle $\varrho$, read as an element of $\mathrm{End}_{\mathbf{C}}(A_{n+1})$ through left multiplication of $A_{n+1}$ on itself, so that the :refterm[descent projection]{#meqou-foundations:descent-involution} $\hat{\tau}_n$ acts on it. Equip $\mathrm{End}_{\mathbf{C}}(A_{n+1})$ with the Frobenius inner product $\langle x, y \rangle$ and its norm $\lVert x \rVert$. Assume:*

- *(S) $\hat{\tau}_n$ is self-adjoint for this inner product: $\langle \hat{\tau}_n x, y \rangle = \langle x, \hat{\tau}_n y \rangle$ for all $x, y$ (equivalently, the descent map $\mathfrak{d}_{n+1}$ is the adjoint of the ascent embedding $\ell_n$).*

*Then $\alpha = \hat{\tau}_n(\alpha) + (\alpha - \hat{\tau}_n(\alpha))$ is an orthogonal decomposition into descended and transient components, and*

$$
  \lVert \alpha \rVert^2
  =
  \lVert \hat{\tau}_n(\alpha) \rVert^2
  +
  \lVert \alpha - \hat{\tau}_n(\alpha) \rVert^2 .
$$

*If in addition the two trace values satisfy
$\mathrm{Re}\bigl(\mathrm{tr}(\hat{\tau}_n(\alpha))\,\overline{\mathrm{tr}(\alpha - \hat{\tau}_n(\alpha))}\bigr) = 0$, then*

$$
  \bigl\lVert \mathrm{tr}(\alpha) \bigr\rVert^2
  =
  \bigl\lVert \mathrm{tr}(\hat{\tau}_n(\alpha)) \bigr\rVert^2
  +
  \bigl\lVert \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha)) \bigr\rVert^2.
$$

*The number $\mathrm{tr}(\alpha)$ is the categorical trace of the integrand, which is in general not the mass $\mathfrak{m}(\varrho)$ of [the mass identity](#def:mass-identity).*

*(Orthogonality in $\mathrm{End}_{\mathbf{C}}(A_{n+1})$ alone does not give the second identity: the trace values are scalars, and scalars add in quadrature only when they are orthogonal as elements of $\mathbb{C} \cong \mathbb{R}^2$.)*
