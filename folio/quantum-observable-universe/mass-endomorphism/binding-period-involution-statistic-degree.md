The common value of the two sides in
[the involution-statistic identity](#prop:binding-period-involution-statistic)
is a polynomial in $q$ with non-negative coefficients, of degree

$$
\deg \;=\; n^{2} \;-\; H_{\min}(n),
\qquad
H_{\min}(n) \;=\; \min_{\lambda \vdash n} \sum_{c \in \lambda} h(c),
$$

the minimum being over partitions of $n$ of the total hook length. Writing
$T_k = k(k+1)/2$, this minimum is itself closed-form,

$$
H_{\min}(n) \;=\; 2n - 1 \;+\; \sum_{k \ge 2,\; T_k \le n-1} (n - T_k)
\;=\; \tfrac{2\sqrt{2}}{3}\, n^{3/2} + O(n),
$$

attained at the staircase $(k, k-1, \dots, 1)$ when $n = T_k$ is triangular,
where it equals the square pyramidal number $k(k+1)(2k+1)/6$. For
$n = 2, 3, 4, 5$ the degrees are $1, 4, 8, 14$.

The argument uses the notation of the proof of the identity: $b(\lambda)$, the
fake degree $\tilde f^{\lambda}$, and the termwise form
$q^{n(n-1)/2}\dim_q^{\mathrm{bal}}(\lambda) = q^{\mathrm{content}(\lambda)}\tilde f^{\lambda}(q^2)$.

*Polynomiality and degree.* $\tilde f^{\lambda}(q)$ has non-negative
coefficients, lowest exponent $b(\lambda)$ (the quotient
$[n]_q!/\prod_c[h(c)]_q$ is a polynomial with constant term $1$), and degree
$b(\lambda) + \binom{n}{2} - \sum_c (h(c)-1) = b(\lambda) + \binom{n+1}{2} - \sum_c h(c)$.
Hence the summand $q^{\mathrm{content}(\lambda)}\tilde f^{\lambda}(q^2)$ has
lowest exponent $\mathrm{content}(\lambda) + 2b(\lambda) = b(\lambda) + b(\lambda') \geq 0$,
so the common value is a polynomial, and highest exponent

$$
b(\lambda') - b(\lambda) + 2b(\lambda) + n(n+1) - 2\sum_c h(c) = n^2 - \sum_c h(c),
$$

using $\sum_c h(c) = b(\lambda) + b(\lambda') + n$. All coefficients are
non-negative, so no cancellation occurs between shapes and the degree is
$\max_\lambda\bigl(n^2 - \sum_c h(c)\bigr) = n^2 - H_{\min}(n)$.

*The minimum.* The closed form of $H_{\min}(n)$, its minimiser and the staircase value are proved in :ref[prop:binding-period-involution-statistic-hook-minimum], which also shows $\sum_c h(c) = \sum_{(i,j) \in \lambda}(i + j - 1)$. Finally, with
$K = \max\{k : T_k \leq n-1\} = \sqrt{2n} + O(1)$,
$\sum_{k \leq K}(n - T_k) = nK - K^3/6 + O(K^2)$; the function $nK - K^3/6$
has derivative $n - K^2/2 = O(\sqrt n)$ at $K = \sqrt{2n} + O(1)$, so the sum is
$\sqrt{2}\,n^{3/2} - \tfrac{\sqrt 2}{3}n^{3/2} + O(n) = \tfrac{2\sqrt 2}{3}n^{3/2} + O(n)$.
