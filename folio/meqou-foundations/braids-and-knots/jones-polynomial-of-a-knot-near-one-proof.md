The idea is that the three defining properties fix the Jones polynomial over every commutative ring. So to know $V$ at a special value of $s$ it is enough to find a function there with the same properties. Besides the crossing rule and the value $1$ at the unknot, $V$ gets the factor $-(s + s^{-1})$ when an unknotted, unlinked component is added. This follows from the crossing rule.

These properties determine the values. Every link becomes an unlink when some of its crossings are changed. At each change the crossing rule gives $V_{L_+}$ from $V_{L_-}$ and $V_{L_0}$, or the other way round, because $t$ is a unit. By induction on the number of crossings, and then on the number of crossings to change, only the unlinks are left. So the values over a ring are [those of the polynomial](#rem:jones-invariant-base-change).

*Step 1: first order at $s = 1$.* Put $s = 1 + \varepsilon$ with $\varepsilon^2 = 0$, over $\mathbb{Q}$. Then $t^{\pm1} = 1 \pm 2\varepsilon$, $s - s^{-1} = 2\varepsilon$ and $s + s^{-1} = 2$. The claim is
$$
  V_L = (-2)^{p-1}\,(1 + 3\,\mathrm{lk}\,\varepsilon) .
$$
The right side is $1$ at the unknot and gets the factor $-2$ for a new unlinked component. For the crossing rule there are two cases.

If the crossing is between two different components, then $L_+$ and $L_-$ have the same $p$, the linking number of $L_+$ is larger by $1$, and $L_0$ has $p - 1$ components. The left side is $(-2)^{p-1}(-4 + 3)\,\varepsilon$, and the right side is $2\varepsilon\,(-2)^{p-2}$. These are equal.

If the crossing is of one component with itself, then $L_+$ and $L_-$ have the same $p$ and the same linking number, and $L_0$ has $p + 1$ components. The left side is $(-2)^{p-1}(-4)\,\varepsilon$, and the right side is $2\varepsilon\,(-2)^p$. These are equal.

So the claim holds. Since $t = 1 + 2\varepsilon$, the coefficient of $\varepsilon$ is $2\,V_L'(1)$, which gives the formula for $V_L'(1)$. For a knot $\mathrm{lk} = 0$, so $1 - V_K$ has a zero of order at least two at $t = 1$.

*Step 2: third roots of unity.* Let $s^2 - s + 1 = 0$. Then $s + s^{-1} = 1$, and $t = s^2$ is a primitive third root of unity. The function $L \mapsto (-1)^{p-1}$ has the three properties: the factor for a new component is $-1$, and the crossing rule reads $(t^{-1} - t)(-1)^{p-1} = (s - s^{-1})(-1)^{p}$ in both cases, because smoothing changes $p$ by one and $t - t^{-1} = (s - s^{-1})(s + s^{-1}) = s - s^{-1}$. So $V_K = 1$ for a knot, at both primitive third roots of unity $t$.

*Step 3: division.* The function $(-1)^{p-1}\,V_L(-s)$ has the same defining properties as $V_L(s)$, so the two are equal. For odd $p$ only even powers of $s$ occur. So for a knot $1 - V_K$ is a Laurent polynomial in $t$ with integer coefficients. By steps 1 and 2 it is divisible over $\mathbb{Q}$ by $(1-t)^2(1 + t + t^2) = (1-t)(1-t^3)$. This polynomial has leading coefficient $1$, so the quotient has integer coefficients. It is unique because $\mathbb{Z}[t, t^{-1}]$ has no zero divisors. $\square$
