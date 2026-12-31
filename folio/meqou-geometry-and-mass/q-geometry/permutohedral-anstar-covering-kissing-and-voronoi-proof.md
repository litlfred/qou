Direct integer evaluation of $K(A_d^*)$, $K(A_d)$, and $F(A_d^*) = 2^{d+1} - 2$ establishes all entries of the $d = 1, \dots, 8$ table together with the cleared integer products $24 \cdot 1 = 24$, $54 \cdot 5 = 270$, $128 \cdot 19 = 2432$, $1875 \cdot 389 = 729375$, and the eight-dimensional chain $18 < 72 < 240$. For any $m_{\mathbb{N}} \ge 3$, $2(m_{\mathbb{N}} + 1) < m_{\mathbb{N}}(m_{\mathbb{N}} + 1)$ follows immediately from $2 < m_{\mathbb{N}}$.

The deep-hole sum-of-squares identity is proved by induction on $n_{\mathbb{N}} \in \mathbb{N}$ in $\mathbb{Z}$. The base case $n_{\mathbb{N}} = 0$ vanishes on both sides. In the inductive step $m \mapsto m + 1$, an inner induction establishes the centered linear sum $\sum_{k=0}^{m} (2k - m) = 0$; splitting off the $k = m + 1$ term and expanding $(2k - (m + 1))^2 = (2k - m)^2 - 2(2k - m) + 1$ yields

$$
\sum_{k=0}^{m+1} \bigl(2k - (m + 1)\bigr)^2 = \sum_{k=0}^{m} (2k - m)^2 + (m + 1) + (m + 1)^2,
$$

and multiplying by $3$ advances $m(m + 1)(m + 2)$ to $(m + 1)(m + 2)(m + 3)$.

In any strict linearly ordered :refterm[commutative ring]{#commutative-ring} $R$ (the base :refterm[ring]{#ring}), subtracting $(n + 2)$ times $4(n + 1) R_{\mathrm{pack}}^2 = n$ from $12(n + 1) R_{\mathrm{cov}}^2 = n(n + 2)$ gives $4(n + 1)(3 R_{\mathrm{cov}}^2 - (n + 2) R_{\mathrm{pack}}^2) = 0$; since $0 < n$ forces $0 < 4(n + 1)$, the second factor vanishes, giving $3 R_{\mathrm{cov}}^2 = (n + 2) R_{\mathrm{pack}}^2$. Substituting $n = 1$ yields $R_{\mathrm{cov}}^2 = R_{\mathrm{pack}}^2$, substituting $n = 4$ yields $R_{\mathrm{cov}}^2 = 2 R_{\mathrm{pack}}^2$, and $1 < n$ gives $n + 2 < 3n$. Finally, eliminating $\pi_{\mathrm{sq}}$ between $4 \theta_{D_4} = \pi_{\mathrm{sq}}$ and $5 s_5 \theta_{A_4^*} = 2 \pi_{\mathrm{sq}}$ yields $8 \theta_{D_4} = 5 s_5 \theta_{A_4^*}$; squaring and substituting $s_5^2 = 5$ produces $64 \theta_{D_4}^2 = 125 \theta_{A_4^*}^2$, which together with $0 < s_5$ and $0 < \theta_{A_4^*}$ forces $\theta_{A_4^*} < \theta_{D_4}$.
