Write $p_i = (1-q)q^{i-1}$, so that $\sum_i p_i = 1$ and $\sum_i p_i^2 = (1-q)/(1+q)$. Expanding the square,

$$
  \mathbb{E} \sum_i (\lambda_i - n p_i)^2 = \mathbb{E} \sum_i \lambda_i^2 - 2n\, \mathbb{E} \sum_i p_i \lambda_i + n^2 \sum_i p_i^2 .
$$

The idea is that each of the first two terms is, up to an error of order $n$, equal to $n^2 \sum p_i^2$ or bounded by it on the useful side, so the terms of order $n^2$ cancel. For the squares this needs the mean of the contents, and for the mixed term it needs a bound on the number of boxes in the lower rows. Both can be read from the growth of the diagram: by the proof of [the identities](#prop:q-plancherel-measure-conjugation-identities), $\mathbb{M}_{n,q}$ is the law at time $n$ of a chain that adds one box at a time.

*Step 1: the mean content.* Let $r_\lambda$ and $c_\lambda$ count the standard tableaux of shape $\lambda$ with $2$ to the right of $1$ and with $2$ below $1$, and put $d_\lambda = r_\lambda - c_\lambda$. This is the character of $\lambda$ at a transposition. The sum of all transpositions acts on the irreducible representation of shape $\lambda$ by the scalar $\kappa_\lambda$, and taking its trace gives Frobenius' formula

$$
  2\,\kappa_\lambda f^\lambda = n(n-1)\, d_\lambda .
$$

Removing the box with the largest entry does not move $1$ and $2$ as long as at least two boxes remain. So $d$ obeys the same branching rule as $f$: for $n \geq 2$, $d_\Lambda$ is the sum of $d_\lambda$ over the diagrams $\lambda$ below $\Lambda$. The weights of the chain that leave a diagram sum to one. Hence the sum $\sum_\lambda q^{n(\lambda)} d_\lambda / \prod_\square \{h(\square)\}_q$ does not depend on $n \geq 2$. At $n = 2$ the row contributes $1/(1+q)$ and the column $-q/(1+q)$, so its value is $(1-q)/(1+q)$, and

$$
  \mathbb{E}\, \kappa_\lambda = \frac{n(n-1)}{2} \cdot \frac{1-q}{1+q} .
$$

*Step 2: the lower rows.* Let $T_k$ be the number of boxes of $\lambda$ below row $k$. The claim is $\mathbb{E}\, T_k \leq n q^k$. It is enough that from any diagram $\lambda$ the next box lands below row $k$ with probability at most $q^k$. Delete the first $k$ rows of $\lambda$ and call the rest $\mu$. The hooks of the remaining boxes do not change, because a hook only looks right and down. If a box can be added to $\lambda$ below row $k$, then it can be added to $\mu$, with its row number lowered by $k$. Compare the two weights. The row number accounts for a factor $q^k$. In the hook products, the deleted boxes contribute ratios $\{h\}_q / \{h^+\}_q$, with $h^+$ the hook length after the new box is added. As $h^+ \geq h$ and $q > 0$, each ratio is at most $1$. So the weight of the box for $\lambda$ is at most $q^k$ times its weight for $\mu$. The weights for $\mu$ sum to one, which proves the claim.

*Step 3: the two terms.* A row of length $r$ satisfies $r^2 = \sum_{j=1}^{r} (2j - 1)$. With $j$ and $i$ the column and the row of a box, $2j - 1 = 2(j - i) + 2(i-1) + 1$, so

$$
  \sum_i \lambda_i^2 = 2\kappa_\lambda + 2 n(\lambda) + n .
$$

The box in row $i$ is counted by $T_1, \dots, T_{i-1}$, so $n(\lambda) = \sum_{k \geq 1} T_k$ and $\mathbb{E}\, n(\lambda) \leq n \sum_{k \geq 1} q^k = nq/(1-q)$. In the same way $q^{i-1} = 1 - (1-q)\sum_{k=1}^{i-1} q^{k-1}$ gives

$$
  \sum_i q^{i-1} \lambda_i = n - (1-q) \sum_{k \geq 1} q^{k-1} T_k ,
  \qquad
  \mathbb{E} \sum_i q^{i-1}\lambda_i \geq n - (1-q)\, n \sum_{k \geq 1} q^{2k-1} = \frac{n}{1+q} .
$$

*Step 4: adding up.* With $S = (1-q)/(1+q) = \sum_i p_i^2$ the three estimates give

$$
  \mathbb{E} \sum_i (\lambda_i - n p_i)^2
  \leq \Bigl( n(n-1) S + \frac{2nq}{1-q} + n \Bigr) - 2n^2 S + n^2 S
  = n \Bigl( 1 - S + \frac{2q}{1-q} \Bigr) = \frac{4q}{1-q^2}\, n .
$$

Every term of the sum is nonnegative, so the bound holds for the first $N$ rows, for each $N$.

*Consequences.* On the event $|\lambda_i - n p_i| \geq t$ the sum over the rows up to $i$ is at least $t^2$, so $t^2$ times the probability of the event is at most the mean. With $t = \varepsilon n$ the bound is $4q/((1-q^2)\varepsilon^2 n)$, which tends to $0$.

*Columns.* Let $q > 1$. By the conjugation identity, if $\lambda$ has the law $\mathbb{M}_{n,q}$, then $\lambda'$ has the law $\mathbb{M}_{n,q^{-1}}$. The rows of $\lambda'$ are the columns of $\lambda$, and $q^{-1} < 1$. $\square$
