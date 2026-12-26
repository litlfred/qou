*(a)* By part (c) of [the norm result](#prop:little-q-legendre-norm-recurrence) the normalised square is $q^{-2}\kappa_s^2N_{s+1}$ with $\kappa_s^2 = q^{-2}x^{-2s}[s+1]_x^2$. In $N_{s+1}$ each factor $x^n - 1$ is $(x-1)[n]_x$, and the four powers of $x - 1$ above and below cancel. The result has no pole at $x = 1$, where $[n]_1 = n$.

*(b)* At $q = 1$, $(s+2)^4/\bigl((2s+3)(2s+4)^2(2s+5)\bigr) = (s+2)^2/\bigl(4(2s+3)(2s+5)\bigr) \ge 1/16$, since $4(s+2)^2 \geq (2s+3)(2s+5)$. For $x \ge 1$ use $n \le [n]_x \le n\,x^{n-1}$ in the numerator and the denominator; the powers of $x$ in the denominator are absorbed by $x^{10s+14}$. For $x > 1$ use $[n]_x \le x^n/(x-1)$ in the numerator, and $[2s+j]_x \ge x^{2s}[j]_x$ for $j = 3, 4, 5$ in the denominator. This gives $R_s(q)\,x^{2s}(x-1)^6 \le x^{12}/([3]_x[4]_x^2[5]_x)$. Multiply by $[2]_x^2[3]_x$ and use $[4]_x = (1+x^2)[2]_x$, $(1+x^2)^2 \ge x^4$ and $[5]_x \ge x^4$.

*(c)* In terms of $z$,
$$
  R_s(q) = \frac{(z-1)^2x^2(xz-1)^4}{(x-1)^2(xz^2-1)(x^2z^2-1)^2(x^3z^2-1)} .
$$
For $z \ge 2$ and $1 < x \le 2$ each of $z - 1$, $xz - 1$ lies between a fixed fraction of $z$ and $2z$, and each factor of the denominator other than $(x-1)^2$ between a fixed fraction of $z^2$ and $8z^2$. So $R_s(q)$ is $z^6/z^8 = z^{-2}$ over $\delta^2$ up to constants, and collecting them gives the two bounds.

*(d)* If $q - 1$ is infinitesimal, so is $x^{10s+14} - 1$ for each fixed $s$, hence $x^{10s+14} \le 2$, and (b) applies. $\square$
