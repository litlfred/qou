Let $T(t) = \frac{t}{1 - e^{-t}} = \sum_n B'_n\frac{t^n}{n!}$ and $E = e^{-2t}$, as power series over $\mathbb{Q}$; the second expression for $T$ is [the equation of the Todd series](#meqou-geometry-and-mass:thm:dp-generating-functions-and-cumulants). Then $e^{-4t} = E^2$ and
$$
  T(4t) - T(2t) = \frac{4t}{1 - E^2} - \frac{2t}{1 - E} = \frac{4t - 2t(1 + E)}{1 - E^2} = \frac{2t}{1 + E} .
$$
The left side is $D(t) = \sum_n \delta_n \frac{t^n}{n!}$ with $\delta_n = (4^n - 2^n)B'_n = 2^n(2^n-1)B'_n$. So $D(t)\,(1 + e^{-2t}) = 2t$. Compare the coefficients of $\frac{t^{n+1}}{(n+1)!}$ on both sides:
$$
  2\,\delta_{n+1} + \sum_{i=0}^{n} \binom{n+1}{i} (-2)^{n+1-i}\,\delta_i = 2\,[n = 0] .
$$
Divide by $2$ and use $-\tfrac12(-2)^{n+1-i} = (-2)^{n-i}$. This is the recursion for $d_n$, and $\delta_0 = 0 = d_0$. By induction $\delta_n = d_n$ for all $n$. The recursion has integer coefficients, so every $d_n$ is an integer. For $n \ge 1$ the number $2^n(2^n-1)$ is not zero, which gives the last formula. $\square$
