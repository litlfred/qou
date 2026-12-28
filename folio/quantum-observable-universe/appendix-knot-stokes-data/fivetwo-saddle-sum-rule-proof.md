The plan is to remove every dilogarithm from the left-hand side with the five-term relation. One instance of that relation contains the real shape $t$, one complex shape, and three further arguments. For the $5_2$ cubic those three further arguments are images of the shapes under the anharmonic maps $z \mapsto 1/z$ and $z \mapsto 1 - 1/z$, so the reflection and inversion relations send them back to the shapes at the cost of elementary terms. Two such instances, one for $a$ and one for $\bar a$, close up into a formula for the sum with no dilogarithm left. What remains is bookkeeping of logarithms, and the gluing equation $y^{2} = (1-y)^{3}$ is what makes that bookkeeping elementary.

Throughout, $L(z) = \mathrm{Li}_2^{\mathrm{ext}}(z) + \tfrac12 \log z \log(1-z)$ is the Rogers dilogarithm built on the extended dilogarithm, with principal logarithms, defined on the plane minus the two real cuts $(-\infty, 0]$ and $[1, \infty)$.

**Step 1: the witnesses.** Write $f(X) = X^{3} - 2X^{2} + 3X - 1$. Since $f(0) = -1 < 0 < 1 = f(1)$, the intermediate value theorem gives a root $t \in (0,1)$. Dividing, $f(X) = (X - t)\bigl(X^{2} + (t-2)X + t^{2} - 2t + 3\bigr)$, and the quadratic factor has discriminant $-(3t^{2} - 4t + 8)$, which is negative for every real $t$ because $3t^{2} - 4t + 8$ has negative discriminant $16 - 96$. Its roots are therefore the conjugate pair

$$
a = \frac{2 - t}{2} + \frac{i}{2}\sqrt{3t^{2} - 4t + 8}, \qquad \bar a ,
$$

with $\mathrm{Im}\, a > 0$ and $\tfrac12 < \mathrm{Re}\, a < 1$. These are the $t$ and $a$ of the statement. Vieta gives $a + \bar a + t = 2$ and $|a|^{2} t = 1$, and the discriminant of $f$ is $-23$ by [the trace-field proposition](#prop:fivetwo-trace-field). Everything below is an identity about these actual roots.

**Step 2: the five-term relation with one real argument.** For real $x \in (0,1)$ and every $w$ off both cuts,

$$
L(x) + L(w) + L\Bigl(\frac{1-x}{1-xw}\Bigr) + L(1 - xw) + L\Bigl(\frac{1-w}{1-xw}\Bigr) = \frac{\pi^{2}}{2} .
$$

For fixed real $x$ the five arguments stay off the cuts as $w$ ranges over the cut plane, so the left-hand side is holomorphic in $w$ there. Its $w$-derivative vanishes identically: the Rogers correction $\tfrac12 \log z \log(1-z)$ is what turns the derivatives of the five terms into rational multiples of logarithms that cancel in pairs. The cancellation uses splittings such as $\log\frac{1-x}{1-xw} = \log(1-x) - \log(1-xw)$; each such difference of the two sides is continuous with values in $2\pi i\mathbb{Z}$ on the connected region and vanishes at real $w$, so the splitting holds throughout. The cut plane is connected, so the sum is constant. Its value is the limit for real $w \to 0^+$. There $L(w) \to 0$, the third argument tends to $1-x$, and the last two arguments tend to $1$, where $L \to \mathrm{Li}_2(1) = \pi^{2}/6$. So the limit is $L(x) + L(1-x) + \pi^2/3 = \pi^{2}/2$, by the reflection relation $L(x) + L(1-x) = \pi^2/6$ of Step 4.

**Step 3: at $(t, a)$ the extra arguments are anharmonic images of the shapes.** Put $A = (1-t)/(1-ta)$ and $B = \bar A$. Three exact consequences of the cubic do the work. The product $t a \bar a = 1$ gives $1 - ta = 1 - 1/\bar a$, and the root identity $(1-a)(1-t) = (1-ta)^{2}$ gives $(1-a)/(1-ta) = 1/A$. And $A + B = 1$, so $\mathrm{Re}\, A = \tfrac12$. The numerator $1 - t$ of $A$ is positive and its denominator has imaginary part $-t\,\mathrm{Im}\,a < 0$, so $\mathrm{Im}\, A > 0$. Step 2 at $(t,a)$ and at $(t, \bar a)$ reads

$$
L(t) + L(a) + L(A) + L(1 - 1/\bar a) + L(1/A) = \frac{\pi^{2}}{2},
\qquad
L(t) + L(\bar a) + L(B) + L(1 - 1/a) + L(1/B) = \frac{\pi^{2}}{2} .
$$

**Step 4: the anharmonic relations remove the extra terms.** Reflection $L(z) + L(1-z) = \pi^{2}/6$ holds on the whole cut plane, by the same argument as Step 2: its derivative vanishes identically and its value at $z = \tfrac12$ is classical. Combined with inversion it gives, for $\mathrm{Im}\, z > 0$,

$$
L(z) + L(1/z) = \frac{\pi^{2}}{3} + \frac{i\pi}{2}\log z, \qquad
L(1 - 1/z) - L(z) = -\frac{\pi^{2}}{6} - \frac{i\pi}{2}\log z ,
$$

and the same two formulas with the sign of the $\log z$ term reversed when $\mathrm{Im}\, z < 0$. In each formula the $\log^{2}$ terms of the Rogers correction cancel, leaving $\pi^{2}$ and one logarithm. Applying them to $A$, $B$, $\bar a$ and $a$ in the two instances of Step 3 and adding gives

$$
2\bigl(L(a) + L(\bar a) + L(t)\bigr)
= \frac{2\pi^{2}}{3} - \frac{i\pi}{2}\bigl(\log A - \log B + \log \bar a - \log a\bigr) .
$$

No dilogarithm remains on the right.

**Step 5: evaluating the logarithms.** Write $\lambda = \log t$ and $\theta = \arg a \in (0, \pi)$. The relation $|a|^{2} = 1/t$ gives $\log a = -\tfrac12\lambda + i\theta$ and $\log \bar a = -\tfrac12\lambda - i\theta$. For $A$, the cubic gives the exact relation $A^{3}a = -t$, so $3\log A + \log a$ differs from $\log t + i\pi$ by a multiple of $2\pi i$. The multiple is zero: $\mathrm{Re}\, A = \tfrac12 > 0$ and $\mathrm{Im}\, A > 0$ put $\arg A$ in $(0, \pi/2)$, so $3\arg A + \theta$ lies in $(0, 5\pi/2)$, and the only value in that interval congruent to $\pi$ modulo $2\pi$ is $\pi$ itself. Hence $\log A = \tfrac12\lambda + i(\pi - \theta)/3$ and $\log B$ is its conjugate. Substituting,

$$
L(a) + L(\bar a) + L(t) = \frac{\pi^{2}}{2} - \frac{2}{3}\pi\theta .
$$

**Step 6: from $L$ back to $\mathrm{Li}_2^{\mathrm{ext}}$ through the gluing equation.** By definition, $\sum_j \mathrm{Li}_2^{\mathrm{ext}}(y_j) = \sum_j L(y_j) - \tfrac12\sum_j \ell_j m_j$ with $\ell_j = \log y_j$ and $m_j = \log(1 - y_j)$, the sum running over $y \in \{a, \bar a, t\}$. Expanding $(1-y)^{3}$ shows that $y^{2} = (1-y)^{3}$ is the equation $f(y) = 0$, so $\exp(2\ell_j - 3m_j) = 1$ and $2\ell_j - 3m_j = 2\pi i\,\varepsilon_j$ for integers $\varepsilon_j$. A window argument pins them. At $t$ both logarithms are real, so $\varepsilon = 0$. At $a$, the imaginary part is $2\theta - 3\arg(1-a)$ with $\theta \in (0,\pi)$ and $\arg(1-a) \in (-\pi/2, 0)$, because $1 - a$ has positive real part and negative imaginary part; the value lies in $(0, 7\pi/2)$, so it equals $2\pi$ and $\varepsilon = 1$. At $\bar a$ the mirror argument gives $\varepsilon = -1$. Solving each relation for $m_j$ and summing,

$$
\sum_j \ell_j m_j = \frac{2}{3}\sum_j \ell_j^{2} - \frac{2\pi i}{3}\sum_j \varepsilon_j \ell_j .
$$

The $2$ and the $3$ of the gluing exponents produce the coefficient $\tfrac23$ here. With the logarithms of Step 5, $\sum_j \ell_j^{2} = \tfrac32\lambda^{2} - 2\theta^{2}$ and $\sum_j \varepsilon_j\ell_j = \log a - \log \bar a = 2i\theta$, so $\sum_j \ell_j m_j = \lambda^{2} - \tfrac43\theta^{2} + \tfrac43\pi\theta$. Therefore

$$
\sum_j \mathrm{Li}_2^{\mathrm{ext}}(y_j)
= \frac{\pi^{2}}{2} - \frac{2}{3}\pi\theta - \frac{\lambda^{2}}{2} + \frac{2}{3}\theta^{2} - \frac{2}{3}\pi\theta
= -\frac{\pi^{2}}{6} - \frac{\lambda^{2}}{2} + \frac{2}{3}(\theta - \pi)^{2},
$$

where the last equality is the expansion $\tfrac23(\theta - \pi)^{2} = \tfrac23\theta^{2} - \tfrac43\pi\theta + \tfrac23\pi^{2}$. This is the sum rule for the roots of Step 1. $\blacksquare$

Every input above is either an exact algebraic identity among the three roots, a branch choice fixed by the signs of real and imaginary parts, or a classical dilogarithm identity proved by vanishing derivative. No numerical value of $t$ or $a$ enters, and no statement about the hyperbolic structure of the $5_2$ complement is used.
