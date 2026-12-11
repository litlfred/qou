*Let $\Delta_q \geq 0$ be the $q$-Laplacian on the Reeb bundle, with orthonormal eigenmodes $e_k$ and the [discrete spectrum](#conj:discrete-vortex-spectrum) $\lambda_k^{(q)} = [k]_q^2\,\hbar_q/L_q^2$. The :refterm[brane]{#brane} tower is the jet prolongation obtained from the [$q$-resolvent](#def:q-resolvent) of the [$q$-heat equation](#def:q-heat-equation) at $s = \hbar_q^{-2}$:*
$$
  T(\rho)
  \;=\;
  \rho - s\,R_q(s)\,\rho
  \;=\;
  \hbar_q^2\Delta_q\bigl(1 + \hbar_q^2\Delta_q\bigr)^{-1}\rho
  \;=\;
  \sum_{n \geq 1} (-1)^{n+1}\,\hbar_q^{2n}\,\Delta_q^{n}(\rho).
$$
*Then, for every $q > 1$:*

1. *$T$ is bounded on every mode: $\|T(\rho)\|_{L^2} \leq \|\rho\|_{L^2}$.*
2. *The tower is dominated by the single-jet term, in the graph norm of $\Delta_q^2$:*
$$
  \boxed{\;
  \bigl\|\,T(\rho) - \hbar_q^2 \,\Delta_q(\rho)\,\bigr\|_{L^2}
  \;\leq\;
  \hbar_q^4 \, \bigl\|\Delta_q^2 \rho\bigr\|_{L^2}
  \;}
$$
   *for every $\rho$ in the domain of $\Delta_q^2$.*
3. *On a mode with $\hbar_q^2\lambda_k^{(q)} < 1$ the alternating series converges to $T(e_k)$. On a mode with $\hbar_q^2\lambda_k^{(q)} \geq 1$ the series with all signs positive diverges.*

The alternating sign is the sign of the dissipative $q$-heat flow $\partial_t u = -\Delta_q u$. Its role is the damping of high modes: $\lambda_k^{(q)}$ grows like $q^{2k}$, so the series with all signs positive diverges on every mode past a finite threshold, while the resolvent form stays below $1$ on every mode.

**Backup: the tower with all signs positive.** The alternative tower $T_+(\rho) = \sum_{n \geq 1} \hbar_q^{2n}\Delta_q^{n}(\rho)$ is kept as a backup form. On a mode $e_k$ it is the geometric series $\sum_{n\geq 1} x^n = x/(1-x)$ with $x = \hbar_q^2\lambda_k^{(q)}$, so it converges exactly on the modes with $\hbar_q^2\lambda_k^{(q)} < 1$ (at $q_0$ with $L_q^2 = \hbar_q$, the modes $k \leq 8$) and diverges on all others. On that band its single-jet remainder is $x^2/(1-x)$. It corresponds to the resolvent $(s - \Delta_q)^{-1}$ of the time-reversed flow $\partial_t u = +\Delta_q u$, not to the [$q$-heat equation](#def:q-heat-equation). The earlier bound $\hbar_q^4\|\rho\|\,q^{-2}/(1-q^{-2})$ holds for $T_+$ on the lowest mode $k = 1$.
