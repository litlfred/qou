The imaginary part is computed from the inversion (Kummer reflection) formula for $\mathrm{Li}_3$. At a point on the unit circle, $1/z = \bar z$, so the left side of the formula is $2i$ times the imaginary part, while the right side is an explicit polynomial in $\log(-z)$, which at a root of unity is $i\pi$ times a rational number. The result is therefore a rational multiple of $\pi^3$.

**Via Kummer reflection formula.**

**Kummer reflection (Lewin 1991, Eq. 6.10):** for $z \notin (0, 1)$:

$$
  \mathrm{Li}_3(z) - \mathrm{Li}_3(1/z)
  \;=\;
  -\frac{\log^3(-z)}{6}
  - \frac{\pi^2 \log(-z)}{6}.
$$

**Apply at $z = \zeta_5 = e^{2\pi i / 5}$.**

*LHS.* $\mathrm{Li}_3(\zeta_5) - \mathrm{Li}_3(\zeta_5^{-1}) =
\mathrm{Li}_3(\zeta_5) - \overline{\mathrm{Li}_3(\zeta_5)} =
2 i\,\mathrm{Im}\,\mathrm{Li}_3(\zeta_5) = 2 i\,S_3(2\pi/5)$.

*RHS.* The principal-branch logarithm of $-\zeta_5$:

$$
  -\zeta_5 \;=\; e^{i (2\pi/5 + \pi)} \;=\; e^{i \cdot 7\pi/5}.
$$

Since $7\pi/5 > \pi$, principal logarithm reduces mod $2\pi$:

$$
  \log(-\zeta_5) \;=\; i\,(7\pi/5 - 2\pi) \;=\; -\frac{3 i \pi}{5}.
$$

Compute:

$$
  \begin{aligned}
    \log^3(-\zeta_5) &\;=\; \left(-\tfrac{3 i \pi}{5}\right)^3 \;=\; \frac{27 i \pi^3}{125}, \\
    -\frac{\log^3(-\zeta_5)}{6} - \frac{\pi^2 \log(-\zeta_5)}{6}
    &\;=\; -\frac{27 i \pi^3}{750} + \frac{3 i \pi^3}{30} \\
    &\;=\; i \pi^3 \left( -\tfrac{9}{250} + \tfrac{25}{250} \right)
    \;=\; \frac{16 i \pi^3}{250}
    \;=\; \frac{8 i \pi^3}{125}.
  \end{aligned}
$$

*Combine.* $2 i\,S_3(2\pi/5) = 8 i \pi^3 / 125$, so
$S_3(2\pi/5) = 4 \pi^3 / 125$.

**Second route, by the sine series.** The same value follows from the series itself. For $0 \le \theta \le 2\pi$ the sine series $\sum_{m \ge 1} \sin(m\theta)/m^3$ is the Fourier series of the cubic $(\theta^3 - 3\pi\theta^2 + 2\pi^2\theta)/12$, a rescaled Bernoulli polynomial $B_3$. At $\theta = 2\pi/5$ the three terms are $\tfrac{8}{125}\pi^3$, $-\tfrac{12}{25}\pi^3$ and $\tfrac45\pi^3$, which sum to $\tfrac{48}{125}\pi^3$; dividing by $12$ gives $4\pi^3/125$. This is the $n = 5$ case of the [closed form at every root of unity](#prop:cyclotomic-trilog-imaginary-closed-form), and it is the route the formal proof takes.

*Tate-rationality.* Since $(2\pi i)^3 = -8 \pi^3 i$,
$$
  i\,\mathrm{Im}\,\mathrm{Li}_3(\zeta_5) \;=\; \frac{4 \pi^3 i}{125} \;=\; -\frac{(2\pi i)^3}{250} \;\in\; (2\pi i)^3 \cdot \mathbb{Q}. \qquad \square
$$
