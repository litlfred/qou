For clause (1), expanding $(1 - s)(1 - \varepsilon) = 1 - s - \varepsilon + s\varepsilon = 1 - F(s, \varepsilon)$ and $F(s, \varepsilon) - s = \varepsilon - s\varepsilon = \varepsilon(1 - s)$ establishes the complement and increment factorizations in $R$, with $F(0, 0) = 0$ and $F(0, \varepsilon) = \varepsilon$ immediate by substitution. If $(1 - \varepsilon) q_1 = 1$, rearranging $q_1 - q_1 \varepsilon = 1$ yields $q_1 - 1 = q_1 \varepsilon$; in an integral domain, $(1 - \varepsilon) q_1 = 1$ forces $q_1 \neq 0$, so $\varepsilon \neq 0$ implies $q_1 - 1 = q_1 \varepsilon \neq 0$. Induction on $n \in \mathbb{N}$ gives $1 - s_0 = 1$ and $1 - s_{m+1} = 1 - F(s_m, \varepsilon_m) = (1 - s_m)(1 - \varepsilon_m) = \prod_{k=0}^m (1 - \varepsilon_k)$.

For clause (2), $B_2(q)^{-1} = \begin{pmatrix} 1 & 0 \\ 1 & -q^{-1} \end{pmatrix}$ satisfies $B_2(q) B_2(q)^{-1} = I_2$ because $q \cdot q^{-1} = 1$, giving $V(q, q^{-1}) = \begin{pmatrix} 1 - q & -q^{-1} \\ 1 & -q^{-1} \end{pmatrix}$ with $\det V(q, q^{-1}) = -(1 - q) q^{-1} + q^{-1} = q \cdot q^{-1} = 1$ and $\operatorname{tr} V(q, q^{-1}) = 1 - (q + q^{-1}) = Q_{\mathrm{bulk}}(q, q^{-1}) - 1$, where $2 - (q + q^{-1}) + q(1 - q^{-1})^2 = (q^{-1} - 2)(q \cdot q^{-1} - 1) = 0$. By the $2 \times 2$ Cayley--Hamilton relation $V^2 = \tau V - I_2$ with $\tau := Q_{\mathrm{bulk}} - 1$,

$$
  V^3 - I_2 \;=\; (\tau V - I_2)V - I_2 \;=\; \tau(\tau V - I_2) - V - I_2 \;=\; (\tau^2 - 1)V - (\tau + 1)I_2.
$$

Substituting $\tau + 1 = Q_{\mathrm{bulk}}$ and $\tau^2 - 1 = (Q_{\mathrm{bulk}} - 1)^2 - 1 = Q_{\mathrm{bulk}}(Q_{\mathrm{bulk}} - 2)$ yields $V^3 - I_2 = Q_{\mathrm{bulk}}\bigl((Q_{\mathrm{bulk}} - 2)V - I_2\bigr)$. Since $V_{1, 0} = 1$ and $(I_2)_{1, 0} = 0$, evaluating the $(1, 0)$ entry gives

$$
  \bigl(V(q, q^{-1})^3 - I_2\bigr)_{1, 0} \;=\; Q_{\mathrm{bulk}}(Q_{\mathrm{bulk}} - 2) \;=\; \bigl(-q(1 - q^{-1})^2\bigr)\bigl(-(q + q^{-1})\bigr) \;=\; (1 - q^{-1})^2(q^2 + q \cdot q^{-1}) \;=\; (1 - q^{-1})^2(q^2 + 1).
$$

Over an integral domain with $q^2 + 1 \neq 0$, $V(q, q^{-1})^3 = I_2$ forces $(1 - q^{-1})^2(q^2 + 1) = 0$, hence $1 - q^{-1} = 0$, and multiplying $q^{-1} = 1$ by $q$ via $q \cdot q^{-1} = 1$ yields $q = 1$. Conversely, $q = 1$ forces $q^{-1} = 1 \cdot q^{-1} = q \cdot q^{-1} = 1$, so $Q_{\mathrm{bulk}}(1, 1) = 0$ and $V(1, 1)^3 - I_2 = 0$.

For clause (3), $(\omega - (q - 1)u)(\omega + (q - 1)u) = \omega^2 - (q - 1)^2 u^2$ is a polynomial identity in $R$, and $q - 1 = q - q \cdot q^{-1} = q(1 - q^{-1})$ gives $\mathcal{C}_q(\omega, u) = \omega^2 - (q(1 - q^{-1}))^2 u^2$, collapsing to $\omega^2$ at $q = 1$. When $(1 - \varepsilon) q_1 = 1$, $q_1 - 1 = q_1 \varepsilon$ implies $(\omega + (q_1 - 1)u) - (\omega - (q_1 - 1)u) = 2(q_1 - 1)u = 2 q_1 \varepsilon u$, so the two linear branches are distinct whenever $2 q_1 \varepsilon u \neq 0$.

For clause (4), in a strictly ordered commutative ring $L$, $s < 1$ and $\varepsilon > 0$ imply $F(s, \varepsilon) - s = \varepsilon(1 - s) > 0$, whence $0 \le s < F(s, \varepsilon)$, while $s < 1$ and $\varepsilon < 1$ imply $1 - F(s, \varepsilon) = (1 - s)(1 - \varepsilon) > 0$, whence $F(s, \varepsilon) < 1$. Because $q^2 \ge 0$ implies $q^2 + 1 > 0$, the equivalence $V(q, q^{-1})^3 = I_2 \iff q = 1$ holds unconditionally in $L$. Expanding $\bigl(1 - (q + q^{-1})\bigr)^2 - 4 = (q + q^{-1} + 1)(q + q^{-1} - 3)$, the inequalities $2 < q + q^{-1} < 3$ force $q + q^{-1} + 1 > 3 > 0$ and $q + q^{-1} - 3 < 0$, so $(\operatorname{tr} V(q, q^{-1}))^2 - 4 < 0$; moreover $V(q, q^{-1})^3 \neq I_2$ because $q = 1$ would force $q^{-1} = 1$ and $q + q^{-1} = 2$, contradicting $2 < q + q^{-1}$.
