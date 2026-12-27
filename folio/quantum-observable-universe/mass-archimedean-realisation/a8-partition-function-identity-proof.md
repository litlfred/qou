The identity has two halves: the five numbers $p(1), \ldots, p(5)$ have to be counted, and then the sum has to be compared with $a_8$ coefficient by coefficient. The counting is the real content; the comparison is bookkeeping.

**Counting the partitions.** A partition of $n$ is a way of writing $n$ as a sum of positive integers with the order of the summands ignored, that is, a finite multiset of positive integers whose sum is $n$. This description makes the count finite and mechanical. A partition of $n$ has at most $n$ parts, because each part is at least $1$, and each part is at most $n$, because the parts sum to $n$. So every partition of $n$ is a multiset of some size $k \le n$ drawn from $\{1, \ldots, n\}$, and conversely such a multiset is a partition of $n$ exactly when its elements sum to $n$. Counting partitions therefore amounts to listing the multisets of each size $k \le n$ from $\{1, \ldots, n\}$ and keeping those with sum $n$. Since a partition is determined by its multiset of parts, nothing is counted twice.

Listed by number of parts, from one part to $n$ parts:

- $n = 1$: $1$. So $p(1) = 1$.
- $n = 2$: $2$; $1 + 1$. So $p(2) = 2$.
- $n = 3$: $3$; $2 + 1$; $1 + 1 + 1$. So $p(3) = 3$.
- $n = 4$: $4$; $3 + 1$, $2 + 2$; $2 + 1 + 1$; $1 + 1 + 1 + 1$. So $p(4) = 5$.

For $n = 5$, as a worked example: with one part there is only $5$. With two parts $a \ge b \ge 1$ and $a + b = 5$, the larger part is $4$ or $3$, giving $4 + 1$ and $3 + 2$. With three parts, the largest part is at most $3$ (otherwise the two remaining parts, each at least $1$, would push the sum past $5$), giving $3 + 1 + 1$ and $2 + 2 + 1$. With four parts the only option is $2 + 1 + 1 + 1$, and with five parts only $1 + 1 + 1 + 1 + 1$. That is
$$
  1 + 2 + 2 + 1 + 1 \;=\; 7
$$
partitions, so $p(5) = 7$.

**Comparing coefficients.** In $\sum_{n=1}^{5} p(n)\,X^{5-n}$ the index $n$ contributes only to the power $X^{5-n}$. As $n$ runs over $1, \ldots, 5$ these powers are $X^4, X^3, X^2, X^1, X^0$, all different, so no two terms combine and the coefficient of $X^{5-n}$ is exactly $p(n)$. Substituting the counts gives
$$
  \sum_{n=1}^{5} p(n)\,X^{5-n} \;=\; 1\cdot X^4 + 2\,X^3 + 3\,X^2 + 5\,X + 7,
$$
which is $a_8(X)$ term by term in $\mathbb{Z}[X]$. ∎
