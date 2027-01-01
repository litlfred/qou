Let $R$ be a commutative ring with a derivation $\partial$, and consider the family $y^2 = f(x)$ with $f = 4x^3 - g_2 x - g_3$ over $R$, discriminant $\Delta = g_2^3 - 27 g_3^2$. Write $d_2 = \partial g_2$, $d_3 = \partial g_3$, and let $\partial$ act on coefficients and fix $x$. Put $\omega = dx/y$, $\eta = x\, dx/y$, and

$$
N_1 = d_2 g_2^2 - 18 d_3 g_3, \qquad N_2 = 3 d_2 g_3 - 2 d_3 g_2.
$$

Call $Q_2\, dx/(2y^3)$ cohomologous to $a\omega + b\eta$ when the difference is $d(P/y)$ for some polynomial $P \in R[x]$. Then

$$
4\Delta\, \partial\omega \equiv -N_1\, \omega - 6 N_2\, \eta, \qquad
8\Delta\, \partial\eta \equiv g_2 N_2\, \omega + 2 N_1\, \eta.
$$

So, over $R[\Delta^{-1}, \tfrac12]$, the connection on the generating pair $(\omega, \eta)$ is

$$
\nabla = \frac{1}{4\Delta} \begin{pmatrix} -N_1 & -6N_2 \\ \tfrac12 g_2 N_2 & N_1 \end{pmatrix},
$$

and its trace is zero. The statement is proved in a form with no denominators: the connection operator is scaled by $8\Delta$, and the trace of the resulting endomorphism of $R^2$ vanishes.
