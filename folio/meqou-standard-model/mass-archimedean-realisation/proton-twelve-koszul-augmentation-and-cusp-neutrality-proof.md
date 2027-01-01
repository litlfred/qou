The four parts link additive splitting in homological algebra to :refterm[polynomial]{#meqou-annexes:polynomial} factorization in a :refterm[commutative ring]{#meqou-annexes:commutative-ring}: projecting a bulk state onto the kernel of a split cusp-boundary augmentation forces subtraction of the boundary image, applying the two-letter Koszul Euler combination to a mapping cone automatically multiplies any degree-zero cross-syzygy by $(1 - p)^2$ so the double pole cancels without remainder, non-negativity in a strict linearly ordered commutative :refterm[ring]{#meqou-annexes:ring} forces every positive-degree rank to vanish whenever a Hilbert sum is $p$-independent while factoring $r_W(r_W - 3)$ selects $r_W \in \{0, 3\}$, and linear cancellation eliminates heavy-quark and constituent masses across diquark splittings.

For Item 1, since $\varepsilon_0$ is an additive homomorphism and $\varepsilon_0(\sigma(z)) = z$ for all $z \in Z$, evaluating $\varepsilon_0$ on $p_{\mathrm{phys}}(b) = b - \sigma(\varepsilon_0(b))$ yields $\varepsilon_0(b) - \varepsilon_0(\sigma(\varepsilon_0(b))) = \varepsilon_0(b) - \varepsilon_0(b) = 0$, so $p_{\mathrm{phys}}(b) \in \ker(\varepsilon_0)$, and $(b - \sigma(\varepsilon_0(b))) + \sigma(\varepsilon_0(b)) = b$. If $b = b_0 + \sigma(z)$ with $b_0 \in \ker(\varepsilon_0)$, applying $\varepsilon_0$ gives $\varepsilon_0(b) = \varepsilon_0(b_0) + \varepsilon_0(\sigma(z)) = 0 + z = z$, whence $b_0 = b - \sigma(z) = b - \sigma(\varepsilon_0(b)) = p_{\mathrm{phys}}(b)$. Applying the additive homomorphism $m : B \to_+ E$ to $p_{\mathrm{phys}}(b) = b - \sigma(\varepsilon_0(b))$ gives $m(p_{\mathrm{phys}}(b)) = m(b) - m(\sigma(\varepsilon_0(b)))$ and $m(p_{\mathrm{phys}}(b)) + m(\sigma(\varepsilon_0(b))) = m(b)$. When every $z \in Z$ satisfies $z = 0$, $\varepsilon_0(b) = 0$ and $\sigma(0) = 0$, so $p_{\mathrm{phys}}(b) = b$ and $m(p_{\mathrm{phys}}(b)) = m(b)$. Over a strict linearly ordered commutative ring $E$, $0 < m(\sigma(z))$ gives $m(b_0) < m(b_0) + m(\sigma(z)) = m(b_0 + \sigma(z))$.

For Item 2, for any $x \in M$, additivity of $m$ and $m(s(y)) = p\,m(y)$ give

$$
  m\bigl(K_V(x)\bigr)
  \;=\; m(x) - 2\,m(s(x)) + m(s(s(x)))
  \;=\; (1 - 2 p + p^2)\,m(x)
  \;=\; (1 - p)^2 m(x).
$$

Since $Z_{VW} = N_{VW} \cdot R_e$ and $m(R_e) = m_e$, one has $m(Z_{VW}) = N_{VW} m_e$, so $m(K_V(Z_{VW})) = N_{VW}(1 - p)^2 m_e$. Applying $m$ to $K_V(B) = K_V(P) + K_V(Z_{VW})$ and using $m(K_V(B)) = m(R_{\mathrm{bar}})$ yields $(1 - p)^2 m(P) + N_{VW}(1 - p)^2 m_e = m(R_{\mathrm{bar}})$, which factors as $(1 - p)^2(m(P) + N_{VW} m_e) = m(R_{\mathrm{bar}})$. Over $R$, substituting $C_{VW} = N_0 P_V + R_{\mathrm{rem}}$ into $P_V m_B + C_{VW} m_e = m_{R,B}$ gives $P_V(m_B + N_0 m_e) = m_{R,B} - R_{\mathrm{rem}} m_e$, which equals $m_{R,B}$ if and only if $R_{\mathrm{rem}} m_e = 0$. Similarly, adding $12 \hbar^2 m_e$ to $\hbar^2 m_p = 2 v_{4_1} F_{\mathrm{Bor}} m_e - 12 \hbar^2 m_e$ gives $\hbar^2(m_p + 12 m_e) = 2(v_{4_1} F_{\mathrm{Bor}} m_e)$; substituting $v_{4_1} m_e = \hbar^2 m_\mu$ yields $\hbar^2(m_p + 12 m_e) = \hbar^2(2 F_{\mathrm{Bor}} m_\mu)$, and multiplying by $3$ with $v_{4_1} = 2 v_3$ yields $3 \hbar^2(m_p + 12 m_e) = 12 v_3 F_{\mathrm{Bor}} m_e$.

For Item 3, splitting off $i = 0$ writes $\sum_{i=0}^{d} c(i)\,p^i = c(0) + \sum_{i \neq 0} c(i)\,p^i$. Since $0 \le c(i)$ and $0 < p$ imply $0 < p^i$ and $0 \le c(i)\,p^i$ for every $i$, the sum equals $c(0)$ if and only if $\sum_{i \neq 0} c(i)\,p^i = 0$, which by non-negativity of each summand holds if and only if $c(i)\,p^i = 0$ for every $i \neq 0$; because $p^i > 0$ is nonzero, no zero factor occurs on $p^i$, leaving $c(i) = 0$ for every $i \neq 0$. Next,

$$
  r_V r_W(r_W + 1) - 4 r_V r_W \;=\; r_V r_W(r_W - 3).
$$

Because $0 < r_V$ implies $r_V \neq 0$ in a strict linearly ordered commutative ring, $r_V r_W(r_W - 3) = 0$ holds if and only if $r_W(r_W - 3) = 0$, which holds if and only if $r_W = 0$ or $r_W = 3$. Direct ring arithmetic gives $(1 - 1)\cdot 2 = 0 = 3 \cdot 0$ and $(4 - 1)\cdot 12 = 36 = 3 \cdot 12$.

For Item 4, expanding the definitions gives $m_{\{uu\}_1} - m_{[ud]_0} = (2 m_u + A_B) - (2 m_u - 3 A_B) = 4 A_B$ and $m_\Delta - m_N = (3 m_u + 3 A_B) - (3 m_u - 3 A_B) = 6 A_B$, so $3(m_{\{uu\}_1} - m_{[ud]_0}) = 12 A_B = 2(m_\Delta - m_N)$. In each intra-family difference $(m_Q + m_{D'}) - (m_Q + m_D) = m_{D'} - m_D$ ($Q \in \{b, c\}$), the heavy-quark mass $m_Q$ cancels identically, while in $(m_b + m_{[ud]_0}) - (m_c + m_{[ud]_0}) = m_b - m_c$ and $(m_b + m_u) - (m_c + m_u) = m_b - m_c$ the light spectator cancels identically. Finally,

$$
  (m_{\{ss\}_1} - m_{\{u{}s\}_1}) - (m_{\{u{}s\}_1} - m_{\{uu\}_1})
  \;=\; \bigl((2 m_s + A_B x^2) - (m_u + m_s + A_B x)\bigr) - \bigl((m_u + m_s + A_B x) - (2 m_u + A_B)\bigr)
  \;=\; A_B(1 - 2 x + x^2)
  \;=\; A_B(1 - x)^2.
$$
