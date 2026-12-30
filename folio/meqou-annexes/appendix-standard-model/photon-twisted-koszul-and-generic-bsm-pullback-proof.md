The four assertions reduce gauge-twisted Koszul operators and multi-generation decay sums to symmetric :refterm[polynomial]{#polynomial} and commutator completions over a :refterm[commutative ring]{#commutative-ring} and associative :refterm[algebra]{#algebra}: expanding $(1 - p g)(1 - p g^{-1})$ converts any unit pair into $(1 + p^2) - p(g + g^{-1})$, right-multiplying by an inverse isolates $[a, b]$ as the sole obstruction to adjoint invariance, linear elimination across upper and lower spinor components orders scalar, axial, and vector charges, and completing the square in $2(r_W + 1) s_W - r_W$ pins the global $Z$-width minimum over any strict linearly ordered commutative :refterm[ring]{#ring}.

For Item 1, expanding $(1 - p \cdot g)(1 - p \cdot g')$ when $g g' = 1$ gives $(1 + p^2)\cdot 1 - p \cdot (g + g')$. At $g = g' = 1$, this equals $(1 - 2 p + p^2)\cdot 1 = (1 - p)^2 \cdot 1$. When $1 + V_\gamma + V_\gamma^{-1} + h^2 \cdot 1 = 0$, one has $V_\gamma + V_\gamma^{-1} = -(1 + h^2)\cdot 1$, so

$$
  K_\gamma(p; V_\gamma, V_\gamma^{-1})
  \;=\; \bigl((1 + p^2) + p(1 + h^2)\bigr)\cdot 1
  \;=\; \bigl((1 - p)^2 + (3 + h^2) p\bigr)\cdot 1,
$$

and subtracting $K_\gamma(p; 1, 1) = (1 - p)^2 \cdot 1$ leaves $(3 + h^2) p \cdot 1$. Because $V_\gamma V_\gamma^{-1} = V_\gamma^{-1} V_\gamma = 1$, $\mathrm{Ad}(V_\gamma, V_\gamma^{-1}; V_\gamma) = V_\gamma$ and $\mathrm{Ad}(V_\gamma^{-1}, V_\gamma; V_\gamma) = V_\gamma$, whence $L_{\mathrm{Ad}}(V_\gamma, V_\gamma^{-1}; V_\gamma) = 2 V_\gamma - 2 V_\gamma = 0$ and $K_{\mathrm{Ad}}(p; V_\gamma, V_\gamma^{-1}; V_\gamma) = (1 + p^2 - 2 p)\cdot V_\gamma = (1 - p)^2 \cdot V_\gamma$. Likewise $1 + V_\gamma + V_\gamma^{-1} = -h^2 \cdot 1$ squares to $h^4 \cdot 1$. For $a^{-1} a = a a^{-1} = 1$, writing $b = b a a^{-1}$ gives $a b a^{-1} - b = (a b - b a) a^{-1}$; multiplying on the right by $a$ shows $(a b - b a) a^{-1} = 0 \iff a b - b a = 0 \iff a b = b a$.

For Item 2, direct ring expansion gives $(1 + p^2) - p(2 - Q^2 h^2) = (1 - p)^2 + Q^2 h^2 p = K_{\mathrm{ch}}(p, h, Q)$, $(-Q)^2 = Q^2$, $K_{\mathrm{ch}}(p, h, 0) = (1 - p)^2$, $K_{\mathrm{ch}}(p, h, Q_1) - K_{\mathrm{ch}}(p, h, Q_2) = (Q_1^2 - Q_2^2) h^2 p$, and $K_{\mathrm{ch}}(p, h, 1) - K_{\mathrm{ch}}(p, h, 0) = h^2 p$. Subtracting $2 r_W Q_d = -(r_W - 1)$ from $2 r_W Q_u = r_W + 1$ yields $2 r_W(Q_u - Q_d) = 2 r_W$, while squaring both relations gives $4 r_W^2 Q_u^2 = (r_W + 1)^2$ and $4 r_W^2 Q_d^2 = (r_W - 1)^2$; their difference is $4 r_W^2(Q_u^2 - Q_d^2) = 4 r_W$, and their sum $4 r_W^2(Q_u^2 + Q_d^2) = 2 r_W^2 + 2$ yields

$$
  4 r_W^2\bigl(r_W(Q_u^2 + Q_d^2) + 1\bigr)
  \;=\; r_W(2 r_W^2 + 2) + 4 r_W^2
  \;=\; 2 r_W(r_W + 1)^2,
$$

which multiplies by $N_{\mathrm{gen}} h^2 p$ to give the trace identity. Over a strict linearly ordered commutative ring with $0 < p$, $h \neq 0$, and $Q_2^2 < Q_1^2$, positivity $0 < h^2$ gives $0 < 3 + h^2$, hence $0 < (3 + h^2) p$, and $0 < (Q_1^2 - Q_2^2) h^2 p = K_{\mathrm{ch}}(p, h, Q_1) - K_{\mathrm{ch}}(p, h, Q_2)$.

For Item 3, substituting $P_U = Q_V - P_L$ into $a_0 Q_A = a_0 P_U - b_0 P_L$ gives $a_0 Q_A + (a_0 + b_0) P_L = a_0 Q_V$; since $Q_V - Q_S = 2 P_L$, multiplying by $a_0 + b_0$ gives $(a_0 + b_0)(Q_V - Q_S) = 2(a_0 + b_0) P_L = 2 a_0(Q_V - Q_A)$, and subtracting $a_0 Q_A$ from $a_0 Q_T$ yields $a_0(Q_T - Q_A) = 2 b_0 P_L$. Under $0 < b_0 < a_0$ and $0 < P_L$, one has $a_0(Q_A - Q_S) = (a_0 - b_0) P_L > 0$ and $a_0(Q_V - Q_A) = (a_0 + b_0) P_L > 0$, so canceling $0 < a_0$ yields $Q_S < Q_A < Q_V$. For $0 < E < 1$ and $0 < m_{\mathrm{bare}}$, both $1 + E > 0$ and $1 - E > 0$, so $(1 + E) m_{\mathrm{even}} = m_{\mathrm{bare}} = (1 - E) m_{\mathrm{odd}}$ forces $0 < m_{\mathrm{even}}$, $0 < m_{\mathrm{odd}}$, $m_{\mathrm{bare}} - m_{\mathrm{even}} = E m_{\mathrm{even}} > 0$, $m_{\mathrm{odd}} - m_{\mathrm{bare}} = E m_{\mathrm{odd}} > 0$, and $(1 + E)(1 - E)(m_{\mathrm{odd}} - m_{\mathrm{even}}) = (1 + E) m_{\mathrm{bare}} - (1 - E) m_{\mathrm{bare}} = 2 E m_{\mathrm{bare}}$.

For Item 4, expanding $(2 N_{\mathrm{gen}} - k_{\mathrm{top}})(2(r_W + 1) s_W - r_W)^2 + r_W(2 N_{\mathrm{gen}}(r_W + 2) - k_{\mathrm{top}} r_W)$ reproduces $W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W)$ term by term. When $0 < 2 N_{\mathrm{gen}} - k_{\mathrm{top}}$ and $2(r_W + 1) s_W \neq r_W$, the squared deviation $(2(r_W + 1) s_W - r_W)^2$ is strictly positive, establishing the strict lower bound, while incrementing $N_{\mathrm{gen}} \mapsto N_{\mathrm{gen}} + 1$ adds $2(2(r_W + 1) s_W - r_W)^2 + 2 r_W(r_W + 2) > 0$ whenever $0 < r_W$. Direct ring arithmetic gives $K_{\mathrm{ch}}(p, h, 0) - (1 - p)^2 = 0$, $0 \cdot r_W(r_W + 1) = 0 = 2 d_{\mathrm{cov}} \cdot 0 \cdot r_W$, and $2(2 d_{\mathrm{cov}} - 1)(2 d_{\mathrm{cov}}) = 2 d_{\mathrm{cov}} \cdot 2(2 d_{\mathrm{cov}} - 1)$.
