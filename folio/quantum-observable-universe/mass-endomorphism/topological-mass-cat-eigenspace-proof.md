**Proof sketch.** By the ([mass identity](#def:mass-identity)), the mass of $\varrho$ is

$$
  \mathfrak{m}(\varrho)
  = 
  \bigl\lVert
  \mathrm{tr}\bigl(
    (\int_A \otimes \mathrm{id})
    \circ \Delta
    \circ \varrho
  \bigr)
  \bigr\rVert.
$$

The integrand $\alpha = (\int_A \otimes \mathrm{id}) \circ \Delta \circ \varrho$ is an element of $\mathrm{End}_{\mathbf{C}}(A_{n+1})$.
The :refterm[descent]{#descent} involution $\hat{\tau}_n$
([:refterm[descent]{#descent} involution](#def:descent-involution)) decomposes this algebra
into the direct sum
$\mathcal{A}_{n+1}^{\mathrm{desc}} \oplus \mathcal{A}_{n+1}^{\mathrm{trans}}$
([:refterm[descent]{#descent} eigenspaces](#prop:descent-eigenspaces)):

$$
  \alpha =  \hat{\tau}_n(\alpha) +  (\alpha - \hat{\tau}_n(\alpha)).
$$

When the [Frobenius pairing](#def:frobenius-pairing) is compatible with the $*$-involution
($\langle \alpha^*, \beta \rangle = \overline{\langle \alpha, \beta \rangle}$),
the idempotent decomposition is orthogonal with respect to the
Frobenius norm.  Therefore:

$$
  \lVert \alpha \rVert^2
  = 
  \lVert \hat{\tau}_n(\alpha) \rVert^2
  + 
  \lVert \alpha - \hat{\tau}_n(\alpha) \rVert^2.
$$

The categorical trace is linear, so
$\mathrm{tr}(\alpha) = \mathrm{tr}(\hat{\tau}_n(\alpha)) +
\mathrm{tr}(\alpha - \hat{\tau}_n(\alpha))$ in
$\mathrm{End}(\mathbf{1}) \cong R$. The two traces are scalars, and
for scalars $a, b$ one has $\lvert a + b\rvert^2 = \lvert a\rvert^2 +
\lvert b\rvert^2$ exactly when $\mathrm{Re}(a \bar b) = 0$; the
orthogonality of $\hat{\tau}_n(\alpha)$ and $\alpha - \hat{\tau}_n(\alpha)$
in $\mathrm{End}_{\mathbf{C}}(A_{n+1})$ does not imply this condition for
their traces. Under the additional hypothesis
$\mathrm{Re}\bigl(\mathrm{tr}(\hat{\tau}_n(\alpha))\,
\overline{\mathrm{tr}(\alpha - \hat{\tau}_n(\alpha))}\bigr) = 0$ the
Pythagorean identity gives

$$
  \mathfrak{m}(\varrho)^2
  = 
  \bigl\lVert
  \mathrm{tr}(\hat{\tau}_n(\alpha))
  \bigr\rVert^2
  + 
  \bigl\lVert
  \mathrm{tr}(\alpha - \hat{\tau}_n(\alpha))
  \bigr\rVert^2.
$$

$\square$
