*Let $K$ be a commutative ring and $q \in K^\times$ a unit, $x = q^2$ and $[n]_x = 1 + \cdots + x^{n-1}$. Suppose that every $[n]_x$, $n \ge 1$, is a unit. For $s \ge 0$ put*
$$
  R_s(q) = q^{-4}x^{-2s}\,[s+1]_x^2\cdot\frac{x^{2s+4}\,[s+2]_x^4}{[2s+3]_x\,[2s+4]_x^2\,[2s+5]_x} .
$$

*(a) $R_s(q)$ is the normalised square $h(P_{s+2}\cdot\beta\delta\cdot X_+P_{s+1})^2/\bigl(h(P_{s+2}^2)\,h(P_{s+1}^2)\bigr)$ of the raising coupling of [the little $q$-Legendre modes](#prop:little-q-legendre-norm-recurrence). If $K$ contains $\mathbb{Q}$, the hypothesis holds at $q = 1$, and $R_s(1) = \dfrac{(s+1)^2(s+2)^4}{(2s+3)(2s+4)^2(2s+5)}$.*

*Let $K$ be an ordered field and $q > 0$. Then every $[n]_x$ is a unit, and:*

*(b) $R_s(1) \ge (s+1)^2/16$. If $q \ge 1$, $R_s(q)\,x^{10s+14} \ge (s+1)^2/16$. If $q > 1$, $R_s(q)\,x^{2s}\,(x-1)^3(x^2-1)^2(x^3-1) \le x^4$.*

*(c) Let $x = 1 + \delta$ with $0 < \delta \le 1$ and $z = x^{s+1} \ge 2$. Then*
$$
  \frac{1}{16384\,(\delta z)^2} \le R_s(q) \le \frac{256}{(\delta z)^2} .
$$

*(d) Call $y \in K$ infinitesimal if $n|y| < 1$ for every $n \in \mathbb{N}$. If $q \ge 1$ and $q - 1$ is infinitesimal, then $R_s(q) \ge (s+1)^2/32$ for every $s \in \mathbb{N}$, so no $R_s(q)$ is infinitesimal.*

At $q = 1$ the normalised coupling grows linearly with $s$. At fixed $q > 1$ it decays: by (b), $R_s(q) = O(q^{-4s})$. The two are reconciled by where the decay begins. Write $\delta = q^2 - 1$. By (b) a mode with $x^{10s+14} \le 2$, that is $s$ up to about $1/(15\,\delta)$, still has a coupling of the classical size. By (c) the coupling is of order one when $\delta x^{s+1}$ is, that is for $s$ near $\log(1/\delta)/\delta$, and it falls exponentially beyond. So the number of modes joined by this coupling grows without bound as $q \to 1^+$. Part (d) is the same fact when $q - 1$ is infinitesimal: every finite mode stays coupled, and the band has no end at a finite index. In these terms (c) also holds for the closed form of $R$ in $x$ and $z$ given in the proof, with $z \ge 2$ an arbitrary element of $K$ in place of a power, and there $R$ is infinitesimal exactly when $\delta z$ is larger than every integer.

This is a statement about one family of couplings. It does not say how much energy reaches the end of the band in a flow.
