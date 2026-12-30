Both sides are explicit polynomials, so it is enough to compute each one;
the only input is the formula for a cyclotomic polynomial of prime-power
order.

For a prime power $p^{k+1}$ one has
$\Phi_{p^{k+1}}(X) = \sum_{j=0}^{p-1} X^{j p^{k}}$, because the primitive
$p^{k+1}$-th roots of unity are exactly the roots of $X^{p^{k+1}} - 1$
that are not roots of $X^{p^{k}} - 1$. With $p = 2$ the sum has two terms,
$\Phi_{2^{k+1}}(X) = X^{2^{k}} + 1$. Taking $k = 1$ and $k = 2$ gives
$\Phi_4(X) = X^2 + 1$ and $\Phi_8(X) = X^4 + 1$.

Substituting $X^2$ for $X$ in $\Phi_4$ doubles the exponent:
$\Phi_4(X^2) = (X^2)^2 + 1 = X^4 + 1 = \Phi_8(X)$.

The same computation explains why the identity holds: squaring sends each
primitive 8th root of unity to a primitive 4th root of unity, two to one,
so the roots of $\Phi_4(X^2)$ are exactly the four roots of $\Phi_8$.
Since both polynomials are monic of degree 4 with integer coefficients,
they agree in $\mathbb{Z}[X]$. ∎
