*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the single-valued polylogarithm sign law](#meqou-geometry-and-mass:prop:single-valued-polylog-zeros); this annex entry preserves the original cross-reference target and annex context.

For $m \ge 2$ and $0 < |z| \le 1$ let
$$
  L_m(z) = \sum_{r=0}^{m-1} \frac{(-\log|z|)^r}{r!}\, \mathrm{Li}_{m-r}(z), \qquad \mathrm{Li}_s(z) = \sum_{n \ge 1} \frac{z^n}{n^s} .
$$
For even $m$ the *single-valued polylogarithm* $D_m$ is $\operatorname{Im} L_m$ on the unit disc, continued to the plane by $D_m(1/z) = -D_m(z)$ \cite[§1]{zagier1990}, with $D_m(0) = 0$. For $|z| = 1$ only the term $r = 0$ counts. In weight $2$ this is the Bloch--Wigner function $D$. For odd $m$ it is $\operatorname{Re} L_m$ plus a multiple of $(\log|z|)^m$, so on the unit circle it is $\operatorname{Re} \mathrm{Li}_m$.

1. **Even weight.** Let $m \ge 2$ be even. Then $D_m(z) > 0$ for $\operatorname{Im} z > 0$ and $D_m(z) < 0$ for $\operatorname{Im} z < 0$. So $D_m(z) \ne 0$ exactly when $z$ is not real.
2. **Odd weight, on the unit circle.** Let $m \ge 3$ be odd. There is one angle $\theta_m$ with $\arccos\tfrac14 \le \theta_m < \tfrac{\pi}{2}$ such that, for $0 \le \theta \le \pi$, the value $D_m(e^{i\theta})$ is positive for $\theta < \theta_m$, zero for $\theta = \theta_m$ and negative for $\theta > \theta_m$.

In particular $D_m \ne 0$ at $\zeta_6$, at $i$ and at every primitive fifth root of unity, for every $m \ge 2$: in odd weight $D_m$ is positive at $\zeta_6$ and $\zeta_5$ and negative at $i$ and $\zeta_5^2$. In odd weight a non-real number can be a zero: $e^{i\theta_m}$ is one.
