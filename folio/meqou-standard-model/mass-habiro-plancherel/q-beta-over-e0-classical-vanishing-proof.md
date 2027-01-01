The zero at $q = 1$ comes from the energy scale, not from the $Q$-value:
$E_0^{(N=0)}$ has a simple pole at $q = 1$, so dividing by it introduces a
simple zero there.

First simplify the ratio. Dividing by $E_0^{(N=0)} = m_e/(q(q-1))$ is
multiplication by $q(q-1)/m_e$, so the electron mass cancels and one
factor $q$ cancels against $q^3$:

$$
S(q) \;=\; \frac{(2q + 1 - q^2)(q+1)}{2q^3}\cdot q(q-1)
\;=\; \frac{(2q + 1 - q^2)(q^2 - 1)}{2q^2},
$$

using $(q+1)(q-1) = q^2 - 1$. This is the closed form in the statement,
and it involves only $q$, polynomials and the inverses of $2$ and $q$.

At $q = 1$ the factor $q^2 - 1$ is $0$ while the other factor
$2q + 1 - q^2$ equals $2$, so the numerator is $2 \cdot 0 = 0$, and
$S(1) = 0/2 = 0$. The computation uses only ring operations, so it holds
over any commutative ring in which $2$ is invertible (needed to write the
quotient at all). The factor $q - 1$ responsible for the zero is exactly
the pole factor of $E_0^{(N=0)}$; the $Q$-value itself is finite and
nonzero at $q = 1$, where it equals $2m_e$. $\blacksquare$
