*Let $R$ be an ordered commutative ring. Let each state $i$ of a set have a crossing number $n_i \in \mathbb{N}$ and a positive reading $v_i \in R$. For $t \in R$ the* priced action *of $i$ is $t^{n_i} v_i$: each crossing costs one factor $t$.*

1. ***(The order.)*** *Let $t \geq 1$ and $m \in \mathbb{N}$. Suppose that $n_i < n_j$ implies $n_i + m \leq n_j$, and that $v_i < t^m v_j$ for all $i, j$. Then*

$$
  t^{n_i} v_i < t^{n_j} v_j \iff n_i < n_j, \ \text{or } n_i = n_j \text{ and } v_i < v_j .
$$

2. ***(Below the price.)*** *If $t > 0$, $n_j = n_i + m$ and $t^m v_j < v_i$, then $j$ has the smaller priced action although it has more crossings.*

3. ***(The least price.)*** *Let $q \geq 1$ have an inverse, and let a crossing have the eigenvalues $q$ and $-q^{-1}$, with readings $a \geq 0$ and $b$ of a word on the two eigenspaces. At $t = q$ two further crossings do not lower the priced action: $a + b \leq q^2(q^2 a + q^{-2} b)$. If $t^2 < q^2$ and $b > 0$, they lower it for $a = 0$.*

4. ***(Near $q = 1$.)*** *Let $l > 0$ and let numbers $a_i$ satisfy $|a_i| \leq M l^2$. If $2Ml < c$, then $c\,l\,n_i + a_i$ is ordered by $n_i$ first and $a_i$ second.*

The price is an input. Rescaling the [braiding Dirac operator](#prop:braiding-dirac-twist-defect) by $t$ puts one factor $t$ on each crossing, and item 3 singles out $t = q$ only among prices with the stated property.
