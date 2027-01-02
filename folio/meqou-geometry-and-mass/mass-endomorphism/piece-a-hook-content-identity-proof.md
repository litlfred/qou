The idea is that both sides count the same thing. After expanding $h = \mathrm{arm} + \mathrm{leg} + 1$ and $c = j - i$, the squared terms cancel in pairs by a reflection of each row and each column. What remains is a sum of four terms, each counting the pairs of distinct cells in one relative position: same row, same column, one north-west of the other, one north-east of the other. Every pair of distinct cells is in exactly one of these positions, so the four terms add up to $n^2 - n$.

Index cells $\square = (i,j)$ from $0$, with $i$ the row and $j$ the column. Let $r_i$ be the length of row $i$ and $s_j$ the length of column $j$, so $\mathrm{arm}(i,j) = r_i - 1 - j$ and $\mathrm{leg}(i,j) = s_j - 1 - i$.

*Step 1: expand.* Write $a$, $l$ for the arm and leg of a cell. For each cell,
$$
  h^2 - c^2 = (a + l + 1)^2 - (j - i)^2
  = (a^2 - j^2) + (l^2 - i^2) + 1 + 2al + 2ij + 2a + 2l .
$$

*Step 2: reflect rows and columns.* In row $i$ the column index $j$ runs over $0, \dots, r_i - 1$, and the arm $r_i - 1 - j$ runs over the same values in reverse order. So for any function $F$, $\sum_{\square} F(a) = \sum_{\square} F(j)$. In the same way, reflecting each column shows $\sum_{\square} F(l) = \sum_{\square} F(i)$. With $F(x) = x^2$ the two bracketed differences in Step 1 sum to zero, and with $F(x) = x$ the linear terms become $\sum j$ and $\sum i$. Summing Step 1 over the $n$ cells therefore gives
$$
  \sum_{\square} h^2 - \sum_{\square} c^2
  = n + 2\Bigl(\sum_{\square} al + \sum_{\square} ij + \sum_{\square} j + \sum_{\square} i\Bigr).
$$

*Step 3: each sum counts pairs.* Each of the four sums counts the unordered pairs of distinct cells in one relative position.
- *Same row.* The cell $(i,j)$ has exactly $j$ cells to its left in its row, so $\sum j$ counts the same-row pairs, each once through its right-hand member.
- *Same column.* In the same way $\sum i$ counts the same-column pairs, each once through its lower member.
- *North-west / south-east.* Every cell $(i',j')$ with $i' < i$ and $j' < j$ lies in the diagram, because a Young diagram is closed under moving up and left. So $(i,j)$ has exactly $ij$ cells strictly to its north-west, and $\sum ij$ counts these pairs, each through its south-east member.
- *North-east / south-west.* Let $R = (i_1, j_2)$ and $B = (i_2, j_1)$ with $i_1 < i_2$ and $j_1 < j_2$. The corner cell $(i_1, j_1)$ lies in the diagram, $R$ is in its arm and $B$ is in its leg. Conversely, a cell together with one cell of its arm and one cell of its leg determines such a pair, and the corner is recovered as (row of $R$, column of $B$). So $\sum al$ counts the north-east/south-west pairs, each once.

Two distinct cells either share a row, or share a column, or differ in both coordinates; in the last case they sit either north-west/south-east or north-east/south-west of each other. So the four classes partition the $\binom{n}{2}$ unordered pairs, and
$$
  \sum_{\square} al + \sum_{\square} ij + \sum_{\square} j + \sum_{\square} i = \binom{n}{2} = \frac{n^2 - n}{2}.
$$

*Step 4: conclude.* Substituting into Step 2 gives $\sum h^2 - \sum c^2 = n + (n^2 - n) = n^2$.

The argument uses only the shape of one diagram, namely closure under moving up and left. It never uses the hook-length formula, $\dim S^\lambda$, or the number of standard tableaux, as the statement claims. For example, $\lambda = (2,1)$ has hooks $3,1,1$ and contents $0,1,-1$, and $9 + 1 + 1 = 11 = 2 + 9$. ∎
