Everything rests on two properties of the logarithm: it turns products into sums, and it is strictly increasing.

*Item 1.* Multiplying every $P_\lambda$ by $c$ multiplies their sum by $c$, so the left side of the identity grows by $\log|c|$. On the right, each $\log|cP_\lambda|$ grows by $\log|c|$, and the weights add up to $W$, so the right side grows by $\alpha W\log|c|$. If the identity holds both before and after the rescaling, the two increments agree: $(\alpha W - 1)\log|c| = 0$. Since $|c|$ is positive and different from $1$, $\log|c| \neq 0$, so $\alpha W = 1$. The nonvanishing of the $P_\lambda$ and of their sum is what lets $\log$ split the products.

*Item 2.* Multiply the identity by $W$ and use $\alpha W = 1$; conversely multiply by $\alpha$.

*Item 3.* Suppose all $P_\lambda > 0$. Each $P_\lambda$ is one positive term of the sum $\sum_D P_\mu$, and since $D$ has a second element, whose term is also positive, $P_\lambda$ is strictly smaller than the sum. The logarithm is strictly increasing, so $\log P_\lambda < \log\sum_D P_\mu$ for every $\lambda$. Multiplying by $w_\lambda > 0$ and adding over the nonempty set $D$ gives $\sum_D w_\lambda\log P_\lambda < W\log\sum_D P_\mu$. If all $P_\lambda < 0$, apply this to $-P$, which changes no absolute value. Now if some $\alpha$ made the identity hold at every $cP$, item 1 with $c = 1$ and $c = 2$ would force $\alpha W = 1$, and item 2 at $c = 1$ would turn the identity into the equality $W\log|\sum_D P_\lambda| = \sum_D w_\lambda\log|P_\lambda|$, contradicting the strict inequality.

*Item 4.* The partition $(5)$ has $a = \binom52 = 10$ and $(4,1)$ has $a = \binom42 + \binom12 = 6$; both are at least $4$ and the two partitions differ. So the deep set of $5$ has two distinct elements and item 3 applies.

The Lean proof follows these steps: `alpha_forced` (item 1), `residueIdentity_iff` (item 2), `weightedLog_lt_of_pos`, `weightedLog_lt_of_neg` and `no_alpha_of_one_sign` (item 3), `two_deep_n5` (item 4), bundled as `plancherel_term_7_rescaling`. $\square$
