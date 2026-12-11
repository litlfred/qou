The idea is that the stated curve is the [colour cubic](#prop:color-elliptic) written in Weierstrass form and then evaluated at $z = s - s^{-1}$. Two changes of variable do all the work: a shift in $X$ that removes the quadratic term, and the substitution for $z$, after which clearing the powers of $s$ in the denominators shows the factor $(s^2 + s - 1)$.

*The Weierstrass shift.* The fibre curve is $y^2 = F(X,z)$ with $F(X,z) = X^3 + (z + 1)X^2 + (z^2 + z + 1)X + (z^3 + z^2 + z + 1)$. A monic cubic $X^3 + aX^2 + \cdots$ loses its $X^2$ term under $X = x - a/3$, so put $X = x - (z + 1)/3$. Expanding,
$$
  F\bigl(x - \tfrac{z+1}{3}, z\bigr) = x^3 + p(z)\,x + r(z),\qquad
  p(z) = \tfrac{1}{3}(2z^2 + z + 2),\quad
  r(z) = \tfrac{1}{27}(20z^3 + 15z^2 + 15z + 20).
$$
This is a polynomial identity in $x$ and $z$; the only division is by $3$, so it holds over any commutative ring in which $3$ is invertible. Since the shift is an isomorphism of the $X$-line, $y^2 = F(X,z)$ and $y^2 = x^3 + p(z)x + r(z)$ are the same curve.

*The substitution $z = s - s^{-1}$.* Multiplying $p$ by $s^2$ and $r$ by $s^3$ turns them into polynomials in $s$, because $s^2 z^2 = (s^2 - 1)^2$, $s^2 z = s^3 - s$, and similarly in degree $3$. Expanding gives
$$
  3s^2\,p = 2s^4 + s^3 - 2s^2 - s + 2, \qquad
  27s^3\,r = 5\,(s^2 + s - 1)(4s^4 - s^3 - 4s^2 + s + 4),
$$
which are the stated coefficients in $s$. Only $s \cdot s^{-1} = 1$ is used, so these identities need no fractions either. The factor $s^2 + s - 1$ appears because $z = s - s^{-1}$ equals $-1$ exactly when $s^2 + s - 1 = 0$, and $z = -1$ is a root of the numerator $20z^3 + 15z^2 + 15z + 20 = 5(z + 1)(4z^2 - z + 4)$.

*The forms in $q$.* Finally $s = \sqrt q$ with $q > 0$, so $s^2 = q$, $s^3 = q\sqrt q$ and $s^{-1} = 1/\sqrt q$. Substituting these into $p(z)$ and $r(z)$ and collecting terms gives $p(q)$ and $r(q)$ as stated; this last step is a rational-function identity in $s$. $\square$
