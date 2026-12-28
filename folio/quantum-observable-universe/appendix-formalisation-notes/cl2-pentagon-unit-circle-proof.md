**Item 1.** Let all five points lie on the circle. Then $|x| = |y| = 1$, and the last point gives $|1 - x| = |1 - y|$. For $|z| = 1$ one has $|1 - z|^2 = (1 - z)(1 - z^{-1}) = 2 - z - z^{-1}$. So $x + x^{-1} = y + y^{-1}$. Multiplying by $xy$ turns this into
$$
(x - y)(xy - 1) = 0 .
$$
Geometrically, two points of the circle at the same distance from $1$ are equal or conjugate. Since $x \neq y$, it follows that $y = x^{-1}$, and $x^2 \neq 1$. The third point is $x^{-2}$. The last two are
$$
\frac{1 - x^{-1}}{1 - x} = -x^{-1}, \qquad \frac{1 - x}{1 - x^{-1}} = -x .
$$
Conversely, these five points lie on the circle if $x$ does.

**Item 2.** The function $\mathrm{Cl}_2$ has period $2\pi$, so its value depends only on the point of the circle, and it is odd. By item 1 the five points have the angles $\theta$, $-\theta$, $-2\theta$, $\pi - \theta$ and $\theta - \pi$. The five terms of the sum are therefore
$$
\mathrm{Cl}_2(\theta), \quad +\mathrm{Cl}_2(\theta), \quad -\mathrm{Cl}_2(2\theta), \quad -\mathrm{Cl}_2(\pi - \theta), \quad -\mathrm{Cl}_2(\pi - \theta),
$$
and they add up to the right-hand side. $\square$
