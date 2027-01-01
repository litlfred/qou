A symmetric bilinear form degenerates exactly where its Gram determinant vanishes, so the proposition is a statement about the positive zeros of one rational function of $u$. The determinant factors completely over $\mathbb{Q}$, and the proof reads the zeros off the factors: two factors vanish on $u > 0$, each at a single point, and every other factor is positive there.

*The factorisation.* On the normal-form basis $\{\mathbf{1}, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0\}$ of $\mathbf{H}_3(q)$, the Markov trace takes the values $1, z, z, z^2, z^2, hz^2 + z$ with $h = q - q^{-1}$, and the Gram entries are the traces of the products of basis words, reduced by the Hecke relation. At $z = z_{\mathrm{aux}} = u/(u^2+1)$ with $q = u^2$, every entry is a Laurent polynomial in $u$ divided by a power of $u^2 + 1$. Clearing these denominators row by row and expanding the $6 \times 6$ determinant gives the factorisation displayed in the statement,

$$
  \det G(u) \;=\; -\,\frac{(u-1)(u+1)\,(u^3+u-1)^5\,(u^3+u^2+1)^5\,S_1(u)\,S_2(u)}{u^{10}\,(u^2+1)^{12}},
$$

with $S_1(u) = u^6 - u^5 + u^4 - u^3 + 2u^2 - u + 1$ and $S_2(u) = u^6 + u^5 + 2u^4 + u^3 + u^2 + u + 1$. The expansion is a finite polynomial computation.

*The factors that never vanish.* For $u > 0$ the denominator is positive, and so are $u + 1$ and $u^3 + u^2 + 1$. The sextic $S_2$ has positive coefficients, so $S_2(u) > 0$ for $u \ge 0$; for $u = -t$ with $t > 0$ it equals $(t^4 + t^2)(t^2 - t + 1) + (1 - t)$, which is positive for $t \le 1$ and, using $t^2 - t + 1 \ge t$, at least $t^5 + t^3 + 1 - t > 0$ for $t > 1$. The sextic $S_1$ is a sum of squares plus a positive quadratic,

$$
  S_1(u) \;=\; \bigl(u^3 - \tfrac12 u^2\bigr)^2 + \tfrac34\bigl(u^2 - \tfrac23 u\bigr)^2 + \tfrac53\bigl(u - \tfrac{3}{10}\bigr)^2 + \tfrac{17}{20},
$$

so $S_1 > 0$ on all of $\mathbb{R}$. Thus $S_1$ and $S_2$ have no real roots. The cubic $u^3 + u^2 + 1$ has its critical points at $u = -2/3$ and $u = 0$, where it takes the positive values $31/27$ and $1$, so it has exactly one real root, which is negative. Substituting $u = -\psi$ into $u^3 + u^2 + 1$ gives $-(\psi^3 - \psi^2 - 1) = 0$, so that root is $-\psi$.

*The two zeros.* The factor $u - 1$ vanishes at $u = 1$ only. The cubic $u^3 + u - 1$ is strictly increasing, since its derivative $3u^2 + 1$ is positive, and it runs from $-1$ at $u = 0$ to $1$ at $u = 1$, so it has exactly one real root, lying in $(0, 1)$. Dividing $\psi^3 - \psi^2 - 1 = 0$ by $\psi^3$ gives $1 - u - u^3 = 0$ at $u = 1/\psi$, so that root is $1/\psi$. Hence $\det G(u) = 0$ for $u > 0$ exactly at $u = 1/\psi$ and $u = 1$.

*Multiplicities.* Both roots are simple roots of their own factors: the derivative of $u^3 + u - 1$ is positive everywhere, and $u - 1$ is linear. Neither point is a root of any other factor, because $u^3 + u - 1 = 1$ at $u = 1$ and the remaining factors are positive on $u > 0$. The zero at $1/\psi$ therefore has multiplicity $5$, from the fifth power, and the zero at $1$ has multiplicity $1$.

*The rank drop.* At each zero the determinant vanishes, so $G$ has a nonzero kernel and the form is degenerate; elsewhere on $u > 0$ it is nondegenerate. On $u > 1$ every factor except the overall sign is positive, so $\det G < 0$ there. The comparison with the canonical Markov parameter $z = q^3/(q^2+1)$ in the statement concerns a different pencil and is not used here. $\square$
