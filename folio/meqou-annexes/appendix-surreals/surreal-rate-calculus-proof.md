Every claim is an order comparison between a bounded multiple of a power of $\varepsilon$ and a standard real, and each reduces to the single fact that a positive infinitesimal lies below every positive standard real ([Reeb infinitesimal](#meqou-foundations:def:reeb-epsilon)). The two-sided bounds turn statements about $\Delta_q$ and $\Omega_q$ into statements about $\varepsilon^3$ and $\varepsilon^{-1}$; the constants $c_1, C_1, c_2, C_2$ are standard, so they can be moved to the other side of an inequality without leaving the standard reals. Two consequences of infinitesimality are used throughout: $0 < \varepsilon < 1$ (compare with the standard real $1$), and therefore $\varepsilon^k \le \varepsilon$ for every $k \ge 1$. Also every positive standard real $r$ stays positive in the extension, because $0 < \varepsilon < r$.

1. *Positivity.* $\Delta_q \ge c_1\varepsilon^3 > 0$ and $\Omega_q \ge c_2\varepsilon^{-1} > 0$, since $c_1, c_2$ and $\varepsilon$ are positive.

2. *Infinitesimal gap.* Given a standard $\lambda > 0$, the number $\lambda / C_1$ is a positive standard real, so $\varepsilon < \lambda / C_1$. Then $\varepsilon^3 \le \varepsilon < \lambda / C_1$, and multiplying by $C_1 > 0$ gives $\Delta_q \le C_1\varepsilon^3 < \lambda$. Only the upper bound on $\Delta_q$ is needed.

3. *Transfinite period.* Given a standard $\lambda > 0$, apply infinitesimality to the standard real $c_2/\lambda$: $\varepsilon < c_2/\lambda$, that is, $\varepsilon\lambda < c_2$. Multiplying by $\varepsilon^{-1} > 0$ gives $\lambda < c_2\varepsilon^{-1} \le \Omega_q$. Only the lower bound on $\Omega_q$ is needed.

4. *Squeeze.* The bounds give $\Delta_q \le C_1\varepsilon^3$ and $c_2\varepsilon^{-1} \le \Omega_q$, so it suffices to show $C_1\varepsilon^3 < c_2\delta^2\varepsilon^{-1}$. Multiplying by $\varepsilon > 0$, this is
$$
  C_1\,\varepsilon^4 \;<\; c_2\,\delta^2 .
$$
The right side is a positive standard real, so $c_2\delta^2 / C_1$ is a positive standard real and $\varepsilon < c_2\delta^2/C_1$; since $\varepsilon^4 \le \varepsilon$, also $\varepsilon^4 < c_2\delta^2/C_1$, which is the displayed inequality. Hence
$$
  \Delta_q \;\le\; C_1\varepsilon^3 \;<\; c_2\,\delta^2\,\varepsilon^{-1} \;\le\; \delta^2\,\Omega_q .
$$
The cost $\delta^2\Omega_q$ is transfinite and the gap $\Delta_q$ is infinitesimal, so the inequality has room of every standard size; the proof only needs the infinitesimal $\varepsilon^4$ to fall below one standard threshold. For a rogue-zero cost with $E(\delta) \ge \delta^2\,\Omega_q$ the same chain gives $\Delta_q < E(\delta)$.

The argument uses no property of $\mathbb{R}(\varepsilon)$ beyond its being an ordered field containing the standard reals in which $\varepsilon$ is a positive infinitesimal, so it holds verbatim in $\mathbf{No}$ and in the hyperreals. $\square$
