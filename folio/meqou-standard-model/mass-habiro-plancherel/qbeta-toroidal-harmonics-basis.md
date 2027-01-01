*Let $m$ and $n > 0$ be real, let $w$ be a toroidal harmonic $P^m_{n-1/2}(\cosh\eta)$ or $Q^m_{n-1/2}(\cosh\eta)$ of half-integer degree, $\eta > 0$, and put $F(\eta) = (\sinh\eta)^{1/2}\,w(\eta)$. Then*

$$
  F''(\eta) \;=\; Q(\eta)\,F(\eta),
  \qquad
  Q(\eta) \;=\; n^2 + \frac{m^2 - \tfrac14}{\sinh^2\eta}.
$$

*If $m^2 < \tfrac14$, then $Q$ increases strictly from $-\infty$ to $n^2$ on $(0, \infty)$, so it has exactly one zero $\eta_0$, given by $\sinh\eta_0 = (\tfrac14 - m^2)^{1/2}/n$, and this turning point is simple.*

In $x = \cosh\eta$ the associated Legendre equation of degree $\nu = n - \tfrac12$ and order $m$ reads $(\sinh\eta\,w')'/\sinh\eta = \bigl(\nu(\nu+1) + m^2/\sinh^2\eta\bigr)\,w$. The factor $(\sinh\eta)^{1/2}$ removes the first-derivative term, adding $\tfrac14 + \tfrac14\sinh^{-2}\eta - \tfrac12\sinh^{-2}\eta$ to the coefficient, and $\nu(\nu+1) + \tfrac14 = n^2$. The derivative $Q'(\eta) = 2(\tfrac14 - m^2)\cosh\eta/\sinh^3\eta$ is positive for $m^2 < \tfrac14$, which gives the zero and its simplicity.

The normal form is the starting point of the Liouville–Green method with error bounds \cite{olver1974}. At an isolated simple turning point the uniform comparison equation is Airy's equation (Chapter 11); at the double pole $\eta = 0$ of $Q$ it is of Bessel type (Chapter 12). The parabolic-cylinder (Weber) equation $W''(\zeta) = (\tfrac14\zeta^2 + a)\,W(\zeta)$ is the comparison equation when two turning points coalesce \cite{olver1974,olver1975}. [A remark](#rem:qbeta-toroidal-harmonics-reading) gives the reading that relates these functions to the Habiro trace.
