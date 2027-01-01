*Let $R$ be a commutative ring, and let $a, b, \beta, \gamma, c, r \in R$.*

1. **The braid relation leaves one scalar factor.** *Let $\sigma, \tau, S$ be elements of an associative $R$-algebra $E$ satisfying $\sigma\tau\sigma = \tau\sigma\tau$, and suppose that $r' \cdot S = 0 \implies r' = 0$ for every $r' \in R$. If $\sigma S = c_1 S$ and $\tau S = c_2 S$ for units $c_1, c_2 \in R^\times$, then $c_1 = c_2$.*
2. **Double crossing on an ordered pair.** *Suppose a swap sends $(a, b) \mapsto (\gamma b, \beta a)$ and acts as scalar multiplication by $c$ (so $\gamma b = c a$ and $\beta a = c b$). If $a$ is regular in $R$, then $c^2 = \beta\gamma$.*

On the split $(3, 2)$ strand bundle $A = \{0, 1, 2\}$, $B = \{3, 4\}$ with cleared balanced Levi vector $Y = (-2, -2, -2, 3, 3)$, form the cleared pair-exchange exponent $e(T, Y_i, Y_j; r) = 3T + r\,Y_i Y_j$ across the **symmetric channel** and the **exclusion channel**:

| Strand pair | Symmetric channel | Exclusion channel |
|---|---|---|
| Two $B$-strands ($YY' = 9$; $T = 3, -9$) | $9(1 + r)$ | $9(r - 3)$ |
| Two $A$-strands ($YY' = 4$; $T = 4, -8$) | $12 + 4r$ | $4r - 24$ |
| One $A$-strand and one $B$-strand ($YY' = -6$; $T = 0$) | $m = -6r$ | $m = -6r$ |

3. **Like pairs.** *The two exclusion-channel entries of like pairs agree if and only if $5r = 3$, and the two symmetric-channel entries of like pairs agree if and only if $5r = 3$.*
4. **Midpoint and split ratio at $5r = 3$.** *When $5r = 3$, $2m$ equals the sum of the symmetric-channel and exclusion-channel entries for $B$-pairs and for $A$-pairs alike, and $8r = 3(1 + r)$.*
5. **No common value for all three pair types.** *If $18 \neq 0$ in $R$, no $r \in R$ makes all three exclusion-channel entries agree, and no $r \in R$ makes all three symmetric-channel entries agree.*
6. **Balanced Levi sum over all five strands.** *For every $r \in R$ and every strand $i \in \{0, 1, 2, 3, 4\}$, $\sum_{j=0}^{4} e(0, Y_i, Y_j; r) = 0$.*
