*Let $K$ be an ordered field, $N \ge 1$ and $\tau_{il} \in K$ for $0 \le i < l < N$, read as the energy passing per unit time from mode $i$ to mode $l$. Put*
$$
  T_j = \sum_{i<j}\tau_{ij} - \sum_{j<l<N}\tau_{jl}, \qquad \Pi_n = \sum_{i<n\le l<N}\tau_{il} \qquad (0 \le n \le N),
$$
*and let the energies change at the rates $\dot e_j = T_j - d_j$ with dissipations $d_j \in K$.*

*(a) $\sum_{j<n}T_j = -\Pi_n$, $\sum_{n\le j<N}T_j = \Pi_n$ and $\sum_{j<N}T_j = 0$. If all $\tau_{il} \ge 0$, then $\Pi_n \ge 0$.*

*(b) If $\sum_{j<n}d_j \le \kappa$, then $\Pi_n \ge -\sum_{j<n}\dot e_j - \kappa$.*

*(c) Call $y \in K$ infinitesimal if $m|y| < 1$ for all $m \in \mathbb{N}$, and finite if $|y| < m$ for some $m$. Let $0 < \delta \le 1$, $\nu \le \delta$, $u_j \geq 0$ and $d_j = \nu\lambda(u_j)\,a_j^2$ with $\lambda(u) = (1+\delta)\,u\,\bigl((1+\delta)(1+u) - 1\bigr)/\bigl(\delta^2(1+u)\bigr)$. Suppose that $4u_j(u_j+\delta) \le \eta\,\delta$ for $j < n$ with $\eta$ infinitesimal, that $\sum_{j<n}a_j^2$ is finite, and that the loss $-\sum_{j<n}\dot e_j$ is positive and not infinitesimal. Then $\Pi_n$ is not infinitesimal.*

At $u_j = q^{2j} - 1$ and $\delta = q^2 - 1$, $\lambda(u_j)$ is the eigenvalue $\lambda_j$ of [the little $q$-Legendre modes](#prop:little-q-legendre-norm-recurrence), and (c) concerns the modes below the window of [the one-link model](#prop:one-link-transfer-dissipation-scales). It says that if those modes lose energy at a rate that is not infinitesimal, the energy has crossed the cut, because their own dissipation cannot account for it.

The chain is a model: only the rule that a pair exchanges energy directly is kept. No known transfer of the $q$-Navier–Stokes flow is shown to satisfy its hypotheses, and in particular the coupling $\Gamma$ of [the sign law](#prop:triad-coupling-spectral-sign-law) does not conserve energy on a triad, so it does not have the form $T_j$ of this statement.
