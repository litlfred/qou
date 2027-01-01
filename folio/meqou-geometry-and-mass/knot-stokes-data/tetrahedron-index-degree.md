*Let $I(m,e)$ be the [tetrahedron index](#prop:tetrahedron-index-triality), a formal Laurent series over $\mathbb{Z}$ in $t$, with $q = t^2$. Write $x_+ = \max(x,0)$ and put*
$$
  d(m,e) = m_+(m+e)_+ + (-m)_+\,e_+ + (-e)_+(-e-m)_+ + \max(0, m, -e).
$$

*(a) $d(m,e) \ge 0$, and the coefficient of $t^k$ in $I(m,e)$ is $0$ for every $k < d(m,e)$. In particular $I(m,e)$ is a power series in $t$.*

*(b) If $m \le 0 \le e$, then $d(m,e) = -me$, and the coefficient of $t^{-me}$ in $I(m,e)$ is $1$.*

*(c) $t^{em} I(m,e)$ is a series in $q$: the coefficient of $t^k$ in $I(m,e)$ is $0$ if $k + em$ is odd.*

The function $d$ is one quadratic on each of the three cones
$$
\begin{aligned}
  m \le 0 \le e &: & d &= -me, \\
  e \le 0,\ e + m \le 0 &: & d &= e(e+m) - e, \\
  m \ge 0,\ e + m \ge 0 &: & d &= m(m+e) + m .
\end{aligned}
$$
They cover the plane, and the symmetry $(m,e) \mapsto (e,-e-m)$ permutes them. In sums over a lattice of products of indices, as for the [figure-eight knot](#prop:figure-eight-index-stokes-entry) and for [$5_2$](#prop:fivetwo-constants-from-index), this bound is what makes each coefficient a finite sum.
