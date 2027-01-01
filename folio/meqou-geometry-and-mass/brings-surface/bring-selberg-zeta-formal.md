*Let $R$ be a commutative ring, $q, x \in R$, and write $E_K(x) = \prod_{k<K}(1 - x q^k)$ for the $K$-truncated Euler factor and $[K]_q = \sum_{k<K} q^k$ for the $q$-integer.*

*(i) (Shift) $E_{K+1}(x) = (1 - x)\,E_K(qx)$.*

*(ii) (Logarithm) Let $I \subseteq R$ be an ideal with divided powers $y \mapsto y^{[m]}$, and put $\ell_m(y) = (m-1)!\,y^{[m]}$, so that $m\,\ell_m(y) = y^m$ for $y \in I$ and $m \ge 1$. For $x \in I$,*

$$
  \sum_{k<K} \ell_m(q^k x) \;=\; [K]_{q^m}\,\ell_m(x).
$$

*(iii) (Bring's systole) If $\varphi^2 = \varphi + 1$ and $\varepsilon$ is a unit with $\varepsilon^2 = (2 + 5\varphi)\varepsilon - 1$, then $\varepsilon^2 + \varepsilon^{-2} = 27 + 45\varphi$.*

For a compact hyperbolic surface, Selberg's zeta function is $Z(s) = \prod_\gamma \prod_{k \ge 0}(1 - N(\gamma)^{-s-k})$, the outer product over primitive closed geodesics, with $N(\gamma) = e^{\ell(\gamma)}$. With $q_\gamma = N(\gamma)^{-1}$ and $x_\gamma = N(\gamma)^{-s}$ each Euler factor is the $q$-Pochhammer symbol $(x_\gamma; q_\gamma)_\infty$, the limit of $E_K(x_\gamma)$ at $q = q_\gamma$. Under this reading, (i) is the finite form of $Z_\gamma(s) = (1 - N(\gamma)^{-s})\,Z_\gamma(s+1)$, the difference equation that the continuation of $Z$ has to respect. In (ii), $\ell_m(y)$ is the coefficient $y^m/m$ of $-\log(1-y)$ written without dividing by $m$, so, formally, the $m$-th coefficient of $-\log E_K(x)$ is $[K]_{q^m}\,\ell_m(x)$, which is integral once divided powers are given. On Bring's surface the [trace conditions](#prop:bring-length-spectrum-traces) give the systole's element a trace $t = 2 + 5\varphi$; its eigenvalue $\varepsilon$ satisfies $\varepsilon + \varepsilon^{-1} = t$, so $N = \varepsilon^2$, and (iii) says $N + N^{-1} = 27 + 45\varphi$, the trace of the square of the systole.

The limit $K \to \infty$, which needs $|q| < 1$, the convergence of the product over geodesics for $\mathrm{Re}\,s > 1$, and the continuation of $Z$ to $\mathbb{C}$ through Sarnak's zeta-regularised Fredholm formula [@sarnak1987] are not part of this statement.
