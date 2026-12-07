*Diagonal action.* With $\sigma(x_j) = x_{j+1}$, indices taken mod $n$, and the substitution $j' = j + 1$,

$$
\sigma(w_k) = \frac{1}{\sqrt n} \sum_j \zeta^{kj} x_{j+1} = \frac{1}{\sqrt n} \sum_{j'} \zeta^{k(j'-1)} x_{j'} = \zeta^{-k} w_k .
$$

The transform is invertible, $x_j = n^{-1/2} \sum_k \zeta^{-kj} w_k$, because $\sum_{j} \zeta^{rj}$ equals $n$ for $r \equiv 0$ and $0$ otherwise. A monomial $w_{k_1} \cdots w_{k_r}$ is therefore multiplied by $\zeta^{-(k_1 + \cdots + k_r)}$, and it is $C_n$-invariant exactly when $k_1 + \cdots + k_r \equiv 0 \pmod n$. For degree two this pairs $w_k$ with $w_{n-k}$.

*The case $n = 5$.* Substituting the inverse transform into the power sums $p_r = \sum_j x_j^r$ and summing over $j$ keeps exactly the index tuples with sum $\equiv 0 \pmod 5$:

$$
p_1 = \sqrt5\, w_0, \qquad p_2 = \sum_{k + l \equiv 0} w_k w_l = w_0^2 + 2(w_1 w_4 + w_2 w_3), \qquad p_3 = \frac{1}{\sqrt5}\sum_{k + l + m \equiv 0} w_k w_l w_m .
$$

So $p_1 = 0$ is $w_0 = 0$, and then $p_2 = 0$ is $w_1 w_4 + w_2 w_3 = 0$. With $w_0 = 0$, the ordered triples from $\{1, 2, 3, 4\}$ with sum $5$ or $10$ are the orderings of the multisets $\{1,1,3\}$, $\{1,2,2\}$, $\{2,4,4\}$ and $\{3,3,4\}$, three orderings each. No triple of distinct indices qualifies, since their sums are $6, 7, 8, 9$. Hence $p_3 = \tfrac{3}{\sqrt5}\,(w_1^2 w_3 + w_2^2 w_1 + w_4^2 w_2 + w_3^2 w_4)$, and $p_3 = 0$ is the stated cubic. $\square$
