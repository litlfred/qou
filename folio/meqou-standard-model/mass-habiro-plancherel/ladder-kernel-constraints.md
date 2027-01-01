> *General Volume 0 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-foundations:prop:formal-q-exponential-ladder-mode-obstructions](#meqou-foundations:prop:formal-q-exponential-ladder-mode-obstructions); here we record its Standard Model reading.

Let $R \neq 0$ be a commutative ring, let $q \in R$ and $(1-q)(1-q^2)$ be units, and let $(c_k)_{k \ge 0}$ be a sequence in $R$ with
$$
c_0 = 1, \qquad c_1 = 0, \qquad c_2 = -1 .
$$
These are the first Taylor coefficients of a ladder $\prod_{k \ge 2}(1 + c_k\,\xi^k)$ with $c_2 = -1$; the Taylor coefficient of order $k$ is the ladder coefficient $c_k$ for $2 \le k \le 4$. Write $N_k = (q;q)_k\,c_k$. The series $\sum_k c_k \xi^k$ is a sum of $q$-exponentials with the rates $r_\lambda$ exactly when $N_k = \sum_\lambda d_\lambda r_\lambda^k$ for all $k$.

1. *(One mode.)* There are no $d, r \in R$ with $N_k = d\,r^k$ for all $k$.
2. *(Two modes.)* If $N_k = d_1 r_1^k + d_2 r_2^k$ for all $k$, then
$$
r_1 r_2 = (1-q)(1-q^2), \qquad r_1 + r_2 = -(1-q^3)\,c_3,
$$
$$
(1-q^3)(1-q^4)\,c_4 = (1-q)(1-q^2) - (1-q^3)^2\,c_3^2 .
$$
3. *(Parity.)* In item 2, let $q^3 \neq 1$, and let $R \to R$, $x \mapsto \bar x$, be a ring homomorphism with $\bar q = q^{-1}$. Then $\bar r_1 = -r_1$ and $\bar r_2 = -r_2$ do not both hold.
4. *($q$-Bessel functions.)* Let $a, x \in R$ be such that $(1-q^2)(1-aq)$ is a unit. Then the $c_k$ do not satisfy the recursion $c_{k+1}(1-q^{k+1})(1-aq^k) = -q^k x\,c_k$ of the Hahn–Exton $q$-Bessel coefficients in the variable $x\xi$.

**Application to the [ladder conjecture](#conj:q-beta-c-k-recursion-from-habiro-q-difference).** Let $v$ be a square root of $q$ with $\bar v = v^{-1}$. The rates $r_\lambda = (q-1)\mu_\lambda$ with $\mu_\lambda = v^{-1}\sum_{\square \in \lambda}(q^{c(\square)} - q^{-c(\square)})^2$, where $c(\square)$ is the content of a box, satisfy $\bar r_\lambda = -r_\lambda$, because $(q-1)v^{-1} = v - v^{-1}$. Also, conjugate partitions have the same rate. So the partitions of $2$ give one rate and those of $3$ give two. By items 1 and 3 the trace over the irreducible modules of $H_2(q)$ or of $H_3(q)$, taken in the variable $\xi = t$, is not the ladder.
