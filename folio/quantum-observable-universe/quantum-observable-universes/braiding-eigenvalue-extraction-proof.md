The eigenvalues are read off the braiding through the one relation it satisfies. In a two-dimensional algebra the elements $1, \beta, \beta^2$ are dependent, so a non-scalar $\beta$ satisfies $\beta^2 = a\beta + b$; with $b = 1$ the scalar polynomial $X^2 - aX - 1$ controls everything. Its roots are exactly the eigenvalues, because $\beta - \lambda$ multiplied by $\beta + (\lambda - a)$ is the scalar $\lambda^2 - a\lambda - 1$; and a root is automatically invertible, because its constant term is $-1$.

*The relation.* The elements $1$ and $\beta$ are linearly independent since $\beta$ is not a scalar, and $A$ has dimension $2$, so they form a basis and $\beta^2 = a\beta + b$ for unique $a, b \in R$ (\cite{kassel1995}, Ch. VIII). The normalisation sets $b = 1$.

*Eigenvalues are roots.* For $\lambda \in R$, the scalars commute with $\beta$, so
$$
  (\lambda - \beta)(\beta + \lambda - a) = \lambda^2 - a\lambda - (\beta^2 - a\beta) = \lambda^2 - a\lambda - 1 ,
$$
and the two factors commute. If $\lambda^2 - a\lambda - 1$ were a unit, $\lambda - \beta$ would be invertible and $\lambda$ would not be an eigenvalue. So an eigenvalue makes $\lambda^2 - a\lambda - 1$ a non-unit, which over a field means $\lambda^2 = a\lambda + 1$. In particular $q^2 = aq + 1$.

*Step 1.* From $q^2 = aq + 1$, $q(q - a) = 1$, so $q$ is a unit with inverse $q - a$; then $a = q - q^{-1}$ and the relation reads $\beta^2 = (q - q^{-1})\beta + 1$. No inverse was assumed: it is forced by the constant term $-1$ of the relation.

*Step 3.* Expand $(\beta - q)(\beta + q^{-1}) = \beta^2 + (q^{-1} - q)\beta - qq^{-1} = (a\beta + 1) - a\beta - 1 = 0$, using $q^{-1} - q = -a$.

*Step 2.* The second root of $X^2 - aX - 1$ is $a - q = -q^{-1}$, since $X^2 - aX - 1 = (X - q)(X - (a - q))$ by $q(a - q) = -1$. Every eigenvalue is a root, so the spectrum lies in $\{q, -q^{-1}\}$. Conversely each root $\mu$ is an eigenvalue: by Step 3 for $\mu$, $(\beta - \mu)(\beta + \mu^{-1}) = 0$, and $\beta + \mu^{-1} \neq 0$ because $\beta$ is not a scalar, so $\beta - \mu$ is a zero divisor and not invertible.

Only the passage from "not a unit" to "zero" uses that $R$ is a field; Steps 1 and 3 and the inclusion of the roots in the spectrum are identities over any commutative ring. Whether the qou braiding has a two-dimensional endomorphism algebra in the Hecke normalisation is the [braiding Hecke conjecture](#conj:braiding-eigenvalue-extraction-conjecture). $\square$
