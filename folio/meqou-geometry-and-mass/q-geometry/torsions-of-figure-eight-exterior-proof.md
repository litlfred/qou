The idea is to compute both determinants in the ring $\mathbb Z[\omega]$ of Eisenstein integers, where the calculation is exact, and then to map this ring to $R$.

*Reduction.* All entries of the matrices are polynomials in $\omega$ with integer coefficients. The map $\mathbb Z[\omega] \to R$ that takes $\omega$ to the given element is a ring homomorphism. Symmetric powers, products, Fox derivatives and determinants commute with it. So it is enough to take $R = \mathbb Z[\omega]$.

*The case $N = 2$.* Multiplying out the word $r$ gives $\rho_2^+(r) = 1$. The sum of the exponents of $x$ in $r$ is $2$, so the signs cancel and $\rho_2^-(r) = 1$. Since $\operatorname{Sym}^{N-1}$ is multiplicative, $\rho_N^\pm(r) = 1$ follows for every even $N$. The Fox rules $\partial(ab)/\partial x = \partial a/\partial x + a\,\partial b/\partial x$ and $\partial x^{-1}/\partial x = -x^{-1}$ give
$$
  \rho_2^+\Bigl(\frac{\partial r}{\partial x}\Bigr) = \begin{pmatrix}1 & \omega - 1\\ -\omega & 1\end{pmatrix}, \qquad
  \rho_2^-\Bigl(\frac{\partial r}{\partial x}\Bigr) = \begin{pmatrix}1 + 2\omega & 1 - \omega\\ -3\omega & 1 + 2\omega\end{pmatrix} .
$$
Their determinants are $1 + \omega(\omega - 1) = -2\omega$ and $(1 + 2\omega)^2 + 3\omega(1 - \omega) = 6\omega$. Since $\operatorname{tr}Z = 2 - \omega$ and $\det Z = 1$, we have $\det(Z - 1) = 2 - \operatorname{tr}Z = \omega$. This gives $-2$ and $6$.

*The second determinant for $N = 4, 6$.* Let $\lambda^{\pm1}$ be the eigenvalues of $Z$. Those of $\operatorname{Sym}^{N-1}(Z)$ are $\lambda^{\pm1}, \lambda^{\pm3}, \dots, \lambda^{\pm(N-1)}$. So
$$
  \det\bigl(\operatorname{Sym}^{N-1}(Z) - 1\bigr) = \prod_{k = 1, 3, \dots, N-1}\bigl(2 - \operatorname{tr}Z^k\bigr) .
$$
With $t = \operatorname{tr}Z = 2 - \omega$ the factors are $2 - t = \omega$, then $(2 - t)(t + 1)^2 = 7 + 15\omega$ and $(2 - t)(t^2 + t - 1)^2 = 84 + 64\omega$. The products are $-15 - 8\omega$ for $N = 4$ and $-748 - 1120\omega$ for $N = 6$. They are not $0$.

*The first determinant for $N = 4, 6$.* This is a finite calculation with $4\times4$ and $6\times6$ matrices over $\mathbb Z[\omega]$. It is done in the Lean file, which builds the matrices from $X$, $Z$ and the word $r$, and it also checks $\rho_N^\pm(r) = 1$. The results are

| $N$ | sign $+$ | sign $-$ |
|---|---|---|
| $4$ | $-60 - 32\omega$ | $-540 - 288\omega$ |
| $6$ | $73304 + 109760\omega$ | $-543048 - 813120\omega$ |

and these are $4$, $36$, $-98$ and $726$ times the products above. $\square$
