*Let $R$ be a commutative ring, $q \in R^\times$ and $n \geq 1$. Let $H_n(q)$ be the Hecke algebra over $R$ with generators $\sigma_1, \dots, \sigma_{n-1}$, the braid relations and $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$.*

*(i) $H_n(q)$ is semisimple if and only if $R$ is semisimple and*

$$
  1 + q^2 + q^4 + \cdots + q^{2(k-1)} \ \text{ is a unit of } R \qquad \text{for all } 2 \leq k \leq n .
$$

*(ii) If these sums are units, then, whether or not $R$ is semisimple, the [seminormal representations](#prop:hoefsmit-seminormal-form) $\rho_\lambda$ are defined over $R$ for every partition $\lambda \vdash n$, and together they give an isomorphism $H_n(q) \cong \prod_{\lambda \vdash n} \mathrm{End}_R(V_\lambda)$, where $V_\lambda$ is the free $R$-module on the standard tableaux of shape $\lambda$.*

The element $q^2 - 1$ may be zero, a unit, or neither. If $q^{2k} - 1$ is a unit for $1 \leq k \leq n$, then the sums are units, because $q^{2k} - 1$ is $q^2 - 1$ times the $k$-th sum. For $q^2 = 1$, (ii) is Young's seminormal form of the group algebra $R[S_n]$, for $n!$ invertible in $R$. Over a field $K$, of any characteristic, the criterion says that the sums are non-zero. For $q^2 \neq 1$ the $k$-th sum is $q^{k-1}[k]_q$ with $[k]_q = (q^k - q^{-k})/(q - q^{-1})$, so the condition reads $[k]_q \neq 0$, or $q^{2k} \neq 1$, for $2 \leq k \leq n$. For $q^2 = 1$ the sum is $k$, and the condition says that the characteristic of $K$ does not divide $n!$. So $H_n(q)$ is semisimple at a root of unity $q$ with $q^2 \neq 1$ exactly when the order of $q^2$ exceeds $n$. Over a field the criterion is due to Dipper and James \cite{dipper-james1987} and, over $\mathbb{C}$, its sufficiency (semisimplicity, with $H_n(q) \cong \mathbb{C}S_n$) is Theorem 2.2 of Wenzl \cite{wenzl1988}.
