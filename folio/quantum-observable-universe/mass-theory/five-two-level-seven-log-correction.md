Write $h(y) = y^3 + 2y^2 - y - 1$, the cubic of the deformed $5_2$ curve at $x = -1$ (the "level-seven" cubic). For real $y$ and the principal logarithm $\log$ on $\mathbb{C}$, define
$$
\operatorname{corr}(y) = \operatorname{Re}\Bigl[\bigl(\log(-y)\bigr)^2 - \log(-y)\log(1+y) - \tfrac12 \log(y)\log(1-y)\Bigr].
$$

*Let $y_1, y_2, y_3$ be real roots of $h$ with $0 < y_1 < 1$ and $y_2, y_3 < 0$. Then*
$$
\operatorname{corr}(y_1) + \operatorname{corr}(y_2) + \operatorname{corr}(y_3) = -\pi^2 .
$$

*Proof.* Every root $y$ of $h$ satisfies $y^2 = (1+y)^2(1-y)$, since expanding gives $(1+y)^2(1-y) = 1 + y - y^2 - y^3$. Each $y_j$ here is below $1$ and $\ne 0$, and $h(-1) = 1 \ne 0$, so $1 + y_j \ne 0$. Taking $\log|\cdot|$ yields
$$
\log|y| = \log|1+y| + \tfrac12 \log(1-y). \tag{1}
$$
Also $1 - y_j > 0$, so $\log(1-y_j)$ is real.

*The positive root $y_1$.* Here $-y_1 < 0$, so $\log(-y_1) = \log y_1 + i\pi$, and $\log y_1$, $\log(1+y_1)$, $\log(1-y_1)$ are real. Therefore $\operatorname{Re}\log(-y_1)^2 = (\log y_1)^2 - \pi^2$, and the other two terms are real, giving
$$
\operatorname{corr}(y_1) = (\log y_1)^2 - \pi^2 - \log y_1\log(1+y_1) - \tfrac12\log y_1\log(1-y_1) = -\pi^2,
$$
the remaining terms combining to $\log y_1$ times the difference of the two sides of (1), which is zero.

*A negative root $y_j$ ($j = 2,3$).* Now $-y_j > 0$, so $\log(-y_j) = \log|y_j|$ is real, $\log y_j = \log|y_j| + i\pi$, and $\log(1-y_j)$ is real. Split on the sign of $1 + y_j$ (it is not zero). In $\log(-y_j)\log(1+y_j)$ the first factor is real, so only $\operatorname{Re}\log(1+y_j) = \log|1+y_j|$ survives (the imaginary part $\pi$ that appears when $1 + y_j < 0$ drops out); likewise in $\log(y_j)\log(1-y_j)$ only $\operatorname{Re}\log y_j = \log|y_j|$ survives. Thus
$$
\operatorname{corr}(y_j) = \log|y_j|\bigl(\log|y_j| - \log|1+y_j| - \tfrac12\log(1-y_j)\bigr) = 0
$$
by (1). Adding the three values gives $-\pi^2$. $\square$

The only contribution that does not cancel is $-\pi^2$, coming from $\arg(-y_1) = \pi$ at the positive root. The hypotheses are met: $h$ has a root in $(0,1)$ and two negative roots, which need not be distinct for the lemma.
