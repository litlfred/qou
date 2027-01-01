Write $1 - e^{-m\hbar} = m\hbar\,u$ with $u = \sum_{k \ge 0} \frac{(-m\hbar)^k}{(k+1)!}$. The constant term of $u$ is $1$, so $u$ is a unit of $A[[\hbar]]$. The integer $m$ is a unit of $A$, and multiplication by $\hbar$ is injective on $A[[\hbar]]$. So the equation for $F_m$ is equivalent to $F_m = m^{-2}u^{-1}$. This proves existence and uniqueness.

By [the equation of the Todd series](#meqou-geometry-and-mass:thm:dp-generating-functions-and-cumulants), $\bigl(\sum_n B'_n \frac{t^n}{n!}\bigr)(1 - e^{-t}) = t$. Substitute $t = m\hbar$ and multiply by $m^{-2}$:
$$
  \Bigl(\sum_{n \ge 0} \frac{B'_n}{n!}\,m^{n-2}\hbar^n\Bigr)\bigl(1 - e^{-m\hbar}\bigr) = \frac{\hbar}{m} .
$$
By uniqueness the series in the first bracket is $F_m$. The coefficient of $x^m$ in $\mathrm{Li}_{2-n}(x)$ is $m^{n-2}$, so the coefficients of $x^m\hbar^n$ on the two sides of the last formula of the proposition agree. $\square$
