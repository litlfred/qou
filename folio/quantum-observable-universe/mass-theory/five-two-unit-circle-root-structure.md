*Let $x \in \mathbb{C}$ satisfy $|x| = 1$ and $\operatorname{Im} x > 0$, and put $c = \operatorname{Re} x = \cos\varphi$
with $\varphi \in (0,\pi)$. Consider the monic real cubic*
$$
p(Y) = Y^3 - 2c\,Y^2 + (2c+1)\,Y - 1 .
$$
*Then there are a real number $t \in (0,1)$ and complex numbers $y_2, y_3$ such that*
$$
p(Y) = (Y - t)(Y - y_2)(Y - y_3) \quad \text{for all } Y \in \mathbb{C},
$$
*and $\operatorname{Im}(x\,y_3) < 0$; if moreover $c < 0$, also $\operatorname{Im}(x\,y_2) < 0$.*

*Proof.* Step 1: a root in $(0,1)$. Since $p(0) = -1 < 0$ and $p(1) = 1 > 0$ for every $c$
(the terms in $c$ cancel at $Y = 1$), the intermediate value theorem gives a root $t \in (0,1)$.

Step 2: the remaining quadratic. Dividing by $Y - t$ leaves $Y^2 + \beta Y + \gamma$ with
$\beta = t - 2c$ and $\gamma = t^2 - 2ct + 2c + 1$. The relation $p(t) = 0$ is equivalent to
$t\gamma = 1$, and it yields
$$
(t - 2c)\,t(1-t) = t^2 + t - 1 =: W .
$$
Since $c \le 1$, also $t > 2/5$.

Step 3: signs. Let $y_2, y_3$ be the roots of the quadratic.

*Real roots* ($\beta^2 \ge 4\gamma$). Then $W \ge 0$. Indeed, if $W < 0$, the inequality
$\beta^2 \ge 4\gamma$ rearranges to $W^2 \ge 4t(1-t)^2$, while $W < 0$ bounds $t$ above by the
golden section and $t > 2/5$ bounds it below; on that interval $4t(1-t)^2 - W^2 > 0$,
a contradiction. With $W \ge 0$ we get $\beta \ge 0$, and $\gamma = 1/t > 0$, so both roots are
negative. For real $y$, $\operatorname{Im}(xy) = y \sin\varphi < 0$, so both inequalities hold.

*Conjugate pair* ($\beta^2 < 4\gamma$). Write $y = a \pm b\,i$ with $a = -\beta/2$, $b > 0$ and
$a^2 + b^2 = \gamma$. With $s = \sin\varphi > 0$, the inequality $s\,a < c\,b$ holds (it follows from the two Vieta relations
$2cR = 1 + 2aR$ and $2a(R-1) = R^2 - R - 1$, where $R = a^2 + b^2$). For the lower member
$y_3 = a - bi$ we have $\operatorname{Im}(x\,y_3) = s\,a - c\,b < 0$. For the upper member
$y_2 = a + bi$ we have $\operatorname{Im}(x\,y_2) = s\,a + c\,b < 2c\,b$, which is negative when $c < 0$. $\square$

The argument is real algebra together with one application of the intermediate value theorem. It
uses no continuity in $\varphi$ and no root tracking from a base point, and it contains no
hypothesis about the $5_2$ knot beyond the form of the cubic.
