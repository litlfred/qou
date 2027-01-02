*Let $R$ be a strictly ordered commutative ring, let $\lambda$ be a partition with $\ell(\lambda) \le n$, and let $S_n$ permute the variables of $\mathbb{Z}[x_1, \dots, x_n]$. For $w \in S_n$ with reduced word $s_{i_1} \cdots s_{i_k}$, set $\pi_w = \pi_{i_1} \cdots \pi_{i_k}$, where*

$$
  \pi_i f = \frac{x_i f - x_{i+1}\, s_i(f)}{x_i - x_{i+1}},
$$

*and let $D_w(\lambda) = \pi_w(x^\lambda)$ be the Demazure character. For any $q \in R$ with $q > 0$ and any scalar $y_\lambda \in R$, let $D_w(\lambda)\big|_{x_i = q^{i-1}}$ denote the principal specialisation $x_i \mapsto q^{i-1}$. Then:*

1. *The operator $\pi_w$ does not depend on the choice of reduced word for $w$.*
2. *At the longest element $w_0 \in S_n$, $D_{w_0}(\lambda)$ equals the sum of monomials $x^T$ over all semistandard Young tableaux $T$ of shape $\lambda$ with entries in $\{1, \dots, n\}$.*
3. *Under principal specialisation at $q > 0$, $D_{w_0}(\lambda)\big|_{x_i = q^{i-1}} = \sum_T q^{\sum (T(\square)-1)} > 0$.*
4. *Consequently, the cleared relation $T^{\mathrm{Dem}}(\lambda; w) \cdot D_{w_0}(\lambda) = y_\lambda \cdot D_w(\lambda)$ determines $T^{\mathrm{Dem}}(\lambda; w)$ uniquely (when the quotient exists, $T^{\mathrm{Dem}}(\lambda; w) = y_\lambda \cdot D_w(\lambda)/D_{w_0}(\lambda)$), and at the longest element it saturates to*
   $$T^{\mathrm{Dem}}(\lambda; w_0) = y_\lambda.$$
