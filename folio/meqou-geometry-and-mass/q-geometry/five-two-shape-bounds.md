*Let $t$ be the real root of $g(X) = X^3 - 2X^2 + 3X - 1$, and $y_1$ the shape of the
[$5_2$ volume constant](#prop:five-two-volume-constant). Then*

$$
y_1 = \frac{2 - t}{2} + \frac{\sqrt{3t^2 - 4t + 8}}{2}\, i,
\qquad
\frac{2}{5} < t < \frac{9}{20},
$$

$$
\frac{31}{40} < \operatorname{Re} y_1 < \frac{4}{5},
\qquad
\frac{13}{10} < \operatorname{Im} y_1 < \frac{33}{25},
\qquad
|y_1| > 1 .
$$

*Proof.* Dividing $g$ by $X - t$ leaves a quadratic whose roots are $y_1$ and $\bar y_1$; this gives
the displayed form of $y_1$. Since $g'(x) = 3(x - 2/3)^2 + 5/3 > 0$, $g$ is strictly increasing, and
$g(2/5) < 0 < g(9/20)$ places $t$ in the stated interval. The bounds on $\operatorname{Re} y_1$ and
on the radicand $3t^2 - 4t + 8 \in (34/5,\, 69/10)$ follow by monotonicity on that interval, and the
bounds on $\operatorname{Im} y_1$ follow from the radicand. Finally
$|y_1|^2 = (\operatorname{Re} y_1)^2 + (\operatorname{Im} y_1)^2 > (31/40)^2 + (13/10)^2 > 1$; equivalently,
the cubic gives $t\,|y_1|^2 = 1$, so $|y_1|^2 = 1/t > 20/9$.
$\square$

The real root $t$ is obtained from the intermediate value theorem; the brackets give explicit rational
bounds on it. All constants are rationals. The inequality
$|y_1| > 1$ means that a partial sum of the :refterm[power series]{#meqou-annexes:power-series} of $\mathrm{Li}_2$ cannot be used to bound
the volume constant: the series diverges at $y_1$, which is why item 1 of the [$5_2$ volume constant](#prop:five-two-volume-constant) uses the continued function.
