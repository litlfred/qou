The identity rests on one observation: each balanced quantum dimension is,
up to an explicit power of $q$, Stanley's fake degree evaluated at $q^2$.
The fake degree is the major-index generating function of standard Young
tableaux, and RSK matches tableaux with involutions while preserving
descents. Summing over shapes turns the dimension sum into the involution
statistic. Since every fake degree has non-negative coefficients, the
degree of the sum is read off from the extreme shape, which reduces to a
minimum of total hook length.

Write $b(\lambda) = \sum_{i \geq 1} (i-1)\lambda_i$, so that
$\mathrm{content}(\lambda) = b(\lambda') - b(\lambda)$ with $\lambda'$ the
conjugate partition, and let
$[k]_q = 1 + q + \cdots + q^{k-1}$ denote the unbalanced quantum integer and
$\tilde f^{\lambda}(q) = q^{b(\lambda)} [n]_q! / \prod_{c \in \lambda} [h(c)]_q$
the fake degree of $\lambda \vdash n$ \cite{stanley1999}.

**Step 1 (balanced twist).** Each balanced integer is an unbalanced one in
$q^2$ shifted to be symmetric about zero:
$[k] = (q^k - q^{-k})/(q - q^{-1}) = q^{-(k-1)}[k]_{q^2}$. Applying this to
every factor of $\dim_q^{\mathrm{bal}}(\lambda)$, the numerator contributes
$q^{-\sum_k (k-1)} = q^{-n(n-1)/2}$ and the denominator
$q^{+\sum_c (h(c)-1)}$. By the hook-length identity
$\sum_{c \in \lambda} h(c) = b(\lambda) + b(\lambda') + n$ the latter is
$q^{b(\lambda) + b(\lambda')}$; splitting it as
$q^{2b(\lambda)} \cdot q^{b(\lambda') - b(\lambda)}$, the first factor is exactly
the prefactor of the fake degree at $q^2$ and the second is
$q^{\mathrm{content}(\lambda)}$:

$$
\dim_q^{\mathrm{bal}}(\lambda)
= q^{\sum_{c}(h(c)-1) \, - \, \sum_{k=1}^{n}(k-1)}
  \cdot \frac{\prod_{k=1}^{n}[k]_{q^2}}{\prod_{c \in \lambda}[h(c)]_{q^2}}
= q^{\,\mathrm{content}(\lambda) - n(n-1)/2}\; \tilde f^{\lambda}(q^2).
$$

**Step 2 (q-hook-maj).** The fake degree has a combinatorial meaning.
Stanley's formula gives, for every $\lambda \vdash n$,
$\sum_{T \in \mathrm{SYT}(\lambda)} q^{\mathrm{maj}(T)} = \tilde f^{\lambda}(q)$
\cite{stanley1999}.

**Step 3 (descent preservation on involutions).** It remains to move the
major index from tableaux to involutions. RSK restricts to a
bijection $w \mapsto P(w)$ from the involutions of RSK shape $\lambda$ onto
$\mathrm{SYT}(\lambda)$, and $\mathrm{Des}(w) = \mathrm{Des}(P(w))$
(Schützenberger) \cite{sagan2001}; hence $\mathrm{maj}(w) = \mathrm{maj}(P(w))$ and

$$
\sum_{w \in \mathrm{Inv}(S_n),\; \lambda(w) = \lambda} q^{\,2\,\mathrm{maj}(w)}
= \tilde f^{\lambda}(q^2).
$$

Multiplying by $q^{\mathrm{content}(\lambda)}$, summing over $\lambda \vdash n$,
and applying Step 1 termwise yields
$\sum_{w} q^{2\,\mathrm{maj}(w) + \mathrm{content}(\lambda(w))}
= \sum_{\lambda \vdash n} q^{\mathrm{content}(\lambda)} \tilde f^{\lambda}(q^2)
= q^{n(n-1)/2} S^{\mathrm{bal}}(n; q)$. The $q = 1$ specialisation counts the
standard Young tableaux, $\sum_{\lambda \vdash n} f^{\lambda} = I(n)$ with
$f^{\lambda} = \tilde f^{\lambda}(1)$ their number per shape.

**Step 4 (polynomiality and degree).** $\tilde f^{\lambda}(q)$ has
non-negative coefficients, lowest exponent $b(\lambda)$ (the quotient
$[n]_q!/\prod_c[h(c)]_q$ is a polynomial with constant term $1$), and degree
$b(\lambda) + \binom{n}{2} - \sum_c (h(c)-1) = b(\lambda) + \binom{n+1}{2} - \sum_c h(c)$.
Hence the summand $q^{\mathrm{content}(\lambda)}\tilde f^{\lambda}(q^2)$ has
lowest exponent $\mathrm{content}(\lambda) + 2b(\lambda) = b(\lambda) + b(\lambda') \geq 0$,
so the common value is a polynomial, and highest exponent
$$
b(\lambda') - b(\lambda) + 2b(\lambda) + n(n+1) - 2\sum_c h(c) = n^2 - \sum_c h(c),
$$
using $\sum_c h(c) = b(\lambda) + b(\lambda') + n$. All coefficients are
non-negative, so no cancellation occurs and the degree is
$\max_\lambda\bigl(n^2 - \sum_c h(c)\bigr) = n^2 - H_{\min}(n)$.

**Step 5 (the minimum).** The same identity gives
$\sum_c h(c) = \sum_{(i,j)\in\lambda}(i + j - 1)$. Call $i+j-1$ the level of
the cell $(i,j)$; the plane holds exactly $d$ cells of level $d$, hence at most
$T_d$ cells of level $\leq d$. Listing the cells of any $\lambda \vdash n$ in
increasing level, the $m$-th has level at least $\ell(m) = \min\{d : T_d \geq m\}$,
so $\sum_c h(c) \geq \sum_{m=1}^{n}\ell(m)$. Equality holds for the diagram
consisting of all cells of level $\leq k$ (the staircase $(k, \dots, 1)$,
$T_k \leq n$ maximal) together with any $n - T_k$ cells of level $k+1$, which is
again a Young diagram. Therefore
$$
H_{\min}(n) = \sum_{m=1}^{n}\ell(m) = \sum_{d \geq 1}\#\{m \leq n : \ell(m) \geq d\}
= \sum_{k \geq 0,\; T_k \leq n-1}(n - T_k),
$$
since $\ell(m) \geq d$ exactly when $m > T_{d-1}$. The terms $k = 0, 1$ give
$n + (n-1) = 2n - 1$ (for $n = 1$ only $k = 0$ occurs and the value $1$ agrees),
which is the stated closed form. When $n = T_k$ the minimiser is the staircase
and $H_{\min}(n) = \sum_{d=1}^{k} d\cdot d = k(k+1)(2k+1)/6$. Finally, with
$K = \max\{k : T_k \leq n-1\} = \sqrt{2n} + O(1)$,
$\sum_{k \leq K}(n - T_k) = nK - K^3/6 + O(K^2)$; the function $nK - K^3/6$
has derivative $n - K^2/2 = O(\sqrt n)$ at $K = \sqrt{2n} + O(1)$, so the sum is
$\sqrt{2}\,n^{3/2} - \tfrac{\sqrt 2}{3}n^{3/2} + O(n) = \tfrac{2\sqrt 2}{3}n^{3/2} + O(n)$. $\blacksquare$
