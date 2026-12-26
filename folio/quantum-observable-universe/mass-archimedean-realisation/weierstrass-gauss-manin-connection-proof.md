Write every form over the common denominator $2y^3$. Since $y^2 = f$, we have $\omega = 2f\, dx/(2y^3)$ and $\eta = 2xf\, dx/(2y^3)$, and a primitive $P/y$ has differential $(2P'f - Pf')\, dx/(2y^3)$. So the claim that $Q_2\, dx/(2y^3)$ is cohomologous to $a\omega + b\eta$ becomes the polynomial identity

$$
Q_2 = 2(a + b x) f + 2 P' f - P f'
$$

for some $P \in R[x]$, an identity with no denominators. Both relations are proved in this form.

The derivation fixes $x$ and differentiates $y$ through $f$: $\partial y = \partial f/(2y)$, so $\partial\omega = -\partial f\, dx/(2y^3)$ and $\partial\eta = -x\,\partial f\, dx/(2y^3)$, with $\partial f = -d_2 x - d_3$. For $4\Delta\,\partial\omega$ the numerator is $Q_2 = -4\Delta\,\partial f$, a polynomial of degree $1$ in $x$. To show it is cohomologous to $-N_1\omega - 6N_2\eta$, take

$$
P = -2 g_2 N_2 - 2 N_1 x + 12 N_2 x^2 .
$$

Both sides of the identity are polynomials of degree at most $4$ in $x$. Comparing their five coefficients, after substituting the definitions of $N_1$, $N_2$ and $\Delta$, shows that they agree. The relation for $\eta$ is the same computation with numerator $Q_2 = -8\Delta\, x\,\partial f$, target $g_2 N_2\,\omega + 2N_1\,\eta$, and primitive

$$
P = 6 g_3 N_2 + 2 g_2 N_2 x - 4 N_1 x^2 .
$$

The top coefficients of the identity determine each primitive, and the lower coefficients are where the discriminant appears. No coefficient comparison divides, so the relations hold over any commutative ring.

The trace of $\nabla$ is $(-N_1 + N_1)/(4\Delta) = 0$. This is a consistency check rather than an accident. The cup product $\langle \omega, \eta \rangle$ is constant in the family, so $\nabla$ preserves a symplectic form on a rank-two module and therefore lies in $\mathfrak{sl}_2$.
