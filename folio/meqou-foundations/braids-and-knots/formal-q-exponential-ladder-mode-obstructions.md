*Let $R \neq 0$ be a commutative ring, let $q \in R^\times$ and $(1 - q)(1 - q^2)$ be units in $R$, and let $(c_k)_{k \ge 0}$ be a sequence in $R$ satisfying $c_0 = 1$, $c_1 = 0$, $c_2 = -1$. Write $N_k = (q; q)_k\,c_k = \bigl(\prod_{m=1}^{k} (1 - q^m)\bigr) c_k$. Then:*

1. *(No single mode.) There exist no $d, r \in R$ such that $N_k = d\,r^k$ for all $k \ge 0$.*
2. *(Two-mode algebraic relations.) If $N_k = d_1 r_1^k + d_2 r_2^k$ for all $k \ge 0$, then*
   $$r_1 r_2 = (1 - q)(1 - q^2), \qquad r_1 + r_2 = -(1 - q^3)\,c_3,$$
   $$(1 - q^3)(1 - q^4)\,c_4 = (1 - q)(1 - q^2) - (1 - q^3)^2\,c_3^2.$$
3. *(Bar-involution obstruction.) In item 2, if $q^3 \neq 1$ and $x \mapsto \bar x$ is a ring endomorphism of $R$ with $\bar q = q^{-1}$, then $\bar r_1 = -r_1$ and $\bar r_2 = -r_2$ cannot both hold.*
4. *(No Hahn--Exton $q$-Bessel recursion.) For any $a, x \in R$ with $(1 - q^2)(1 - aq)$ a unit, $(c_k)$ cannot satisfy the Hahn--Exton $q$-Bessel recursion $c_{k+1}(1 - q^{k+1})(1 - aq^k) = -q^k x\,c_k$.*

These values $(c_0, c_1, c_2) = (1, 0, -1)$ are the initial Taylor coefficients of a formal product ladder $\prod_{k \ge 2}(1 + c_k\,\xi^k)$ with $c_2 = -1$ (whose order-$k$ Taylor coefficient equals $c_k$ for $2 \le k \le 4$), and $\sum_k c_k \xi^k$ is a sum of $q$-exponentials with rates $r_\lambda$ exactly when $N_k = \sum_\lambda d_\lambda r_\lambda^k$ for all $k$ ([q-difference coefficient recursions](#prop:q-difference-coefficient-recursions)). In particular, if $v \in R^\times$ satisfies $v^2 = q$ and $\bar v = v^{-1}$, then the partition rates $r_\lambda = (q - 1)\mu_\lambda$ with $\mu_\lambda = v^{-1}\sum_{\square \in \lambda}(q^{c(\square)} - q^{-c(\square)})^2$ satisfy $\bar r_\lambda = -r_\lambda$ and agree on conjugate partitions, giving one rate on partitions of $2$ and two on partitions of $3$; by items 1 and 3, neither the $H_2(q)$ nor the $H_3(q)$ partition trace matches such a ladder.
