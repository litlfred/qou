*Item 1.* The cubic is negative at $0$ and positive at $1$, so it has a real root $t$ in $(0,1)$. The other two roots have sum $2 - t$ and product $1/t$, and $(2-t)^2 - 4/t < 4 - 4 = 0$ because $0 < t < 1$. So they are not real, and they form a conjugate pair $a, \bar a$ with $\mathrm{Im}\,a > 0$. Expanding $(1-y)^3 - y^2$ gives $-(y^3 - 2y^2 + 3y - 1)$, so the two equations have the same solutions.

*Item 2.* No root is $0$ or $1$, so exponentiating gives $y^2/(1-y)^3 = 1$ and $2\log y - 3\log(1-y) = 2\pi i\,k$ for an integer $k$. Taking imaginary parts,
$$
2\pi k = 2\arg y - 3\arg(1-y) .
$$
For $y = t$ both arguments vanish, so $k = 0$. The real part of $a$ is $(2-t)/2 < 1$, so $1 - a$ lies in the right half plane and below the real axis. Hence $0 < \arg a < \pi$ and $-\pi/2 \le \arg(1-a) < 0$, which puts $2\pi k$ strictly between $0$ and $7\pi/2$. The only multiple of $2\pi$ in that range is $2\pi$ itself, so $k = 1$. Conjugation changes the sign of both arguments, so $k = -1$ at $\bar a$.

*Item 3.* The dilogarithm satisfies
$$
\mathrm{Li}(y) + \mathrm{Li}(1-y) = \frac{\pi^2}{6} - \log y\,\log(1-y)
$$
on the interval $(0,1)$. Both sides are analytic on the connected set $\mathbb{C} \setminus ((-\infty,0] \cup [1,\infty))$, so the identity holds there, and all three roots lie in that set. By item 2, $\log(1-y) = \tfrac13\bigl(2\log y - 2\pi i\,k\bigr)$, and therefore
$$
\mathrm{Li}(y) + \mathrm{Li}(1-y)
= \frac{\pi^2}{6} - \frac23(\log y)^2 + \frac{2\pi i}{3}\,k \log y .
$$
Adding the three equations, with $k = 1, -1, 0$, gives the claim. $\square$
