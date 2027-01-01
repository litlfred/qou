The eigenvalues are read off the braiding through the one relation it satisfies. The element $\beta^2$ is a combination of the basis $1, \beta$, so $\beta^2 = a\beta + b$; with $b = 1$ the scalar polynomial $X^2 - aX - 1$ controls everything. Its value at $\lambda$ decides whether $\lambda - \beta$ is invertible, because $\lambda - \beta$ multiplied by $\beta + (\lambda - a)$ is the scalar $\lambda^2 - a\lambda - 1$. A root is automatically invertible, because the constant term is $-1$.

*The relation.* The coordinates of $\beta^2$ in the basis $1, \beta$ are $b$ and $a$, so they are unique (cf. \cite{kassel1995}, Ch. VIII). Over a field, if $\beta$ is not a scalar then $1$ and $\beta$ are linearly independent, and in dimension $2$ they form a basis. The normalisation sets $b = 1$.

*Step 1.* From $q^2 = aq + 1$, $q(q - a) = 1$, so $q$ is a unit with inverse $q - a$; then $a = q - q^{-1}$ and the relation reads $\beta^2 = (q - q^{-1})\beta + 1$. No inverse was assumed: it is forced by the constant term $-1$ of the relation.

*Step 2.* The second root of $X^2 - aX - 1$ is $a - q = -q^{-1}$, and $X^2 - aX - 1 = (X - q)(X + q^{-1})$. For $\lambda \in R$, the scalars commute with $\beta$, so
$$
  (\lambda - \beta)(\beta + \lambda - a) = \lambda^2 - a\lambda - (\beta^2 - a\beta) = \lambda^2 - a\lambda - 1 ,
$$
and the two factors commute. If $\lambda^2 - a\lambda - 1$ is a unit, then $\lambda - \beta$ is invertible. Conversely, let $u + v\beta$ be an inverse of $\lambda - \beta$. Compare the coefficients of $1$ and $\beta$ in $(\lambda - \beta)(u + v\beta) = 1$:
$$
  \lambda u - v = 1, \qquad \lambda v - u - av = 0 .
$$
Put $u = (\lambda - a)v$ into the first equation. This gives $(\lambda^2 - a\lambda - 1)\,v = 1$, so $\lambda^2 - a\lambda - 1$ is a unit. At $\lambda = q$ and $\lambda = -q^{-1}$ the value is $0$, which is not a unit since $R \neq 0$, so both are in the spectrum. Over a field the only element that is not a unit is $0$, so every eigenvalue is one of the two roots.

*Step 3.* Expand $(\beta - q)(\beta + q^{-1}) = \beta^2 + (q^{-1} - q)\beta - qq^{-1} = (a\beta + 1) - a\beta - 1 = 0$, using $q^{-1} - q = -a$. $\square$
