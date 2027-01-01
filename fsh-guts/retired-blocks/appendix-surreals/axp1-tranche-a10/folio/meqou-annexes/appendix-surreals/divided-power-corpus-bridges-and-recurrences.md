*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the divided-power recurrence and cluster-cumulant bridge theorem](#meqou-geometry-and-mass:thm:dp-cluster-and-recurrence-bridges); this annex entry preserves the original cross-reference target and annex context.

Let $A$ be a commutative ring with a divided-power structure $\gamma$ on an ideal $I$, let $a \in I$, and write $F_b = \sum_{n \ge 0} b_n\, \gamma_n(a)\, X^n \in A[[X]]$.

1. *(Involution carrier, factorial strip, and $q$-Gaussian skeleton.) Let $I(0) = I(1) = 1$ and $I(n+2) = I(n+1) + (n+1)\, I(n)$ be the involution count of $S_n$. For any sequence $(f_n)_{n \ge 0}$ in $A$ satisfying $f_{n+2} = f_{n+1} + (n+1)\, f_n$, the divided-power carrier $b_n(a) = f_n\, \gamma_n(a)$ satisfies the depth-$2$ recurrence and period--carrier strip*

$$
  (n + 2)\, b_{n+2}(a) \;=\; a\, b_{n+1}(a) + a^2\, b_n(a),
  \qquad
  m!\, (m + 1)\, b_{m+1}(a) \;=\; f_{m+1}\, a^{m+1}.
$$

*At $q = 1$, the binding $q$-Gaussian log-coefficients satisfy $2\, L_2^{\mathrm{num}}(1) = L_2^{\mathrm{den}}(1)$ and $L_3^{\mathrm{num}}(1) = L_4^{\mathrm{num}}(1) = L_5^{\mathrm{num}}(1) = 0$, so the classical divided-power exponent $K_{\mathrm{Gauss}}(a) = \gamma_1(a)\, X + \gamma_2(a)\, X^2$ requires no division by $2$ and satisfies $K_{\mathrm{Gauss}}'(a) = a + a^2 X$ and $F_I' = K_{\mathrm{Gauss}}'(a)\, F_I$. Over a $\mathbb{Q}$-algebra, where $\gamma_n(a) = a^n/n!$, this is*

$$
  \sum_{n \ge 0} I(n)\, \frac{(aX)^n}{n!} \;=\; \exp\!\Bigl(aX + \frac{(aX)^2}{2}\Bigr).
$$

2. *(Mayer--Ursell and GPMT cluster cumulants.) Let $(Z_K)_{K \ge 0}$ be defined from $(\mu_m)_{m \ge 0}$ in $A$ by $Z_0 = 1$ and $Z_{K+1} = \sum_{m=0}^K \binom{K}{m}\, \mu_{m+1}\, Z_{K-m}$. Then $F_Z' = F_\mu'\, F_Z$. When $\mu_1 = \mu_2 = 0$, $Z_1 = Z_2 = 0$, $Z_K = \mu_K$ for $3 \le K \le 5$, and*

$$
  Z_6 \;=\; \mu_6 + 10\, \mu_3^2, \qquad
  Z_7 \;=\; \mu_7 + 35\, \mu_3 \mu_4, \qquad
  Z_8 \;=\; \mu_8 + 56\, \mu_3 \mu_5 + 35\, \mu_4^2 .
$$

*Over a $\mathbb{Q}$-algebra with $\mu_0 = 0$, this is $1 + \sum_{K \ge 1} Z_K\, (aX)^K/K! = \exp\bigl(\sum_{m \ge 3} \mu_m\, (aX)^m/m!\bigr)$.*

3. *(Torsion-unit saddle cumulants and localisation.) For the figure-eight rational loop cumulants $z_k$ ($1 \le k \le 9$) in the torsion unit $u = 2\pi/(3\sqrt{3})$, every reduced denominator of $24^k z_k$ and of the unlogged moment sequence $M_n$ ($0 \le n \le 9$) divides $1925 = 5^2 \cdot 7 \cdot 11$, which is coprime to $6$. Over any commutative ring $A$ in which $5, 7, 11$ are units and $v \in I$, the truncated cumulant sequence $\kappa_k = k!\, 24^k z_k$ ($1 \le k \le 9$) defines $F_M' = F_\kappa'\, F_M$ in $A[[X]]$; over $\mathbb{Q}$, this is $\exp\bigl(\sum_{k=1}^9 z_k (24 v X)^k\bigr) = \sum_{n \ge 0} M_n\, (vX)^n/n!$.*

4. *(Cleared Habiro heat-kernel jets.) Write $(q; q)_n = \prod_{k=1}^n (1 - q^k)$ in $A$. For any $q \in A$ and $\alpha \in I$, $\exp_\gamma(\alpha X)' = \alpha\, \exp_\gamma(\alpha X)$ and the $2$- and $12$-cleared Habiro partial sums satisfy*

$$
  \bigl(2 + 2\alpha\,(q; q)_1 + \gamma_2(\alpha)\,(q; q)_2\bigr) - 2\,\bigl(1 + \alpha(1 - q) + \gamma_2(\alpha)(1 - q)^2\bigr)
  \;=\; -\gamma_2(\alpha)\,(1 - q)^3
$$

*and*

$$
  \bigl(12 + 12\alpha\,(q; q)_1 + 6\gamma_2(\alpha)\,(q; q)_2 + (2\gamma_3(\alpha) + \gamma_2(\alpha))\,(q; q)_3\bigr) \;-\;
  12\sum_{m=0}^3 \gamma_m(\alpha)\,(1 - q)^m
  \;=\; (1 - q)^4\,(2\gamma_3(\alpha) + \gamma_2(\alpha))\bigl(-9 + 5(1 - q) - (1 - q)^2\bigr),
$$

*recovering over $\mathbb{Q}$ the exponential heat-kernel jet $\exp(\alpha(1 - q)) = \sum_{m \ge 0} \frac{\alpha^m}{m!}(1 - q)^m$ modulo $(1 - q)^3$ and $(1 - q)^4$.*
