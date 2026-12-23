*Let $\theta_1 = \arg y_1$, $\theta_2 = \arg\bigl(1/(1 - y_1)\bigr)$, $\theta_3 = \arg(1 - 1/y_1)$ be the dihedral angles of the
ideal tetrahedron of shape $y_1$ in the [$5_2$ volume constant](#prop:five-two-volume-constant).
Then*

$$
\frac{2\pi}{9} < \theta_3 < \frac{\pi}{4} < \theta_1 < \frac{\pi}{2},
\qquad \frac{\pi}{4} < \theta_2,
$$

*so all three angles exceed $2\pi/9$.*

*Proof.* Put $z = 1 - 1/y_1$, so $\theta_3 = \arg z$. Dividing the defining cubic of $y_1$ by $y_1^3$
gives $z^3 - z + 1 = 0$, hence $z^9 = (z-1)^3 = -3z^2 + 4z - 2$. Write $t$ for the real root of
$X^3 - 2X^2 + 3X - 1$. The cubic says $t\,|y_1|^2 = 1$, so $1/y_1 = t\,\bar y_1$, and both
$\operatorname{Re} z = (t^2 - 2t + 2)/2$ and $\operatorname{Im} z$ are explicit in $t$. From these,
$0 < \operatorname{Re} z < \sqrt{3}\operatorname{Im} z$ and $\operatorname{Im} z < \operatorname{Re} z$,
so $\pi/6 < \arg z < \pi/4$. On that window $9\arg z \in (3\pi/2,\, 9\pi/4)$, and
$\operatorname{Im}(z^9) > 0$ forces $9\arg z > 2\pi$. The sign of $\operatorname{Im}(z^9)$ reduces,
modulo the cubic, to the sign of $-3t^2 + 6t - 2$, which is positive once $t > 3/7$; that bracket
follows from $3^3/7^3 - 2\cdot 3^2/7^2 + 3\cdot 3/7 - 1 = -1/343 < 0$ and monotonicity, as in the
[shape bounds](#lem:five-two-shape-bounds). So
$\theta_3 > 2\pi/9$. Next, $\operatorname{Re} y_1 < \operatorname{Im} y_1$ and
$\operatorname{Re} y_1 > 0$ give $\pi/4 < \theta_1 < \pi/2$, and the angle sum $\pi$ with
$\theta_3 < \pi/4$ gives $\theta_2 > \pi/4$. $\square$

No value of a transcendental function is used: the comparison of an angle with $2\pi/9$ becomes the
sign of an imaginary part of a ninth power, and then a quadratic in $t$. The reduction modulo the
cubic is valid only at the root $t$; the bracket $t > 2/5$ is not enough, since
$-3(2/5)^2 + 6(2/5) - 2 = -2/25$.
