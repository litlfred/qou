**Item 1, the ratio of hook products.** Both sides are values at $q$ of polynomials with integer coefficients. So we may work in the field $\mathbb{Q}(q)$. There $\{m\}_q = (q^m - 1)/(q - 1)$ is not zero for $m \ge 1$.

The *content* of the box in row $i$ and column $j$ is $j - i$. Let $s_0, s_1, \dots, s_r$ be the boxes that can be added to $\lambda$, from the top right to the bottom left. Let $t_1, \dots, t_r$ be the boxes that can be removed from $\lambda$, in the same order, so that $t_u$ is between $s_{u-1}$ and $s_u$. Let $a_u$ be the content of $s_u$ and $b_u$ the content of $t_u$. Then
$$
  a_0 > b_1 > a_1 > b_2 > \dots > b_r > a_r .
$$
If $t_u$ is in row $k$ and $s_u$ is in column $d$, then $s_u$ is in row $k + 1$, and $b_u - a_u$ is the number of columns of $\lambda$ from $d$ to the column of $t_u$. These are all columns of height $k$. In the same way, $a_{u-1} - b_u$ is the number of rows of $\lambda$ that end in the column of $t_u$.

Now we add the box $s = s_v$, in row $i$ and column $j$, and get $\Lambda$. The new box has the hook length $1$. The hook lengths of the boxes of row $i$ to the left of $s$, and of the boxes of column $j$ above $s$, become larger by $1$. All others stay the same. Consider the boxes of row $i$ in the columns of height $k$, where $t_u$ is in row $k$, $u > v$. From left to right their hook lengths go down in steps of $1$. The last one is in the column of $t_u$ and has the hook length $a_v - b_u$. The first one has the hook length $a_v - a_u - 1$. So these boxes give to $H(\lambda)/H(\Lambda)$ the factor
$$
  \frac{\{a_v - b_u\}_q}{\{a_v - b_u + 1\}_q} \cdots \frac{\{a_v - a_u - 1\}_q}{\{a_v - a_u\}_q} = \frac{\{a_v - b_u\}_q}{\{a_v - a_u\}_q} .
$$
In the same way, the boxes of column $j$ in the rows that end in the column of $t_u$, $u \le v$, give the factor $\{b_u - a_v\}_q / \{a_{u-1} - a_v\}_q$. So
$$
  \frac{H(\lambda)}{H(\Lambda)} = \prod_{u > v} \frac{\{a_v - b_u\}_q}{\{a_v - a_u\}_q} \;\prod_{u \le v} \frac{\{b_u - a_v\}_q}{\{a_{u-1} - a_v\}_q} .
$$
Let $x_u = q^{a_u}$ and $y_u = q^{b_u}$. The factors of the first product are $\dfrac{x_u}{y_u} \cdot \dfrac{x_v - y_u}{x_v - x_u}$. Those of the second product are $\dfrac{x_v - y_u}{x_v - x_{u-1}}$. The product of the $x_u / y_u$ over $u > v$ is $q^{-(j-1)}$, because $\sum_{u > v} (b_u - a_u)$ is the number of columns to the left of $s_v$. With $P(x) = \prod_{u=1}^{r} (x - y_u)$ we get
$$
  \frac{H(\lambda)}{H(\Lambda)} = q^{-(j-1)}\, \frac{P(x_v)}{\prod_{u \ne v} (x_v - x_u)} .
$$

**Item 1, the sums.** The polynomial $P$ has the degree $r$, and $x_0, \dots, x_r$ are $r + 1$ different points. So Lagrange interpolation gives
$$
  P(x) = \sum_{v=0}^{r} P(x_v) \prod_{u \ne v} \frac{x - x_u}{x_v - x_u} .
$$
The coefficient of $x^r$ says
$$
  \sum_{v=0}^{r} \frac{P(x_v)}{\prod_{u \ne v} (x_v - x_u)} = 1 .
$$
This is $\sum_\Lambda q^{\,j-1} H(\lambda)/H(\Lambda) = 1$. The value at $x = 0$, divided by $(-1)^r x_0 x_1 \cdots x_r$, says
$$
  \sum_{v=0}^{r} \frac{1}{x_v} \cdot \frac{P(x_v)}{\prod_{u \ne v} (x_v - x_u)} = \frac{y_1 \cdots y_r}{x_0 x_1 \cdots x_r} = 1 .
$$
The last equation holds because $\sum_{u \ge 1} (b_u - a_u)$ is the number $\lambda_1$ of all columns, and $\lambda_1 = a_0$. As $1/x_v = q^{\,i - j}$, this is $\sum_\Lambda q^{\,i-1} H(\lambda)/H(\Lambda) = 1$. We multiply both equations by $\prod_\Lambda H(\Lambda)$ and get item 1.

**Item 2.** Now all $H(\Lambda)$ are units. We divide item 1 by $\prod_\Lambda H(\Lambda)$ and get the first equation. For the second one we use $\mathbb{M}_{n,q}(\mu) = q^{\,n(\mu)} f^\mu / H(\mu)$. So
$$
  \sum_{\mu \nearrow \Lambda} \mathbb{M}_{n,q}(\mu)\, p_q(\mu, \Lambda) = \frac{q^{\,n(\Lambda)}}{H(\Lambda)} \sum_{\mu \nearrow \Lambda} f^\mu = \frac{q^{\,n(\Lambda)}}{H(\Lambda)}\, f^\Lambda .
$$
Here $\sum_\mu f^\mu = f^\Lambda$, because the largest entry of a standard tableau is in a box that can be removed.

**Item 3.** For $q > 0$ all $\{k\}_q$ with $k \ge 1$ are positive, so $H(\lambda)$ and the inverse of $H(\Lambda)$ are positive. The empty partition has $\mathbb{M}_{0,q} = 1$. So the law after $n$ steps is $\mathbb{M}_{n,q}$, by item 2 and induction on $n$. $\blacksquare$
