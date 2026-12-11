Let $R$ be a commutative ring, $\mathbf{C}$ an $R$-linear braided category, $W$ an object of $\mathbf{C}$, and $\beta = c_{W,W}$ the braiding in the $R$-algebra $E = \mathrm{End}(W \otimes W)$. Suppose $\beta$ satisfies a quadratic relation in the Hecke normalisation, $\beta^2 = a\beta + 1$ with $a \in R$, and let $q \in R$ be a root of the scalar polynomial, $q^2 = aq + 1$. Call $q$ the :refterm[aether parameter]{#aether-parameter}; the other root is $-q^{-1}$ (item 5), and choosing it instead replaces $q$ by $-q^{-1}$ throughout. Then:

1. $q$ is a unit, with inverse $q^{-1} = q - a$, so the relation reads $\beta^2 = (q - q^{-1})\beta + 1$.
2. The braiding satisfies the Hecke relation $(\beta - q)(\beta + q^{-1}) = 0$ in $E$.
3. For every $\lambda \in R$, $(\lambda - \beta)(\beta + \lambda - a) = \lambda^2 - a\lambda - 1$, and the two factors commute. So $\beta - \lambda$ is invertible whenever $\lambda^2 - a\lambda - 1$ is a unit of $R$.
4. $\beta - q$ is not invertible unless $\beta = -q^{-1}$, and $\beta + q^{-1}$ is not invertible unless $\beta = q$.
5. If $R$ is a domain, the roots of $X^2 - aX - 1$ are exactly $q$ and $-q^{-1}$.

In particular, if $R$ is a field, $E$ is two-dimensional and $\beta$ is not a scalar, then $\beta$ satisfies a unique relation $\beta^2 = a\beta + b$; in the Hecke normalisation $b = 1$ its spectrum is exactly $\{q, -q^{-1}\}$, the two eigenvalues of the braiding.

Nothing here uses a fibre functor, a basis or a representation: $q$ is read off the braiding inside the braided category. The instance for observables is the :refterm[fundamental object]{#fundamental-object} $W = V$, with $V \otimes V = S^2 V \oplus \Lambda^2 V$; that the qou braiding meets the hypotheses there, a two-dimensional $\mathrm{End}(V \otimes V)$ in the Hecke normalisation, is the [braiding Hecke conjecture](#conj:braiding-eigenvalue-extraction-conjecture).
