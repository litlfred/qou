*For a partition $\lambda \vdash n$ write $\sum_{c \in \lambda} h(c)$ for its total hook length, and let $H_{\min}(n)$ be the minimum of this over $\lambda \vdash n$. Write $T_k = k(k+1)/2$. Then*

$$
H_{\min}(n) \;=\; \sum_{k \ge 0,\; T_k \le n-1} (n - T_k) \;=\; 2n - 1 + \sum_{k \ge 2,\; T_k \le n-1} (n - T_k) \qquad (n \ge 1),
$$

*attained by the staircase $(k, k-1, \dots, 1)$ with $T_k \le n$ maximal together with $n - T_k$ further cells on its outer diagonal, taken from the top. When $n = T_k$ is triangular the staircase attains the minimum and $H_{\min}(n) = k(k+1)(2k+1)/6$, the square pyramidal number. For $n = 2, 3, 4, 5$, $n^2 - H_{\min}(n) = 1, 4, 8, 14$.*

For $n = 3, 4, 5$ these are the largest exponents in the decided multisets of :ref[prop:binding-period-involution-statistic-small-n].

**Proof.** *Hooks are levels.* Number rows and columns from $1$. The hook of the cell $(i, j)$ is its arm (cells to its right in row $i$), its leg (cells below it in column $j$) and the cell itself. Reversing each row, $j \mapsto \lambda_i + 1 - j$, matches the arm length of a cell with the number of cells to the left of the reversed cell, which is its column index minus one; so the arm lengths add up to $\sum_{(i,j)}(j - 1)$. Reversing each column does the same for legs, with $\sum (i - 1)$. Hence
$$
\sum_{c \in \lambda} h(c) = \sum_{(i,j) \in \lambda} (i + j - 1),
$$
and $i + j - 1$ is called the level of the cell.

*A lower bound for any $n$ cells.* The whole quadrant has exactly $d$ cells of level $d$, so at most $T_k$ cells of level at most $k$. Write the level of a cell as the number of $k \ge 0$ below it, and sum over the cells: the total level of a set $s$ of $n$ cells is at least $\sum_{0 \le k < n} \#\{c \in s : \text{level}(c) > k\}$, and each term is at least $n - T_k$ (or $0$). So any $n$ cells, in a Young diagram or not, have total level at least $\sum_{k \ge 0} \max(n - T_k, 0)$; the terms with $k \ge n$ vanish because $T_k \ge k$.

*The bound is attained.* Choose $k$ with $T_k \le n < T_{k+1}$ and put $r = n - T_k \le k$. The cells of level at most $k$ form the staircase, and adding $r$ cells of level $k+1$ from the top of the next diagonal keeps a Young diagram, because any cell above or to the left of a new cell has smaller level, hence lies in the staircase, or is the new cell itself. In this diagram the number of cells of level at most $j$ is $T_j$ for $j \le k$ and $n$ for $j > k$, which is $\min(T_j, n)$ in both cases, and every cell has level at most $n$: at most $k \le T_k = n$ when $r = 0$, and at most $k + 1 \le T_k + r = n$ when $r \ge 1$; so every inequality of the lower bound is an equality. The terms $k = 0, 1$ of the sum are $n$ and $n - 1$, which gives the second form.

*Staircase and small $n$.* For $n = T_k$ the diagram above is the staircase ($r = 0$), whose $d$ cells of level $d$ contribute $d^2$, and $\sum_{d \le k} d^2 = k(k+1)(2k+1)/6$. Finally $H_{\min}(2), \dots, H_{\min}(5) = 3, 5, 8, 11$, so $n^2 - H_{\min}(n) = 1, 4, 8, 14$. $\square$
