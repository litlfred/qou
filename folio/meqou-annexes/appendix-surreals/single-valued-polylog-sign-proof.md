Differentiating a polylogarithm lowers its weight by one. The sign in weight $0$ is visible, and integration along a radius carries it up. In odd weight the same sign makes the function decrease along the circle.

*Positive imaginary part.* Let $\operatorname{Im} z > 0$. We show that $\operatorname{Im} \mathrm{Li}_s(z) > 0$ for every $s \ge 0$ if $|z| < 1$, and for every $s \ge 2$ if $|z| = 1$. In weight $0$ we have $\mathrm{Li}_0(z) = z/(1 - z)$, whose imaginary part is $\operatorname{Im} z / |1 - z|^2 > 0$. For the step from $s$ to $s + 1$, follow the radius $u \mapsto uz$. The derivative law $w\,\mathrm{Li}_{s+1}'(w) = \mathrm{Li}_s(w)$ gives
$$
  \frac{d}{du} \operatorname{Im} \mathrm{Li}_{s+1}(uz) = \frac{\operatorname{Im} \mathrm{Li}_s(uz)}{u} > 0 \qquad (0 < u < 1).
$$
So $\operatorname{Im} \mathrm{Li}_{s+1}(uz)$ increases strictly from its value $0$ at $u = 0$, and it is positive at $u = 1$. On the circle the series is continuous up to $u = 1$ once the weight is at least $2$, and the points $uz$ with $u < 1$ lie in the open disc, so the same argument applies.

*Even weight.* Let $0 < |z| \le 1$ and $\operatorname{Im} z > 0$. Then $-\log|z| \ge 0$, so every coefficient in $L_m$ is non-negative. The term $r = 0$ is $\mathrm{Li}_m(z)$, with positive imaginary part. The other terms have non-negative imaginary part when $|z| < 1$, and vanish when $|z| = 1$. So $D_m(z) > 0$. If $|z| > 1$, then $1/\bar z$ lies in the upper half of the disc. Inversion and complex conjugation each change the sign of $D_m$, so $D_m(z) = D_m(1/\bar z) > 0$. Conjugation gives the lower half plane, and it also gives $D_m = -D_m = 0$ on the real line.

*Decrease along the circle.* Let $m \ge 3$. Differentiating the series term by term gives $\frac{d}{d\theta} \mathrm{Li}_m(e^{i\theta}) = i\,\mathrm{Li}_{m-1}(e^{i\theta})$. So $f(\theta) = \operatorname{Re} \mathrm{Li}_m(e^{i\theta})$ has derivative $-\operatorname{Im} \mathrm{Li}_{m-1}(e^{i\theta})$, which is negative on $(0, \pi)$ by the first step. Hence $f$ is strictly decreasing on $[0, \pi]$ and has at most one zero.

*Where the zero is.* For $|z| \le 1$ and $m \ge 3$ the terms after the first are small:
$$
  |\mathrm{Li}_m(z) - z| \le \sum_{k \ge 2} \frac{1}{k^3} \le \sum_{k \ge 2} \frac{1}{(k-1)k(k+1)} = \frac14 .
$$
So $f(\theta) > 0$ whenever $\cos\theta > \tfrac14$, and $\mathrm{Li}_m(-1) \le -\tfrac34$. In $\mathrm{Li}_m(z) + \mathrm{Li}_m(-z)$ only the even powers of $z$ survive, which gives $\mathrm{Li}_m(z) + \mathrm{Li}_m(-z) = 2^{1-m}\,\mathrm{Li}_m(z^2)$. At $z = i$ the two terms on the left are complex conjugates, so $2 f(\pi/2) = 2^{1-m}\,\mathrm{Li}_m(-1) < 0$. By continuity $f$ has a zero $\theta_m$ in $[0, \pi/2)$, and there $\cos\theta_m \le \tfrac14$.

*Roots of unity.* We have $\cos\tfrac{\pi}{3} = \tfrac12$ and $\cos\tfrac{2\pi}{5} = \tfrac{\sqrt5 - 1}{4}$, both greater than $\tfrac14$, so $f$ is positive at $\zeta_6$ and $\zeta_5$. The angles of $i$ and $\zeta_5^2$ are at least $\tfrac{\pi}{2}$, so $f$ is negative there. The other two primitive fifth roots of unity are the conjugates of $\zeta_5$ and $\zeta_5^2$, and $\operatorname{Re} \mathrm{Li}_m$ does not change under conjugation. $\square$
