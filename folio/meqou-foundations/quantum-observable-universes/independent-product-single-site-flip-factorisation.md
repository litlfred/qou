*Let $R$ be a commutative ring, let $\mathcal{C}$ be a finite channel alphabet, and let $G_+, G_- \colon \mathcal{C} \to R$ be two per-site weight assignments with channel sums $a := \sum_{c \in \mathcal{C}} G_+(c)$ and $b := \sum_{c \in \mathcal{C}} G_-(c)$. Let $(t_1, \dots, t_M) \in \{+, -\}^M$ be an $M$-site assignment containing $p$ sites of type $+$ and $r \ge 1$ sites of type $-$ ($M = p + r$), and let $(t'_1, \dots, t'_M)$ be obtained by flipping exactly one $-$ site to $+$ ($p + 1$ sites of type $+$ and $r - 1$ sites of type $-$). Then summing the product-weight difference over all $|\mathcal{C}|^M$ joint channel configurations $(c_1, \dots, c_M) \in \mathcal{C}^M$ yields*
$$
  \sum_{(c_1, \dots, c_M) \in \mathcal{C}^M}
  \left(\prod_{m=1}^{M} G_{t'_m}(c_m) \;-\; \prod_{m=1}^{M} G_{t_m}(c_m)\right)
  \;=\;
  a^{p+1}\,b^{r-1} - a^p\,b^r
  \;=\;
  a^p\,b^{r-1}\,(a - b).
$$
