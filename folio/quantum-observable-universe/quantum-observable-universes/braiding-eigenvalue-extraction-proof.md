The eigenvalues are read off the braiding through the one relation it satisfies. With $\beta^2 = a\beta + 1$, the scalar polynomial $X^2 - aX - 1$ controls everything. Multiplying $\lambda - \beta$ by $\beta + \lambda - a$ gives the scalar $\lambda^2 - a\lambda - 1$, so $\beta - \lambda$ can fail to be invertible only at a root. A root is automatically invertible, because the constant term of the polynomial is $-1$. Every step is an identity in the $R$-algebra $E$, using only that scalars commute with $\beta$.

*Step 1.* From $q^2 = aq + 1$ we get $q(q - a) = 1$, so $q$ is a unit with inverse $q - a$. Then $a = q - q^{-1}$, and the relation reads $\beta^2 = (q - q^{-1})\beta + 1$. No inverse was assumed: it is forced by the constant term $-1$.

*Step 2.* Expand, using that the scalar $q$ commutes with $\beta$: $(\beta - q)(\beta + q^{-1}) = \beta^2 + (q^{-1} - q)\beta - qq^{-1} = (a\beta + 1) - a\beta - 1 = 0$, since $q^{-1} - q = -a$.

*Step 3.* For $\lambda \in R$, again since scalars commute with $\beta$,
$$
  (\lambda - \beta)(\beta + \lambda - a) = \lambda^2 - a\lambda - (\beta^2 - a\beta) = \lambda^2 - a\lambda - 1 ,
$$
and the product in the other order gives the same scalar. If $u = \lambda^2 - a\lambda - 1$ is a unit, then $u^{-1}(\beta + \lambda - a)$ is a two-sided inverse of $\lambda - \beta$, so $\beta - \lambda$ is invertible.

*Step 4.* Suppose $\beta - q$ has an inverse. Multiplying the Hecke relation of Step 2 on the left by that inverse gives $\beta + q^{-1} = 0$. So unless $\beta = -q^{-1}$, the element $\beta - q$ is a zero divisor and not invertible. Multiplying on the right by an inverse of $\beta + q^{-1}$ gives the second half in the same way.

*Step 5.* Since $q(a - q) = -1$, the polynomial factors as $X^2 - aX - 1 = (X - q)(X - (a - q))$, and $a - q = -q^{-1}$. In a domain a product vanishes only when a factor does, so a root is $q$ or $-q^{-1}$.

*The field case.* Over a field, $1$ and a non-scalar $\beta$ are linearly independent, so in a two-dimensional $E$ they form a basis, and $\beta^2 = a\beta + b$ for unique $a, b$ (\cite{kassel1995}, Ch. VIII). With $b = 1$, Step 3 says an eigenvalue $\lambda$ makes $\lambda^2 - a\lambda - 1$ a non-unit, which over a field means it is zero, so by Step 5 the spectrum lies in $\{q, -q^{-1}\}$. Conversely, a non-scalar $\beta$ equals neither $q$ nor $-q^{-1}$, so by Step 4 both are eigenvalues. $\square$
