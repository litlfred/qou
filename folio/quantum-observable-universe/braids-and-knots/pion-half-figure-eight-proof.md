Write $\rho$ for the action of $B_3$ on the two-dimensional irreducible
module $V_{(2,1)}$ of $H_3(q)$, on which each $\rho(\sigma_i)$ satisfies
$\sigma_i^2 = h\sigma_i + 1$, $h = q - q^{-1}$, and so has the two
distinct eigenvalues $q$ and $-q^{-1}$; in particular
$\det\rho(\sigma_i) = -1$ and $\operatorname{tr}\rho(\sigma_i) = h$.

**Step 1: the full twist acts trivially.** Put
$Y = \rho(\sigma_1\sigma_2\sigma_1)$. The braid relation gives
$Y\rho(\sigma_1)Y^{-1} = \rho(\sigma_2)$ and $Y^2 = \rho(\Delta^2)$,
where $\Delta^2 = (\sigma_1\sigma_2)^3$ is central in $B_3$. By Schur's
lemma $Y^2 = c\,I$ for a scalar $c \neq 0$. If $Y$ were scalar then
$\rho(\sigma_1) = \rho(\sigma_2)$, and the diagonalisable operator
$\rho(\sigma_1)$, with two distinct eigenvalues, would have invariant
eigenlines contradicting irreducibility. So $Y$ is a non-scalar root of
the separable polynomial $x^2 - c$, hence has eigenvalues $\pm\sqrt{c}$
and $\det Y = -c$. Since $\det Y = (\det\rho(\sigma_1))^2\det\rho(\sigma_2) = -1$,
we get $c = 1$: $\rho(\Delta^2) = I$.

**Step 2: the two braids agree on $V_{(2,1)}$.** From
$\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$ we have
$\sigma_1^{-1}\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2^{-1}$, so in $B_3$
$$
  \mathfrak{M}_+ = (\sigma_1\sigma_2)^2\sigma_2\sigma_1
  = \Delta^2\,\sigma_2^{-1}\sigma_1^{-1}\sigma_2\sigma_1
  = \Delta^2\,\sigma_2^{-1}\sigma_2\sigma_1\sigma_2^{-1}
  = \Delta^2\,\sigma_1\sigma_2^{-1}.
$$
By Step 1, $\rho(\mathfrak{M}_+) = \rho(\sigma_1\sigma_2^{-1})$. The two
operators coincide, so they have the same eigenvalues and the same
eigenvalue phases, which is the displayed identity. Squaring,
$\rho(\sigma_1\sigma_2^{-1})^2 = \rho(\mathfrak{M}_+)^2$, which is the
second assertion: on $V_{(2,1)}$ the figure-eight operator is the square
of the pion rotation.

**Step 3: the common eigenvalues.** Let $X = \rho(\sigma_1\sigma_2)$. Then
$X^3 = \rho(\Delta^2) = I$ and $\det X = 1$. $X$ is not scalar (otherwise
$\rho(\sigma_2)$ would commute with $\rho(\sigma_1)$ and preserve its
eigenlines), and $x^3 - 1$ is separable, so $X$ has eigenvalues
$\omega, \omega^2$ with $\omega = e^{2\pi i/3}$, whence
$\operatorname{tr}X = -1$. Since $\rho(\sigma_2)^{-1} = \rho(\sigma_2) - h$,
$$
  \operatorname{tr}\rho(\sigma_1\sigma_2^{-1})
  = \operatorname{tr}X - h\operatorname{tr}\rho(\sigma_1)
  = -(h^2 + 1),
$$
and the determinant is $(-1)(-1)^{-1} = 1$. The common characteristic
polynomial is therefore $\lambda^2 + (h^2+1)\lambda + 1$, with roots
$\lambda = \tfrac{1}{2}\bigl(-(h^2+1) \pm \sqrt{(h^2+1)^2 - 4}\bigr)$. For
$h^2 < 1$, that is $\varphi^{-1} < q < \varphi$, they are complex
conjugate of modulus $1$ with phase $\pm\arccos\bigl(-(h^2+1)/2\bigr)$;
for $h^2 \geq 1$ they are real and negative, with phase $\pi$. $\square$
