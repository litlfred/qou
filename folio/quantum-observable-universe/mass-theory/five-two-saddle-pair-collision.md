For a real number $c \le 1$ consider the real cubic
$$
p_c(Y) = Y^3 - 2c\,Y^2 + (2c+1)\,Y - 1 .
$$
It has exactly one root $t = t(c)$ in $(0,1)$: one exists since $p_c(0) = -1 < 0 < 1 = p_c(1)$, and every other real root is negative (see the [root-structure proposition](#prop:five-two-unit-circle-root-structure)). The other two roots solve $Y^2 + \beta Y + \gamma = 0$ with
$$
\beta = t - 2c, \qquad \gamma = t^2 - 2ct + 2c + 1, \qquad t\gamma = 1 .
$$
Put $\Delta = \beta^2 - 4\gamma$. For $\varphi \in [0,\pi]$ write $t(\varphi)$ and $\Delta(\varphi)$ for these quantities at $c = \cos\varphi$; the two roots collide when $\Delta(\varphi) = 0$.

*Then $\Delta(\varphi) = 0$ for exactly one $\varphi_0 \in (0,\pi)$, namely*
$$
\varphi_0 = \arccos c^*, \qquad
c^* = \frac{3 - (5 + 4\sqrt{2})\sqrt{8\sqrt{2} - 11}}{4}.
$$

*Proof.* The relation $p_c(t) = 0$ gives
$$
\beta\, t(1-t) = t^2 + t - 1 =: W. \tag{1}
$$

*A zero or a nonnegative value of $\Delta$ forces $W \ge 0$.* If $\Delta \ge 0$ and $W < 0$, then $t < (\sqrt5-1)/2$ and, since $c \le 1$, $t > 2/5$; on that interval $4t(1-t)^2 - W^2 > 0$, whereas $\Delta \ge 0$ rearranges to $W^2 \ge 4t(1-t)^2$. So $W \ge 0$, hence $t \ge (\sqrt{5}-1)/2 > 1/2$, and by (1) $\beta \ge 0$.

*Existence.* The function $\Delta$ is continuous on $[0,\pi]$, because $t(\varphi)$ is: $\partial p_c/\partial Y \ge 7/4$ at the root $t$, and the root is unique in $(0,1)$. At $\varphi = 0$ we have $\beta = t - 2 < 0$, so $\Delta(0) < 0$ by the previous paragraph (a value $\Delta \ge 0$ would force $\beta \ge 0$). At $\varphi = \pi$ we have $c = -1$, $\beta = t+2$, $\gamma = 1/t$, so $\Delta(\pi) = (t(t+2)^2 - 4)/t$. The cubic $p_{-1}(t) = 0$ turns the numerator into $2t^2 + 5t - 3 = (2t-1)(t+3)$. To see $t > 1/2$ there, note that $t^2 \le 1 - t$ would give $t^3 \le t - t^2$ while the cubic gives $t^3 = 1 + t - 2t^2$, forcing $t^2 \ge 1$, which contradicts $t < 1$; so $t^2 + t - 1 > 0$ and $t > (\sqrt5-1)/2 > 1/2$. Thus $\Delta(\pi) > 0$, and the intermediate value theorem gives a zero in $(0,\pi)$.

*Location.* Eliminating $c$ with $p_c(t) = 0$ gives
$$
\Delta(\varphi)\, t^2 (t-1)^2 = E(t), \qquad E(t) = t^4 - 2t^3 + 7t^2 - 6t + 1 .
$$
At a zero of $\Delta$ we have $E(t) = 0$ and, by the above, $t > 1/2$. Now $E = w^2 + 6w + 1$ with $w = t^2 - t$, so $w = -3 \pm 2\sqrt{2}$. For $t \in (1/2, 1)$ we have $w \in (-1/4, 0)$, and $-3 - 2\sqrt2 < -1/4$, so $w = 2\sqrt{2} - 3$, that is $t(1-t) = (\sqrt{2}-1)^2$. Since $1 - 4(\sqrt2 - 1)^2 = 8\sqrt2 - 11 > 0$, the two solutions of this quadratic in $t$ are $(1 \pm \sqrt{8\sqrt2-11})/2$, and $t > 1/2$ selects
$$
t^* = \frac{1 + \sqrt{8\sqrt{2} - 11}}{2}.
$$
(The other root of $E$ in $(0,1)$, near $0.219$, has $t < 1/2$ and is excluded.) The cubic is linear in $c$: $2c\,t(t-1) = t^3 + t - 1$, and $t^*(t^*-1) = 2\sqrt2 - 3 \ne 0$, so $c$ is determined by $t^*$; direct substitution gives $c = c^*$. Since $\cos$ is injective on $[0,\pi]$, $\varphi = \arccos c^*$. This proves uniqueness; the existence part shows the value is attained. $\square$

The closed form involves only $\sqrt{2}$ and $\sqrt{8\sqrt{2}-11}$, and no numerical value enters the proof. The Lean statement `collision_eq_arccos` is the uniqueness and location half; the existence half is `exists_collision` and `pairDisc_arccos_collCos` in the same development.
