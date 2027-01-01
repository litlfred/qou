> *General Volume 0 foundation:* The ring-first Plancherel rank identity $\sum_i d_i^2 = n!$ and weight bounds $0 \le w_i \le 1$ are proved in Volume 0 ([split Hecke Plancherel weights](#meqou-foundations:prop:split-hecke-plancherel-weights)).

*Let $R$ be a nonzero commutative ring over which $A = H_n(R, q)$ splits, $A \cong \prod_\lambda \mathrm{End}_R(V_\lambda)$ with each $V_\lambda$ free of finite rank. The canonical Plancherel weights $w_\lambda(1) = (\mathrm{rank}\, V_\lambda)^2/n!$ are rational numbers and form a probability distribution:*

1. *Each $w_\lambda(1)$ lies in $[0, 1]$.*
2. *$\sum_{\lambda} w_\lambda(1) = 1$.*

The splitting exists when $[1]_q, \dots, [n]_q$ are units, by [the splitting of $H_n(q)$](#meqou-foundations:prop:hecke-separable-quantum-integers), and then $\lambda$ runs over the partitions of $n$. Both conditions come from counting ranks. $A$ is free with basis $\{T_w\}_{w \in S_n}$, so it has rank $n!$; the algebra $\mathrm{End}_R(V_\lambda)$ has rank $(\mathrm{rank}\, V_\lambda)^2$, so $\sum_{\lambda} (\mathrm{rank}\, V_\lambda)^2 = n!$. Dividing by $n!$ gives the normalisation, and since every term is a non-negative square bounded by the total, each $w_\lambda(1)$ lies in $[0, 1]$.
