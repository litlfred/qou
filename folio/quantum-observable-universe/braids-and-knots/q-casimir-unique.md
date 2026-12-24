Let $R$ be a commutative ring and let $q \in R$ be a unit such that $q - q^{-1}$ is a unit. Suppose that no $q^{2n} - 1$ with $n \ge 1$ is a zero divisor in $R$; when $R$ is a field, this says that $q$ is not a root of unity. Call an element of $\mathcal{U}_q(\mathfrak{su}(2))$ of the form $FE + \phi(K, K^{-1})$, with $\phi$ a Laurent polynomial over $R$, a *Casimir-type element*. On a vector $v$ of any module with $Ev = 0$ and $Kv = uv$, where $u \in R$ is a unit, it acts by the scalar $\phi(u, u^{-1})$. For $u = q^{2j}$ this scalar is the *highest-weight value* at spin $j \in \{0, \tfrac12, 1, \dots\}$.

1. Two Casimir-type elements with the same highest-weight value at every spin $j$ are equal, and so are their Laurent polynomials.
2. The $q$-Casimir element $C_q$ of [existence of the $q$-Casimir](#prop:q-casimir-exists) is the only Casimir-type element whose highest-weight value at every spin $j$ is
$$
  \frac{q^{2j+1} + q^{-2j-1} - q - q^{-1}}{(q - q^{-1})^2},
$$
which is $[j]_q [j+1]_q$ when $j$ is an integer.

The hypothesis on $q^{2n} - 1$ cannot be weakened: if some $q^{2n} - 1$ with $n \ge 1$ is a zero divisor, there are two different Laurent polynomials with the same highest-weight values.
