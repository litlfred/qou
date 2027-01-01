> *General Volume 0 foundation:* The reduction of the unit-circle five-term relation to the Clausen duplication formula is proved in Volume 0 ([unit-circle Clausen pentagon](#meqou-foundations:prop:clausen-unit-circle-pentagon)).

Let $\mathrm{Cl}_2(\theta) = \sum_{k \ge 1} \sin(k\theta)/k^2$ be the Clausen function, and consider the five arguments
$$
x, \qquad y, \qquad \frac{y}{x}, \qquad \frac{1 - x^{-1}}{1 - y^{-1}}, \qquad \frac{1 - x}{1 - y}
$$
of the five-term relation of the dilogarithm \cite{zagier1986}, with $x, y \in \mathbb{C} \setminus \{0, 1\}$ and $x \neq y$.

1. All five lie on the unit circle if and only if $|x| = 1$ and $y = x^{-1}$. They are then $x,\ x^{-1},\ x^{-2},\ -x^{-1},\ -x$, with $x^2 \neq 1$.
2. Let $c_0, \dots, c_4 \in \mathbb{R}$ be angles of these five points, and let $\theta = c_0$. Then
$$
\mathrm{Cl}_2(c_0) - \mathrm{Cl}_2(c_1) + \mathrm{Cl}_2(c_2) - \mathrm{Cl}_2(c_3) + \mathrm{Cl}_2(c_4) \;=\; 2\,\mathrm{Cl}_2(\theta) - 2\,\mathrm{Cl}_2(\pi - \theta) - \mathrm{Cl}_2(2\theta) .
$$

So the five-term relation on the unit circle is the duplication formula $\mathrm{Cl}_2(2\theta) = 2\,\mathrm{Cl}_2(\theta) - 2\,\mathrm{Cl}_2(\pi - \theta)$, a relation in one angle and not in two or three. The two-parameter relation needs points off the circle and the Bloch–Wigner function.
