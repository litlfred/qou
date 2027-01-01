Consider the discriminant-$-23$ cubic equation $y^3 - 2y^2 + 3y - 1 = 0$ (equivalently $y^2 = (1 - y)^3$) \cite{garoufalidis-gu-marino2023peacock}.

1. **Root structure.** The cubic has one real root $t \in (0, 1)$ and one complex-conjugate pair $a, \bar{a}$ with $\operatorname{Im} a > 0$, forming the complete solution set of $y^2 = (1 - y)^3$.
2. **Branch integers.** Using the principal logarithm, the branch integers of $(a, \bar{a}, t)$ are $(+1, -1, 0)$:

$$
  2\log a - 3\log(1 - a) = 2\pi i, \qquad
  2\log \bar{a} - 3\log(1 - \bar{a}) = -2\pi i, \qquad
  2\log t - 3\log(1 - t) = 0.
$$

3. **Reflection sum across the three roots.** Summing over $y \in \{a, \bar{a}, t\}$,

$$
  \sum_{y} \mathrm{Li}_2(y) + \sum_{y} \mathrm{Li}_2(1 - y)
  \;=\; \frac{\pi^2}{2} - \frac{2}{3}\sum_{y} (\log y)^2 + \frac{2\pi i}{3}\bigl(\log a - \log \bar{a}\bigr).
$$
