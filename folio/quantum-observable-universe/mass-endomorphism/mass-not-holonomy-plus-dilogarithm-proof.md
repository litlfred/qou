Quantum dilogarithms are positive on $(0,1]$, as shown in the proof that [a transient trace is not a quantum dilogarithm](#prop:transient-trace-not-dilogarithm). So the sum $\sum_i F(z_i)$ is never negative, and it is positive as soon as it has a term. In each item we find masses that would force this sum to be zero or negative.

*Item 1.* An additive mass satisfies $\mathfrak{m}(\varrho) + \mathfrak{m}(-\varrho) = 0$. Add the splittings at $\varrho$ and at $-\varrho$. The two holonomy terms add up to a number $\ge 0$ by assumption, the sum for $-\varrho$ is $\ge 0$, and the sum for $\varrho$ is $> 0$ because $N \ge 1$. The total is positive, not zero.

*Item 2.* The core of the trefoil is the unknot, so the first term of its splitting is $\mathrm{Hol}(\text{unknot}) = \mathfrak{m}(\text{unknot})$. The splitting then says that the trefoil has at least the mass of the unknot. We compute both masses from the trace.

Write $h = q - q^{-1}$. On two strands the braid generator satisfies $\sigma^2 = h\sigma + 1$, and the trace is fixed by $\int_A 1 = 1$ and $\int_A \sigma = z$ with $(1+q^2)\,z = q^3$. A knot that closes a two-strand braid $\beta$ has mass $(1+q^2)\,q^{-1-2w(\beta)} \int_A \beta$.

- *Unknot.* It closes $\sigma$, with $w = 1$, so its mass is $q^{-3}(1+q^2)\,z = 1$.
- *Closure of $\sigma^3$.* Using the quadratic relation twice, $\sigma^3 = (h^2+1)\,\sigma + h$. Here $h^2 + 1 = q^2 - 1 + q^{-2}$ and $(1+q^2)\,h = q^3 - q^{-1}$. With $w = 3$ the mass is
$$
  q^{-7}\bigl((q^2 - 1 + q^{-2})\,q^3 + q^3 - q^{-1}\bigr) = q^{-2} + q^{-6} - q^{-8} .
$$
- *Closure of $\sigma^{-3}$.* The inverse $\sigma^{-1} = \sigma - h$ satisfies the same relation with $-h$ in place of $h$, so $\sigma^{-3} = (h^2+1)\,\sigma^{-1} - h$. Its trace uses $(1+q^2)(z - h) = q^{-1}$. With $w = -3$ the mass is
$$
  q^{5}\bigl((q^2 - 1 + q^{-2})\,q^{-1} - q^3 + q^{-1}\bigr) = q^{2} + q^{6} - q^{8} .
$$

Both values have the form $t + t^3 - t^4 = 1 - (1-t)(1-t^3)$, with $t = q^{-2}$ and $t = q^2$. The factors $1 - t$ and $1 - t^3$ have the same sign, because
$$
  (1-t)(1-t^3) = (1-t)^2\,(1 + t + t^2),
$$
and this is positive for every positive $t \ne 1$. So both trefoils have mass strictly less than $1$, the mass of the unknot. The splitting would need $\sum_i F(z_i) = -(1-t)(1-t^3) < 0$, which is impossible, also for the empty sum. $\blacksquare$
