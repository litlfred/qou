*For $m \ge 2$ and $0 < |z| \le 1$, set*
$$
  L_m(z) \;=\; \sum_{r=0}^{m-1} \frac{(-\log|z|)^r}{r!}\,\mathrm{Li}_{m-r}(z), \qquad
  \mathrm{Li}_s(z) \;=\; \sum_{n \ge 1} \frac{z^n}{n^s}.
$$
*For even $m$, Zagier's single-valued polylogarithm $D_m$ \cite[§1]{zagier1990} equals $\operatorname{Im} L_m$ on the unit disc, continued to $\mathbb{C}$ by $D_m(1/z) = -D_m(z)$ with $D_m(0) = 0$ (reducing to the Bloch--Wigner dilogarithm at $m = 2$). For odd $m$, $D_m$ restricts on the unit circle to $\operatorname{Re}\mathrm{Li}_m$. Then:*

1. **Even weight.** *For every even $m \ge 2$, $D_m(z) > 0$ whenever $\operatorname{Im} z > 0$ and $D_m(z) < 0$ whenever $\operatorname{Im} z < 0$; hence $D_m(z) \ne 0$ if and only if $z \notin \mathbb{R}$.*
2. **Odd weight on the unit circle.** *For every odd $m \ge 3$, there exists a unique angle $\theta_m \in [\arccos\tfrac14, \tfrac{\pi}{2})$ such that, for $0 \le \theta \le \pi$, $D_m(e^{i\theta}) > 0$ for $\theta < \theta_m$, $D_m(e^{i\theta}) = 0$ for $\theta = \theta_m$, and $D_m(e^{i\theta}) < 0$ for $\theta > \theta_m$.*

*In particular, $D_m$ is nonzero at $\zeta_6$, $i$, and every primitive fifth root of unity for all $m \ge 2$: in odd weight $D_m$ is positive at $\zeta_6$ and $\zeta_5$, and negative at $i$ and $\zeta_5^2$.*

In odd weight a non-real number can be a zero of $D_m$: $e^{i\theta_m}$ is one.
