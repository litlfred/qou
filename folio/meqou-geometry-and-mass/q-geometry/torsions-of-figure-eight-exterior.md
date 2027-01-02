*Let $G$ be the group with the generators $x, z$ and the one relation $r = 1$, where*
$$
  r = x^{-2}\,z\,x\,z^{-1}x\,z\,x^{-1}z^{-1}x^2z^{-1}x .
$$
*Let $R$ be a commutative ring with an element $\omega$ such that $\omega^2 + \omega + 1 = 0$. Put*
$$
  X = \begin{pmatrix}1 & 1\\ 0 & 1\end{pmatrix}, \qquad
  Z = \begin{pmatrix}1 - \omega & 1\\ -\omega & 1\end{pmatrix} .
$$
*For even $N$ let $\rho_N^{\pm}$ send $x$ to $\pm\operatorname{Sym}^{N-1}(X)$ and $z$ to $\operatorname{Sym}^{N-1}(Z)$. For $N = 2, 4, 6$ this is a representation of $G$, that is $\rho_N^\pm(r) = 1$, and with the Fox derivative $\partial r/\partial x$*
$$
  \det\rho_N^{\pm}\Bigl(\frac{\partial r}{\partial x}\Bigr) = T_N^{\pm}\cdot\det\bigl(\rho_N^{\pm}(z) - 1\bigr),
$$
*where the integers $T_N^\pm$ are*

| $N$ | $T_N^+$ | $T_N^-$ |
|---|---|---|
| $2$ | $-2$ | $6$ |
| $4$ | $4$ | $36$ |
| $6$ | $-98$ | $726$ |

$G$ is the group of the figure-eight knot, in a standard presentation that we quote. For $R = \mathbb C$ and $\omega = e^{2\pi i/3}$ the matrices $X$ and $Z$ give the hyperbolic structure of the complement. The two signs are the two ways to lift it from $\mathrm{PSL}_2(\mathbb C)$ to $\mathrm{SL}_2(\mathbb C)$. The second factor on the right is not $0$ in $\mathbb C$, and the quotient $T_N^\pm$ is the twisted Reidemeister torsion of the exterior of the knot, in the form that Wada gave it and up to sign. This is the convention of \cite{porti2015}. In the other common convention the torsion is the inverse.

The shapes of the tetrahedra lie in $\mathbb Q(\omega)$, and the two determinants do too. Their quotients are ordinary integers, the same for both roots $\omega$. The equations hold in every characteristic, also where the second determinant is $0$ and there is no quotient.

For $N = 2$ the values are those of Kitano's formula $2 - 2\operatorname{tr}\rho(x)$, which \cite{porti2015} quotes together with formulas for larger $N$. For $N = 4$ the formula there agrees with the table up to a sign that is the same for both lifts. For $N = 6$ the printed formula gives $44$ and $-564$. Its factor of degree $8$ is the square of $\theta^4 + \theta^3 - 7\theta^2 - 3\theta + 3$, where $\theta = \operatorname{tr}\rho(x)$, except for the constant term, which is printed as $-18$ instead of $9$. With $9$ it gives $98$ and $-726$, which is the table up to a common sign. We read this as a misprint.

Only these six values are proved. No formula for all $N$ is given here.
