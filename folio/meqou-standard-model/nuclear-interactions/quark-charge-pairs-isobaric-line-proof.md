*(a)* For any finite family of charges, $\sum_{a \ne b} Q_aQ_b = (\sum_a Q_a)^2 - \sum_a Q_a^2$. Let $c_i$ be the sum of the charges in the triple $i$. Then
$$
  \Bigl(\sum_i c_i\Bigr)^2 - \sum_a Q_a^2
  = \Bigl[\Bigl(\sum_i c_i\Bigr)^2 - \sum_i c_i^2\Bigr] + \sum_i \Bigl[c_i^2 - \sum_{a \in i} Q_a^2\Bigr] .
$$
The first bracket is the sum over ordered pairs from different triples, and the second is the sum over ordered pairs in one triple. A proton triple has $c_i = 1$ and $\sum Q_a^2 = \tfrac49 + \tfrac49 + \tfrac19 = 1$. A neutron triple has $c_i = 0$ and $\sum Q_a^2 = \tfrac49 + \tfrac19 + \tfrac19 = \tfrac23$. So the first bracket is $Z^2 - Z$ and the second sum is $-\tfrac23N$. Each unordered pair is counted twice, and the claim follows after division by $2$.

*(b)* Here $Z = \tfrac12A + T_z$, so
$$
  Z(Z-1) = \tfrac14A^2 + AT_z + T_z^2 - \tfrac12A - T_z = \tfrac14A(A-2) + (A-1)T_z + T_z^2 .
$$

*(c)* Put $T_z = k - \tfrac d2$ with $k = 0, \dots, d$. Since $\sum k = \tfrac12d(d+1)$, the first sum is $\tfrac12d(d+1) - \tfrac d2(d+1) = 0$. Since $\sum k^2 = \tfrac16d(d+1)(2d+1)$,
$$
  \sum_{k=0}^{d}\Bigl(k - \frac d2\Bigr)^2 = \frac{d(d+1)(2d+1)}{6} - \frac{d^2(d+1)}{2} + \frac{d^2(d+1)}{4} = \frac{d(d+1)(d+2)}{12} ,
$$
and this is $(d+1)\cdot\tfrac13\cdot\tfrac d2\bigl(\tfrac d2+1\bigr)$. $\square$
