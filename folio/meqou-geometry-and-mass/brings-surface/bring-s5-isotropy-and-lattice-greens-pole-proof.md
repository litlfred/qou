*Item 1.* A transposition-invariant form is invariant under every permutation, since transpositions generate them. Its values at the basis vectors $e_i$ are $c_{ii}$, so $c_{ii} = c_{00}$ for all $i$. Its value at $e_i + e_j$ is $c_{ii} + c_{jj} + c_{ij} + c_{ji}$, so $c_{ij} + c_{ji} = c_{01} + c_{10}$ for $i \neq j$; because $c_{ij} = c_{ji}$, this says $2c_{ij} = 2c_{01}$. The terms $(i, j)$ and $(j, i)$ of $Q_c$ together give $2c_{ij}\,x_i x_j$, so only this doubled coefficient occurs and no division is needed. Hence $Q_c(x) = (c_{00} - c_{01})\sum_{i=1}^5 x_i^2 + c_{01}(\sum_{i=1}^5 x_i)^2$, whose second term vanishes on $W_4$. The argument is the same for any number of variables. Under $k \mapsto -k$, $P_3(-k) = -P_3(k)$, so parity invariance forces $2 c_3 P_3(k) = 0$; evaluating on $k_{\mathrm{test}} = (2, -1, -1, 0, 0) \in W_4$ gives $P_3(k_{\mathrm{test}}) = 6 > 0$, forcing $c_3 = 0$ over any strict linearly ordered ring. Expanding $(k_i - k_j)^2$ and $(k_i - k_j)^4$ over $1 \le i < j \le 5$ and substituting $\sum_{i \neq j} k_i k_j = -\sum_{i=1}^5 k_i^2$ and $\sum_{i \neq j} k_i^3 k_j = -\sum_{i=1}^5 k_i^4$ on $W_4$ yields the quadratic and quartic $A_4$ root moments.

*Item 2.* Multiplying out $(z - q)(z - q^{-1}) = z^2 - (q + q^{-1})z + q\,q^{-1}$ using $q\,q^{-1} = 1$ and $q + q^{-1} = 2 + (q - 1)^2 q^{-1} = 2 + m_{\mathrm{lat}}^2$ proves the transfer factorization. On $\mathcal{G}(n_1, n_2, n_3, n_4) = G(n_1)$, the three transverse second differences vanish term-by-term. For $n \ge 1$, $|n - 1| = n - 1$ and $|n + 1| = n + 1$, so

$$
  (2 + m_{\mathrm{lat}}^2)\,G_0 q^{-n} - G_0 q^{-(n+1)} - G_0 q^{-(n-1)}
  \;=\;
  G_0 q^{-n}\bigl((q + q^{-1}) - q^{-1} - q\bigr)
  \;=\;
  0,
$$

and by evenness $G_{-n} = G_n$ the same identity holds for $n \le -1$. At $n = 0$, $(2 + m_{\mathrm{lat}}^2)G_0 - 2 G_0 q^{-1} = (q + q^{-1} - 2 q^{-1})G_0 = (q - q^{-1})G_0$. Finally, when $q > 1$ and $G_0 > 0$, induction proves $q^n \ge 1 + n(q - 1)$, and $0 < q^{-n} \le 1$, so $|A q^n + B q^{-n}| \ge |A|\,q^n - |B|\,q^{-n} \ge |A|\,(1 + n(q - 1)) - |B|$, while $G_n = G_0 q^{-n}$ satisfies $G_n = q\,G_{n+1}$ at every step $n \in \mathbb{N}$.
