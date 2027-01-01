*Item 1.* Transposition invariance on $\{1, \dots, 5\}$ equates every diagonal coefficient $c_{ii} = c_{00}$ and every off-diagonal coefficient $c_{ij} = c_{01}$ ($i \neq j$), rewriting $Q_c(x) = (c_{00} - c_{01})\sum_{i=1}^5 x_i^2 + c_{01}(\sum_{i=1}^5 x_i)^2$, whose second term vanishes identically on $W_4$. Under $k \mapsto -k$, $P_3(-k) = -P_3(k)$, so parity invariance forces $2 c_3 P_3(k) = 0$; evaluating on $k_{\mathrm{test}} = (2, -1, -1, 0, 0) \in W_4$ gives $P_3(k_{\mathrm{test}}) = 6 > 0$, forcing $c_3 = 0$ over any strict linearly ordered ring. Expanding $(k_i - k_j)^2$ and $(k_i - k_j)^4$ over $1 \le i < j \le 5$ and substituting $\sum_{i \neq j} k_i k_j = -\sum_{i=1}^5 k_i^2$ and $\sum_{i \neq j} k_i^3 k_j = -\sum_{i=1}^5 k_i^4$ on $W_4$ yields the quadratic and quartic $A_4$ root moments.

*Item 2.* Multiplying out $(z - q)(z - q^{-1}) = z^2 - (q + q^{-1})z + q\,q^{-1}$ using $q\,q^{-1} = 1$ and $q + q^{-1} = 2 + (q - 1)^2 q^{-1} = 2 + m_{\mathrm{lat}}^2$ proves the transfer factorization. On $\mathcal{G}(n_1, n_2, n_3, n_4) = G(n_1)$, the three transverse second differences vanish term-by-term. For $n \ge 1$, $|n - 1| = n - 1$ and $|n + 1| = n + 1$, so

$$
  (2 + m_{\mathrm{lat}}^2)\,G_0 q^{-n} - G_0 q^{-(n+1)} - G_0 q^{-(n-1)}
  \;=\;
  G_0 q^{-n}\bigl((q + q^{-1}) - q^{-1} - q\bigr)
  \;=\;
  0,
$$

and by evenness $G_{-n} = G_n$ the same identity holds for $n \le -1$. At $n = 0$, $(2 + m_{\mathrm{lat}}^2)G_0 - 2 G_0 q^{-1} = (q + q^{-1} - 2 q^{-1})G_0 = (q - q^{-1})G_0$. Finally, when $q > 1$ and $G_0 > 0$, induction proves $q^n \ge 1 + n(q - 1)$, so any homogeneous solution $A q^n + B q^{-n}$ with $A > 0$ and $B \ge 0$ grows at least linearly in $n$, while $G_n = G_0 q^{-n}$ satisfies $G_n = q\,G_{n+1}$ at every step $n \in \mathbb{N}$.
