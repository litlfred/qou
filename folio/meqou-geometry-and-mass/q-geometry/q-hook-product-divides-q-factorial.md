Write $\{k\}_X = 1 + X + \dots + X^{k-1}$. Let $\lambda$ be a partition of $n$ and $h(\square)$ its hook lengths.

*(a) In $\mathbb{Z}[X]$ the product $\prod_{\square\in\lambda}\{h(\square)\}_X$ divides $\{1\}_X\{2\}_X\cdots\{n\}_X$.*

*(b) For every $d \ge 1$ at most $n/d$ of the $n$ hook lengths are divisible by $d$.*

With $X = q^2$ the quotient in (a) is, up to a power of $q$, the number
$$
  \dim_q(\lambda) = \frac{[n]_q!}{\prod_{\square\in\lambda}[h(\square)]_q}
$$
of [the $q$-Plancherel measure](#prop:q-plancherel-measure-conjugation-identities). There the $\{k\}$ had to be units. By (a) no such condition is needed for $\dim_q(\lambda)$: it is a polynomial in $q$ and $q^{-1}$ with integer coefficients, and so it has a value for every unit $q$ of every commutative ring, also when $q$ is a root of unity. Its value at $q = 1$ is the number of standard tableaux of shape $\lambda$.

This value is the hook length formula. Part (a) is classical \cite{stanley1999}, and (b) is the standard bound in the theory of $d$-cores.
