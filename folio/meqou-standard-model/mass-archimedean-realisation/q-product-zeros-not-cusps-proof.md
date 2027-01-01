**Part 1.** At $x = 1$ the factor with $k = 0$ is $1 - 1 = 0$, so $(1; q)_n = 0$. At $x = 0$ every factor is $1$, so $(0; q)_n = 1 \neq 0$. A condition that does not mention $x$ has the same truth value at both points. So it cannot be equivalent to the equation at both.

**Part 2.** A product in a field is zero only if a factor is zero. So a zero satisfies $xq^k = 1$ for some $k < n$. Then $q^k \neq 0$, and $x = 1/q^k$ is real.

**Part 3.** The idea is that the factors grow. Since $q > 1$ and $x \neq 0$, $\lvert x \rvert q^k \to \infty$. Choose $N$ with $\lvert x \rvert q^k \geq 3$ for all $k \geq N$. For these $k$,

$$
  \lvert 1 - xq^k \rvert \;\geq\; \lvert x \rvert q^k - 1 \;\geq\; 2 .
$$

So each factor after the first $N$ at least halves the absolute value of the reciprocal:

$$
  \lvert \Phi_{N+m}(x; q) \rvert \;\leq\; \lvert \Phi_N(x; q) \rvert \, 2^{-m} .
$$

The right side tends to $0$ as $m \to \infty$. $\square$
