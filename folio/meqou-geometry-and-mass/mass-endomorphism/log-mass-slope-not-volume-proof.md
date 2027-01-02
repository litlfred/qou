The idea is to compare the two sides at $q = 1$. There $\hbar_q$ is zero, so the term $V/\hbar_q^{2}$ is infinite, while the slope of the log-mass stays finite.

**The equation at $q = 1$.** Every term of the equation except $V\,\mathfrak{m}$ contains the factor $\hbar_q$, and $\mathrm{ev}(\hbar_q) = 0$. What remains is

$$
  0 = \mathrm{ev}(V)\cdot\mathrm{ev}(\mathfrak{m}).
$$

The derivative $\mathfrak{m}'$ has disappeared, so its value plays no role. The target ring is an integral domain. Therefore $\mathrm{ev}(V) = 0$ as soon as the mass is not zero at $q = 1$.

**The mass is not zero at $q = 1$.** The mass is built from $q$, $q^{-1}$ and $(1+q^{2})^{-1}$ with integer coefficients. At $q = 1$ it is therefore a fraction with a power of $2$ in the denominator, an element of $\mathbb{Z}[1/2]$. It is enough to show that this fraction is not zero modulo $3$.

Modulo $3$ the number $q = 1$ satisfies $q^{2} + q + 1 = 0$. For such $q$ the argument for [the trace that is never zero](#prop:braid-trace-never-zero) applies again. Now $1 + q^{2} = -q$ and $q^{3} = 1$, so the Markov parameter is $q^{3}/(1+q^{2}) = -q^{2} = -q^{-1}$. This is the parameter of the one-dimensional representation $\sigma_i \mapsto -q^{-1}$. A Markov trace is determined by its parameter, so the trace of a braid is the product of the values of its crossings. The mass multiplies this product by powers of $q$ and of $[2]_q = -1$. All these factors are units, and so the mass is a unit modulo $3$. In particular it is not zero. $\square$
