Let $J(b)$, $V$, the coefficients $c_n$ and the Borel transform $B(\zeta) = \sum_{n \ge 0} c_{n+1} \zeta^n/n!$ be as in [the theorem on the first singularity](#thm:figure-eight-borel-singularity). Let $S^{+}(q)$ be the [Stokes matrix of $4_1$](#prop:figure-eight-stokes-leading). Its entry $S^{+}_{11}$ has constant term $1$, so there are integers $p_n$ and $s_n$ with
$$
  1 - \frac{1}{S^{+}_{11}(q)} = \sum_{n \ge 1} p_n q^n = -8q - 73q^2 - 638q^3 - \cdots, \qquad
  -\frac{S^{+}_{21}(q)}{S^{+}_{11}(q)} = \sum_{n \ge 1} s_n q^n = 9q + 75q^2 + 642q^3 + \cdots .
$$

There is a function $\Phi$, holomorphic on $\mathbb{C} \smallsetminus (-\infty, 0]$, with the following properties.

1. *(One singular function.)* For every $s$ with $0 < s < V/\pi$ there is a function $h$, holomorphic for $|\delta| < s$, with
$$
  \Phi(\delta) = \frac{c_0}{\delta} + B(\delta) \log \delta + h(\delta) \qquad \text{for } |\delta| < s,\ \delta \notin (-\infty, 0],
$$
with the principal branch of the logarithm.

2. *(All singularities.)* For every $N \ge 0$ there is a function $H_N$, holomorphic on the strip $-3 < \operatorname{Im} \zeta < 2\pi (N+1)$, such that for $|\zeta| < V/\pi$
$$
  B(\zeta) = H_N(\zeta) + \frac{1}{2\pi} \left( 3\, \Phi\bigl(\tfrac{V}{\pi} - \zeta\bigr)
  + \sum_{n=1}^{N} \Bigl( i\, p_n\, \Phi(\zeta - 2\pi i n) + s_n\, \Phi\bigl(\tfrac{V}{\pi} + 2\pi i n - \zeta\bigr) \Bigr) \right) .
$$

3. *(Symmetry.)* The $c_n$ are real, and $B(\bar\zeta) = \overline{B(\zeta)}$ for $|\zeta| < V/\pi$.

**What the formula says**

The right side of part 2 is holomorphic on the strip without horizontal rays: one to the right from $V/\pi$, one to the left from each $2\pi i n$, and one to the right from each $V/\pi + 2\pi i n$. So $B$ continues to the half plane $\operatorname{Im}\zeta > -3$ without these rays. By part 3 it continues in the same way to the mirror image $\operatorname{Im}\zeta < 3$. The only possible singular points, where the rays start, are
$$
  \frac{V}{\pi}, \qquad 2\pi i n, \qquad \frac{V}{\pi} + 2\pi i n \qquad (n \in \mathbb{Z},\ n \ne 0).
$$

By part 1 the singularity at each point has the same shape. It is a pole with residue proportional to $c_0$ plus a logarithm times $B$ itself, multiplied by a constant. The constant is $3$ at $V/\pi$. At the other points it is $p_n$ or $s_n$, up to a factor $i$. Since $c_0 \ne 0$, the points $2\pi i n$ with $p_n \neq 0$ and $V/\pi + 2\pi i n$ with $s_n \ne 0$ are singular points.

**Where the points come from**

The number $V/\pi$ is the difference of the exponents of the two saddles of the state integral. The multiples of $2\pi i$ come from the second modulus $\tilde q = e^{-2\pi i/\tau}$: on the imaginary axis $\tau = it$ it is $e^{-2\pi/t}$, and each power of $\tilde q$ moves a singularity by $2\pi i$.

**Known results**

Garoufalidis, Gu and Mariño found this pattern of singularities, two vertical towers with integer constants, by numerical experiment and conjectured the series for the constants \cite{garoufalidis-gu-marino2021,garoufalidis-gu-marino2023peacock}. Fantini and Wheeler proved Borel summability and computed the Stokes matrices by deformation of contours \cite{fantini-wheeler2024}. The proof here uses only the $q$-difference equation of the knot, and it gives the Borel transform as an explicit sum of translates of $\Phi$.

**Non-claims**

The continuation of $B$ across the rays, to further sheets, is not described. Whether some of the integers $p_n$ or $s_n$ vanish is not decided. The knot $5_2$ is treated in [a separate theorem](#thm:fivetwo-borel-singularities).
