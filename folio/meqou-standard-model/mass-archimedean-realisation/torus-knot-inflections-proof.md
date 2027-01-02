*Item 1.* Differentiate with the product rule. The frame turns with the angle $pt$, so $e_1' = p\,e_2$ and $e_2' = -p\,e_1$. From $\gamma = \rho\,e_1 + rS\,e_3$ and $\rho' = -rqS$ one gets $\gamma'$, and once more $\gamma''$; the two contributions $-pqrS$ to the coefficient of $e_2$ add up. Only the four rules for $c, s, C, S$ are used.

*Item 2.* The frame is orthonormal and positively oriented because $c^2 + s^2 = 1$. The coefficient of $e_1$ is
$$
  p\rho\cdot(-rq^2S) - rqC\cdot(-2pqrS) = -prq^2S(\rho - 2rC) = -prq^2S(1 - rC).
$$
The coefficient of $e_2$ is $rqC\cdot\bigl(-(rq^2C + p^2\rho)\bigr) - (-rqS)(-rq^2S)$, which is $-rq(rq^2 + p^2\rho C)$ by $C^2 + S^2 = 1$. The coefficient of $e_3$ is read off directly.

*Item 3.* Since $|C| \le 1$ and $0 < r < 1$, both $\rho = 1 + rC$ and $1 - rC$ are positive. The coefficient $p\rho$ of $e_2$ in $\gamma'$ is then not zero, so the velocity is never zero, and the curvature vanishes exactly where $\gamma' \times \gamma'' = 0$.

The $e_1$ coefficient has only one factor that can vanish, $S$. This is why inflections can occur only on the two equators of the torus, where $C = \pm 1$. The $e_2$ coefficient then decides between them: it vanishes when $rq^2 + p^2(1 + rC)C = 0$. On the outer equator, $C = 1$, the left side is a sum of positive terms. There the curve bends towards the axis because of both rotations. On the inner equator, $C = -1$, the two rotations bend the curve in opposite directions, and the condition is $rq^2 = p^2(1 - r)$, that is $(p^2 + q^2)\,r = p^2$. In this case the $e_3$ coefficient is $p(1-r)\bigl(p^2(1-r) - rq^2\bigr) = 0$ as well.

It remains to count. The cosine of $x$ is $-1$ exactly when $x = \pi + 2k\pi$ with an integer $k$, so $\cos qt = -1$ means $t = (2k+1)\pi/q$. For $0 \le t < 2\pi$ this requires $0 \le (2k+1)\pi < 2\pi q$, that is $k \ge 0$ and $2k + 1 < 2q$, which is $0 \le k < q$. Different $k$ give different $t$, so there are exactly $q$ inflections. $\square$
