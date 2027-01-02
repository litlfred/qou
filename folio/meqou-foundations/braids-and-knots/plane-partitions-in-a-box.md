Put at most $k$ cubes on each cell of an $a \times b$ board, so that the heights never go down along a row or along a column. MacMahon counted these piles by the number of cubes, and the answer is a product. Here we state his formula over every commutative ring. We also give the form that Chapoton found: the count for height $k$ is the value of one polynomial at the $q$-integer $1 + q + \dots + q^{k-1}$.

*Notation.* On this page $[m] = 1 + q + \dots + q^{m-1}$ for $m \ge 0$. This is not the balanced $[m]$ of the other pages. Let $a, b, k \ge 0$. Let $\mathcal{B}_k$ be the set of all functions $\sigma$ from $\{1, \dots, a\} \times \{1, \dots, b\}$ to $\{0, \dots, k\}$ with
$$
  \sigma(i, j) \le \sigma(i', j') \quad \text{if } i \le i' \text{ and } j \le j' ,
$$
and let $|\sigma| = \sum_{i, j} \sigma(i, j)$. When we turn the board by $180$ degrees, the heights go down along the rows and columns. So these functions are the plane partitions in a box of size $a \times b \times k$.

1. *Let $R$ be a commutative ring and $q \in R$. Then*
$$
  \prod_{i=1}^{a} \prod_{j=1}^{b} \,[i + j - 1] \;\cdot \sum_{\sigma \in \mathcal{B}_k} q^{|\sigma|} \;=\; \prod_{i=1}^{a} \prod_{j=1}^{b} \,[i + j - 1 + k] .
$$

2. *Over the field $\mathbb{Q}(q)$, the polynomial*
$$
  E(x) = \prod_{i=1}^{a} \prod_{j=1}^{b} \frac{[i + j - 1] + q^{\,i + j - 1}\,x}{[i + j - 1]}
$$
*satisfies $E([k]) = \sum_{\sigma \in \mathcal{B}_k} q^{|\sigma|}$ for every $k \ge 0$. It is the only polynomial in $x$ with this property.*

*Example.* For $a = b = 2$ and $k = 1$ the sum is $1 + q + 2 q^2 + q^3 + q^4$, for six piles. The right side of item 1 divided by the first product on the left is $[3][4] / [2] = (1 + q + q^2)(1 + q^2)$, which is the same.

**Earlier work.** Item 1 is MacMahon's box formula; see \cite[Section 7.21]{stanley1999}. Item 2 is due to Chapoton; it is Proposition 4.12 in the arXiv version of \cite{chapoton2016}. There $E$ is called the $q$-Ehrhart polynomial of the product of two chains.
