By multi-linear distributivity in the commutative ring $R$, the sum over all tuples $(c_1, \dots, c_M) \in \mathcal{C}^M$ of a product of independent single-site factors equals the product of the single-site sums:
$$
  \sum_{(c_1, \dots, c_M) \in \mathcal{C}^M} \prod_{m=1}^{M} G_{t_m}(c_m)
  \;=\;
  \prod_{m=1}^{M} \left(\sum_{c \in \mathcal{C}} G_{t_m}(c)\right)
  \;=\;
  a^p\,b^r.
$$
For the flipped assignment $(t'_1, \dots, t'_M)$, which carries $p + 1$ factors equal to $a$ and $r - 1$ factors equal to $b$ (since $r \ge 1$), the same identity evaluates the configuration sum to $a^{p+1}\,b^{r-1}$. Subtracting the two sums and factoring out the common $(M - 1)$-site spectator product $a^p\,b^{r-1}$ gives $a^{p+1}\,b^{r-1} - a^p\,b^r = a^p\,b^{r-1}(a - b)$. $\square$
