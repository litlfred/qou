*Let $\Delta_q \geq 0$ be the $q$-Laplacian on the Reeb bundle, with a complete orthonormal family of eigenmodes $e_k$ and eigenvalues $\lambda_k^{(q)} \geq 0$ (on a vortex filament they are $\lambda_k^{(q)} = [k]_q^2\,\hbar_q/L_q^2$; the statement uses only $\lambda_k^{(q)} \geq 0$), so that $\rho = \sum_k c_k e_k$ with $\|\rho\|_{L^2}^2 = \sum_k c_k^2$. The :refterm[brane]{#meqou-annexes:brane} tower is the jet prolongation obtained from the [$q$-resolvent](#meqou-foundations:def:q-resolvent) of the [$q$-heat equation](#meqou-foundations:def:q-heat-equation) at $s = \hbar_q^{-2}$:*
$$
  T(\rho)
  \;=\;
  \rho - s\,R_q(s)\,\rho
  \;=\;
  \hbar_q^2\Delta_q\bigl(1 + \hbar_q^2\Delta_q\bigr)^{-1}\rho
  \;\sim\;
  \sum_{n \geq 1} (-1)^{n+1}\,\hbar_q^{2n}\,\Delta_q^{n}(\rho),
$$
*where the power series on the right is the formal expansion of the resolvent, convergent mode by mode exactly as item 3 says.*
*Then, for every $q > 1$:*

1. *$T$ is a contraction: $\|T(\rho)\|_{L^2} \leq \|\rho\|_{L^2}$.*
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

The tower with all signs positive, kept as a backup form, and its numerical behaviour at $q_0$ are discussed in [the brane-tower comparison](#meqou-empirics:rem:brane-tower-q-laplacian-decay-comparison).
