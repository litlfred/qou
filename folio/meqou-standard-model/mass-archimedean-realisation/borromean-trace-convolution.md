Let $e_1, \dots, e_6 = i, j, i, j, i, j$ be the crossing units of the Borromean braid $(\sigma_1\sigma_2^{-1})^3$, each multiplied by its crossing sign, as in the [Borromean quaternion $h^2$ trace](#prop:crossed-module-euler-characteristic). Write $\mathrm{tr}$ for the trace in the $2 \times 2$ quaternion representation, so that $\mathrm{tr}(a + bi + cj + dk) = 2a$. Let $R$ be a nonzero commutative ring in which $2$ is invertible, and let $h$ be an indeterminate.

1. **The quaternion trace is a polynomial.**
$$
  A(h) \;:=\; \mathrm{tr}\prod_{k=1}^{6}(1 + h\,e_k) \;=\; 2 - 12h^2 - 6h^4 .
$$
2. **The Markov trace is a power series.** There is exactly one $M \in R[[h]]$ with $(h^2 + 4)\,M = 4 + h^2 - 3h^4 - h^6$, the [relation that defines the Markov trace of the braid](#meqou-geometry-and-mass:prop:borromean-markov-trace-closed-form). Its coefficients at $h^0$ and $h^2$ are $1$ and $0$, and it is not a polynomial. (The defining relation is stated for the mirror braid $(\sigma_1^{-1}\sigma_2)^3$; mirroring sends $h$ to $-h$, and the relation is even in $h$.)
3. **One convolution relates them.** There is exactly one $f \in R[[h]]$ with $f \cdot A = M$, that is, with $M_n = \sum_{j \le n} f_{n-j} A_j$ for every $n$.
4. **Its kernel is infinite.** This $f$ is not a polynomial, so $f_n \neq 0$ for infinitely many $n$.

So the two traces differ already at order $h^2$, where the coefficients are $-12$ and $0$, and the quaternion trace stops at $h^4$ while the Markov trace does not stop. They determine each other, but only through a convolution with infinitely many coefficients.
