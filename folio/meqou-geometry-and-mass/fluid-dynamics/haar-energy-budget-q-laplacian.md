*Let $R$ be a commutative ring, $q \in R^\times$ with $q^n - 1$ a unit for every $n \ge 1$, and let $X_\pm, X_0$, $T = \theta_{q^{-1},q}$ and $h$ be as in [the invariance of the Haar functional](#meqou-foundations:prop:oq-su2-haar-bi-invariance). Put $L = X_+ \circ X_-$ and $\sigma = \theta_{q^{-2},1}$. For all $a, b, f, g, u \in \mathcal{O}_q(\mathrm{SU}(2))$ and $\nu \in R$:*

*(a) $h(X f \cdot T g) = -h(f \cdot X g)$ for $X \in \{X_+, X_-, X_0\}$;*

*(b) $h(a \cdot L b) = -q^2\, h\bigl(X_+ a \cdot X_-(T b)\bigr)$;*

*(c) the energy rate of the flow $\dot u = -\nu L u$ is*
$$
  h(\dot u \cdot u) + h(u \cdot \dot u) = \nu q^2 \Bigl( h\bigl(X_+u \cdot X_-(Tu)\bigr) + h\bigl(X_+u \cdot X_-(T\sigma u)\bigr) \Bigr).
$$

*(d) Let moreover $R$ be an ordered field with $0 < q \ne 1$ and $\nu \ge 0$. If $u^* = u$ and $Tu = \sigma u = u$, the rate in (c) is $2\nu q^2\, h(X_+u \cdot X_-u) \le 0$. In particular $h(u \cdot L u) \ge 0$ for $u = P(\beta\gamma)$ with $P$ a polynomial over $R$.*

So the pair term $h(X_+u \cdot X_-u)$, in which no Laplacian appears, gives the energy rate of $L$ up to the factor $2\nu q^2$, and on an eigenvector $Lu = \lambda u$ with $u = P(\beta\gamma)$ the rate is $-2\nu\lambda\,h(u^2)$. The twist $T$ in (b) is $1$ on polynomials in $\beta\gamma$ and moves the other weight blocks by a power of $q$.

The operator $L$ is close to the Casimir of [the Peter–Weyl eigenvalue result](#prop:quantum-peter-weyl-casimir). The fields satisfy $(1 - q^{-2})(X_+X_- - q^2X_-X_+) = \mathrm{id} - T^2$, so on vectors fixed by $T$ one has $q\,X_-X_+ = q^{-1}L$, and there the Casimir is $q^{-1}L$. The flow $\dot u = -\nu Lu$ is therefore a model of the viscous term on scalar modes. It is not derived here from the $q$-Laplacian $d_q\delta_q + \delta_qd_q$ on velocity forms in the [$q$-Navier–Stokes equation](#def:q-navier-stokes), and $\nu$ is any nonnegative scalar.
