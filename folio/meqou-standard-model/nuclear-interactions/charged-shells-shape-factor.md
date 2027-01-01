*Let $K$ be an ordered field. For finitely many charges $P_i \in K$ on concentric spheres of radii $r_i > 0$ put*
$$
  \mathcal E = \frac12\sum_{i,j} \frac{P_iP_j}{\max(r_i, r_j)}, \qquad M = \sum_i P_ir_i^2, \qquad Q = \sum_i P_i, \qquad F = \frac{\mathcal E^2 M}{Q^5} ,
$$
*and let $Q \ne 0$.*

*(a) Replacing all $r_i$ by $\lambda r_i$ with $\lambda > 0$ divides $\mathcal E$ by $\lambda$, multiplies $M$ by $\lambda^2$, and does not change $F$.*

*(b) Replacing all $P_i$ by $cP_i$ with $c \ne 0$ does not change $F$.*

*(c) For a single shell $F = \tfrac14$.*

By Newton's shell theorem $\mathcal E$ is the electrostatic energy of the shells in Gaussian units \cite{jackson1999}. If $M/Q > 0$ and $r = \sqrt{M/Q}$ is the root-mean-square radius, then $\mathcal E = f\,Q^2/r$ with $f^2 = F$. This $f$ is the number that [the comparison of charge shapes](#meqou-empirics:prop:mirror-coulomb-error-cancellation) gives for a ball, a Gaussian, a thin shell and an exponential density.

Take the radii on a geometric lattice, $r_k = p^k$ with $p > 0$, $p \neq 1$, for finitely many integers $k$. A shift of all $k$ by the same integer is a dilation, so by (a) it does not change $F$. A theory that is invariant under such a shift can therefore predict the number $f$, but it fixes the radius $r$ and the energy $\mathcal E$ at most up to a power of $p$. One length has to come from elsewhere.

The value $\tfrac14$ in (c) is not the minimum of $F$, not even for positive charges. For the charges $\tfrac34$ at $r = 1$ and $\tfrac14$ at $r = \tfrac12$ one finds $\mathcal E = \tfrac{17}{32}$ and $M = \tfrac{13}{16}$, so $F = \tfrac{3757}{16384} < \tfrac14$.
