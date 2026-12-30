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
\;=\; (k+1)\,n - \binom{k+2}{3}
\qquad (T_k \le n \le T_{k+1}),
$$


attained at the staircase $(k, k-1, \dots, 1)$ when $n = T_k$ is triangular,
where it equals the square pyramidal number $k(k+1)(2k+1)/6$. For
$n = 2, 3, 4, 5$ the degrees are $1, 4, 8, 14$. With $n = T_k + r$ the square of
the minimum is

$$
9\,H_{\min}(n)^2 \;=\; n^2(8n+1) \;+\; r\,(k+1-r)\,(8r + 3k^2 + 2k),
$$

and hence

$$
\frac{n}{3}\sqrt{8n+1} \;\le\; H_{\min}(n) \;\le\; \frac{n}{3}\sqrt{8n + \tfrac{17}{4}},
$$

with equality on the left exactly when $n$ is triangular and on the right at
$n = 2$. So $0 < H_{\min}(n) - \tfrac{2\sqrt2}{3}n^{3/2} \le \tfrac{17\sqrt2}{96}\sqrt n$.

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

*The minimum.* The closed form of $H_{\min}(n)$, its minimiser and the staircase value are proved in :ref[prop:binding-period-involution-statistic-hook-minimum], which also shows $\sum_c h(c) = \sum_{(i,j) \in \lambda}(i + j - 1)$.

*The size of the minimum.* For $T_k \le n \le T_{k+1}$ the closed form is $\sum_{j=0}^{k}(n - T_j)$, and
$\sum_{j \le k} T_j = \binom{k+2}{3}$, which gives $H_{\min}(n) = (k+1)n - \binom{k+2}{3}$. Put
$n = T_k + r$ with $0 \le r \le k+1$ and expand $9H_{\min}(n)^2 - n^2(8n+1)$. The result factors as
$r(k+1-r)(8r + 3k^2 + 2k)$. It is non-negative and vanishes at both ends of the range, which are the
triangular numbers, and this is the lower bound. For the upper bound, $4r(k+1-r)(8r+3k^2+2k) \le 13n^2$,
which is $36H_{\min}(n)^2 \le n^2(32n + 17)$. The last estimate follows from
$\sqrt{8n + 17/4} - \sqrt{8n} \le \tfrac{17}{8\sqrt{8n}}$.
