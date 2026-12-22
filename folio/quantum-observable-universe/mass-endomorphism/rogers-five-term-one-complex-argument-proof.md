The idea is to fix $a$ and move $w$ from the real interval $(0,1)$, where the relation is Abel's, into the complex plane, and to check that the sum cannot change on the way.

*All five arguments stay outside the cuts.* A number with nonzero imaginary part lies on neither cut. Let $w$ have imaginary part $v \neq 0$. Then $1 - aw$ has imaginary part $-av$. The other two quotients have, up to the positive factor $1/|1-aw|^2$, imaginary parts $-(1-a)\,v$ for $\tfrac{1-w}{1-aw}$ and $a(1-a)\,v$ for $\tfrac{1-a}{1-aw}$. None of these is zero, because $a$ is real and strictly between $0$ and $1$. If $w$ is real and outside the cuts, then $w$ lies in $(0,1)$ and so do the three other arguments.

*The derivative in $w$ is zero.* The left side is therefore holomorphic in $w$ on the plane without the two cuts, with $L'(z) = -\tfrac12\bigl(\log(1-z)/z + \log z/(1-z)\bigr)$. On this region the logarithm of each quotient, and of one minus each quotient, is the corresponding combination of the logarithms of $a$, $1-a$, $w$, $1-w$ and $1-aw$: the two sides differ by a continuous function with values in $2\pi i\,\mathbb{Z}$, the region is connected, and the difference is $0$ on the real interval. So the derivative is a linear form in these five logarithms with rational coefficients in $a$ and $w$, and the coefficients vanish identically, as they do in the real relation.

*The value on the interval.* The region is connected, because each open half-plane together with the strip $0 < \mathrm{Re}\,w < 1$ is connected. So the left side is constant, and it is enough to compute it for real $w$ in $(0,1)$. The last three arguments are
$$
1 - \frac{w(1-a)}{1-aw}, \qquad 1 - aw, \qquad 1 - \frac{a(1-w)}{1-aw},
$$
and [reflection](#lem:rogers-dilogarithm-reflection), $L(1-u) = \tfrac{\pi^2}{6} - L(u)$, turns their sum into
$$
\frac{\pi^2}{2} - L\!\Bigl(\frac{w(1-a)}{1-aw}\Bigr) - L(aw) - L\!\Bigl(\frac{a(1-w)}{1-aw}\Bigr).
$$
By [Abel's relation](#thm:rogers-abel-five-term) the three subtracted terms add up to $L(a) + L(w)$. The left side is therefore $\pi^2/2$. $\square$
