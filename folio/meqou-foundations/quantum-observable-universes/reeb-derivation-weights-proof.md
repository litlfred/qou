A power $(1+\varepsilon)^n$ with $\varepsilon$ infinitesimal is its linear part $1 + n\varepsilon$ up to a second-order error. The proof only has to bound that error without dividing.

*Part 1 for $n \ge 0$.* The lower bound is Bernoulli's inequality $(1+\varepsilon)^n \ge 1 + n\varepsilon$. For the upper bound we show $(1+\varepsilon)^n \le 1 + n\varepsilon + n^2\varepsilon^2$ by induction. Multiplying this by $1 + \varepsilon$ gives at most
$$
1 + (n+1)\varepsilon + (n^2 + n)\varepsilon^2 + n^2 \varepsilon^3 .
$$
Since $n\varepsilon < 1$, the last term is at most $n\varepsilon^2$, and $n^2 + 2n \le (n+1)^2$.

*Part 1 for $-n$ with $n \ge 0$.* Let $v = u^{-1}$. It is positive and at most $1$, and $v = 1 - \varepsilon v \ge 1 - \varepsilon$. Bernoulli's inequality for $v = 1 + (v - 1)$ gives $v^n \ge 1 - n\varepsilon$, the lower bound. For the upper bound multiply $1 + n\varepsilon \le u^n$ by $v^n$ to get $(1 + n\varepsilon)v^n \le 1$, so
$$
v^n - 1 \;\le\; -n\varepsilon\, v^n \;\le\; -n\varepsilon(1 - n\varepsilon) = -n\varepsilon + n^2\varepsilon^2 .
$$

*Part 2.* For $n > 0$ the lower bound $n\varepsilon$ is positive. For $n < 0$ the upper bound is $-|n|\varepsilon\,(1 - |n|\varepsilon)$, which is negative because $|n|\varepsilon < 1$.

*Part 3.* In an archimedean ordered ring some multiple $n\varepsilon$ of the positive element $\varepsilon$ reaches $1$, which the definition of a Reeb infinitesimal forbids. $\square$
