The discriminant is a palindromic polynomial of degree $8$ in $x$, so it can be rewritten in the single variable $u = x + 1/x$. On the unit circle $1/x = \bar x$, so $u = 2\,\mathrm{Re}\,x$ is real and fills the interval $[-2, 2]$. The question becomes whether a real quartic has a root in $[-2,2]$, and a sign change on $(-2,-1)$ answers it.

**Step 1: the discriminant of the curve.** The GGM curve $x y^{3} - (x^{2} + 1)y^{2} + (x^{2} + x + 1)y - x = 0$ is a cubic in $y$ with coefficients $a = x$, $b = -(x^{2} + 1)$, $c = x^{2} + x + 1$, $d = -x$. Its discriminant $18abcd - 4b^{3}d + b^{2}c^{2} - 4ac^{3} - 27a^{2}d^{2}$ expands to

$$
\mathrm{disc}(x) = x^{8} - 6x^{7} + 11x^{6} - 12x^{5} - 11x^{4} - 12x^{3} + 11x^{2} - 6x + 1 .
$$

At $x = 1$ the curve is the saddle cubic $y^{3} - 2y^{2} + 3y - 1$ and the formula gives $\mathrm{disc}(1) = -23$, in agreement with [the trace-field proposition](#prop:fivetwo-trace-field).

**Step 2: palindromy.** The coefficient list $1, -6, 11, -12, -11, -12, 11, -6, 1$ reads the same in both directions, so $x^{-4}\,\mathrm{disc}(x)$ is unchanged under $x \mapsto 1/x$ and is a polynomial in $u = x + 1/x$. Using $x^{2} + x^{-2} = u^{2} - 2$, $x^{3} + x^{-3} = u^{3} - 3u$ and $x^{4} + x^{-4} = u^{4} - 4u^{2} + 2$, one finds, for $x \neq 0$,

$$
\mathrm{disc}(x) = x^{4}\,Q\bigl(x + 1/x\bigr), \qquad Q(u) = u^{4} - 6u^{3} + 7u^{2} + 6u - 31 .
$$

**Step 3: a real root of $Q$ in $(-2, -1)$.** Exact integer arithmetic gives

$$
Q(-2) = 16 + 48 + 28 - 12 - 31 = 49, \qquad Q(-1) = 1 + 6 + 7 - 6 - 31 = -23 .
$$

The polynomial $Q$ is continuous and changes sign on $[-2, -1]$, so by the intermediate value theorem it has a root $u_0$ with $-2 < u_0 < -1$.

**Step 4: lift the root to the unit circle.** Put $x_0 = \tfrac{u_0}{2} + i\sqrt{1 - u_0^{2}/4}$; the square root is real because $|u_0| < 2$. Then $|x_0|^{2} = u_0^{2}/4 + 1 - u_0^{2}/4 = 1$, so $1/x_0 = \bar x_0$ and $x_0 + 1/x_0 = 2\,\mathrm{Re}\,x_0 = u_0$. Since $x_0 \neq 0$, Step 2 gives $\mathrm{disc}(x_0) = x_0^{4}\,Q(u_0) = 0$.

**Step 5: two branches collide.** At $x_0$ the leading coefficient $x_0$ of the cubic in $y$ is nonzero, so the cubic has three roots counted with multiplicity, and a vanishing discriminant means two of them coincide. Hence two of the three root branches $y_j(x)$ meet at the point $x_0$ of the arc. $\blacksquare$

The argument uses polynomial identities, two exact evaluations and one application of the intermediate value theorem; no property of the individual branches is needed. The value $-23$ appears twice and the two appearances are of different kinds. The value $\mathrm{disc}(1) = -23$ is the trace-field discriminant, since $x = 1$ corresponds to $u = 2$ and the curve there is the saddle cubic. The value $Q(-1) = -23$ only serves as a sign: $Q$ also equals $-23$ at $u = 1$ and at $u = 2$, and of these three points only $u = 2$ comes from $x = 1$.
