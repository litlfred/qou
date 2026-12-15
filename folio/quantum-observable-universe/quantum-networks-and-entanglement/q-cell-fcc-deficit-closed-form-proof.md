*Proof.* Put $C = \cosh\ell = (q^2 + q^{-2})/2$. Then $C + 1 = (q^2 + 1)^2/(2q^2)$, so $\cos\alpha = (q^4 + 1)/(q^2 + 1)^2$. Napier's rule with $k = \cos^2(\pi/n)$ gives $\cos\theta = 1 - 4k/(1 + \cos\alpha)$; at $k = 1/4$ this is $\cos\alpha/(1 + \cos\alpha) = [2]_{q^2}/(2[3]_q)$, and at $k = 1/2$ it is $(\cos\alpha - 1)/(\cos\alpha + 1) = -1/[3]_q$.

Since $\cos\theta_O = -1/x$ and $\arccos(-y) = \pi - \arccos y$, write $\theta_O = \pi - a$ with $a = \arccos(1/x)$, and $\theta_T = b = \arccos((x-1)/(2x))$, using $[2]_{q^2} = x - 1$. Then $\delta/2 = a - b$ and

$$
  \cos(a - b) = \frac{x - 1}{2x^2} + \frac{(x+1)\sqrt{(x-1)(3x-1)}}{2x^2},
$$

because $\sin a \sin b = \sqrt{(x^2-1)/x^2}\,\sqrt{(x+1)(3x-1)/(4x^2)}$. Hence $1 - \cos(a-b) = (2x^2 - x + 1 - S)/(2x^2)$ with $S = (x+1)\sqrt{(x-1)(3x-1)}$. Multiplying numerator and denominator by $2x^2 - x + 1 + S = D(x) > 0$ and applying the polynomial identity gives $(x-3)^2/(2D(x))$. Finally $x - 3 = h^2$, and $D(3) = 18 - 3 + 1 + 4 \cdot 4 = 32$.

For the sign, $x - 3 = h^2 > 0$ unless $q = q^{-1}$, that is $q = \pm 1$. When $x > 3$, the inequality $1/x < (x-1)/(2x)$ holds, because clearing the positive denominator $2x$ turns it into $2 < x - 1$. Since $\arccos$ is strictly decreasing on $[-1, 1]$, this gives $a = \arccos(1/x) > \arccos((x-1)/(2x)) = b$, so $\delta/2 = a - b > 0$. $\square$
