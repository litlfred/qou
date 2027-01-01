**Idea.** The sum $Z_n$ grows one box at a time. At the special values $X = Q^r$, adding a box in all possible ways multiplies the hook-content product by the same number $1 + Q + \cdots + Q^{r-1}$, whatever the diagram. So $Z_n$ is the $n$-th power of that number. Both sides are polynomials in $X$, and they agree at infinitely many values of $X$, so they agree for every $X$.

**Step 1: the product at $X = Q^r$.** Treat $Q$ as an indeterminate over $\mathbb{Q}$, and let $\mu$ have at most $r$ rows. Put $\beta_i = \mu_i + r - i$ and $t_i = Q^{\beta_i}$ for $1 \le i \le r$. The factors $1 - Q^{r + c(x)}$ over the boxes of row $i$ multiply to $\prod_{k=1}^{\beta_i}(1 - Q^k)\big/\prod_{k=1}^{r-i}(1 - Q^k)$. The hook lengths in row $i$ are the numbers $1, \dots, \beta_i$ with the differences $\beta_i - \beta_j$, $j > i$, left out. After cancellation row $i$ contributes $\prod_{j > i}(1 - Q^{\beta_i - \beta_j})\big/\prod_{k=1}^{r-i}(1 - Q^k)$, and the factor $Q^{n(\mu)}$ turns the numerators into differences of the $t_i$:

$$
s_{\mu, Q^r}(Q) = \prod_{1 \le i < j \le r} \frac{t_i - t_j}{Q^{r-i} - Q^{r-j}} .
$$

If $\mu$ has more than $r$ rows, the first box of row $r + 1$ has content $-r$, its factor $1 - Q^{0}$ vanishes, and $s_{\mu, Q^r}(Q) = 0$.

**Step 2: adding a box in all possible ways.** Adding a box at the end of row $a$ replaces $t_a$ by $Q t_a$ and leaves the other $t_j$ alone, so it multiplies the product of Step 1 by $R_a = \prod_{j \ne a} (Q t_a - t_j)/(t_a - t_j)$. When row $a$ cannot be extended, $\mu_{a-1} = \mu_a$, so $Q t_a = t_{a-1}$ and $R_a = 0$. The sum over the addable boxes is therefore $\sum_{a=1}^r R_a$. To find it, expand in partial fractions

$$
\prod_{j=1}^r \frac{Q x - t_j}{x - t_j} = Q^r + \sum_{a=1}^r \frac{(Q - 1)\, t_a R_a}{x - t_a}
$$

and put $x = 0$. The left side is $1$, and the right side is $Q^r - (Q-1)\sum_a R_a$. Hence

$$
\sum_{\nu = \mu + \square} s_{\nu, Q^r}(Q) = [r]_Q \; s_{\mu, Q^r}(Q), \qquad [r]_Q = 1 + Q + \cdots + Q^{r-1} = \frac{1 - Q^r}{1 - Q} .
$$

The factor $[r]_Q$ does not depend on $\mu$. For $\mu$ with more than $r$ rows both sides are $0$, because adding a box does not remove a row.

**Step 3: the telescope at $X = Q^r$.** The box with the largest entry of a standard tableau of shape $\nu$ can be taken away, so $f^\nu = \sum_{\mu = \nu - \square} f^\mu$. Exchanging the two sums and using Step 2,

$$
Z_{n+1} = \sum_{\nu \vdash n+1} f^\nu s_{\nu, Q^r}(Q) = \sum_{\mu \vdash n} f^\mu \sum_{\nu = \mu + \square} s_{\nu, Q^r}(Q) = [r]_Q\, Z_n .
$$

Since $Z_0 = 1$, one gets $Z_n = [r]_Q^{\,n} = \bigl((1 - Q^r)/(1 - Q)\bigr)^n$. This is the principal specialisation of the classical identity $\sum_{\mu \vdash n} f^\mu s_\mu = p_1^{\,n}$ \cite{stanley1999}.

**Step 4: from the values $Q^r$ to all $X$, and to every ring.** The box in row $i$ and column $j$ contributes $Q^{i-1}(1 - X Q^{j-i}) = Q^{i-1} - X Q^{j-1}$ to the numerator, so $Z_n$ is a polynomial in $X$ of degree at most $n$ over $\mathbb{Q}(Q)$, and so is $\bigl((1 - X)/(1 - Q)\bigr)^n$. By Step 3 they agree at $X = Q^r$ for every $r \ge 1$. These values are pairwise distinct, so the two polynomials are equal. The identity therefore holds in the ring obtained from $\mathbb{Z}[Q, X]$ by inverting $1 - Q^h$ for $1 \le h \le n$, which is a subring of $\mathbb{Q}(Q, X)$. For $K$, $Q$, $X$ as in the statement there is a ring map from it to $K$ that carries $Q$ to $Q$ and $X$ to $X$, and the identity passes along this map.

**Step 5: the closed form for $y_\lambda$.** The [closed form](#meqou-foundations:prop:wenzl-markov-trace-weights) says $y_\lambda = s_{\lambda, X}(Q)/Z_n$. From $X(1 - Q + qz) = qz$ one gets $(1 - X)(1 - Q + qz) = 1 - Q$, which is a unit, so $1 - X$ is a unit. By Step 4, $Z_n$ is then invertible with inverse $(1 - Q)^n/(1 - X)^n$, and

$$
y_\lambda = Q^{n(\lambda)} \cdot \frac{(1 - Q)^n}{(1 - X)^n} \cdot \prod_{x \in \lambda} \frac{1 - X Q^{c(x)}}{1 - Q^{h(x)}} .
$$

The normaliser, a sum over all partitions of $n$, has become a single power, which is why the closed form costs one pass over the boxes of $\lambda$. ∎
