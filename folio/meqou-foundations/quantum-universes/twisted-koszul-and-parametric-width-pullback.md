*Twisting the two-letter Koszul Euler combination by an invertible algebra generator separates abelian self-neutrality from $h^2$ and $h^4$ weight shifts and from non-abelian commutator defects on the [gauge action groupoid](#def:gauge-action-groupoid), while ordering two-component exact sequences and completing the parametric split-rank quadratic over every commutative ring, associative algebra, and strictly ordered commutative ring:*

1. (*Associative-algebra unit-twisted Koszul gap, abelian self-neutrality, $h^4$ square, and commutator criterion.*) *Let $R$ be a commutative ring, let $A$ be an associative $R$-algebra, and for $p \in R$ and $g, g', x \in A$ define $K(p; g, g') := (1 - p \cdot g)(1 - p \cdot g')$, $\mathrm{Ad}(g, g'; x) := g x g'$, $L_{\mathrm{Ad}}(g, g'; x) := 2 \cdot x - (\mathrm{Ad}(g, g'; x) + \mathrm{Ad}(g', g; x))$, and $K_{\mathrm{Ad}}(p; g, g'; x) := (1 + p^2) \cdot x - p \cdot (\mathrm{Ad}(g, g'; x) + \mathrm{Ad}(g', g; x))$ \cite{yang-mills1954}. Let $p, h \in R$ and units $V, V^{-1}, a, a^{-1} \in A$ and $b \in A$ satisfy $V^{-1} V = 1$, $V V^{-1} = 1$, $1 + V + V^{-1} + h^2 \cdot 1 = 0$, $a^{-1} a = 1$, and $a a^{-1} = 1$. Then $K(p; 1, 1) = (1 - p)^2 \cdot 1$,*
   $$
     K(p; V, V^{-1}) \;=\; \bigl((1 - p)^2 + (3 + h^2) p\bigr) \cdot 1,
     \qquad
     K(p; V, V^{-1}) - K(p; 1, 1) \;=\; (3 + h^2) p \cdot 1,
   $$
   *while $L_{\mathrm{Ad}}(V, V^{-1}; V) = 0$, $K_{\mathrm{Ad}}(p; V, V^{-1}; V) = (1 - p)^2 \cdot V$, $(1 + V + V^{-1})^2 = h^4 \cdot 1$, and*
   $$
     \mathrm{Ad}(a, a^{-1}; b) - b \;=\; (a b - b a) a^{-1},
     \qquad
     \mathrm{Ad}(a, a^{-1}; b) = b \;\Longleftrightarrow\; a b = b a.
   $$

2. (*Weight-covariant strand laws, $1/r_W$ doublet splitting, rank-independent unit shift, trace sum rule, and strict ordering.*) *Let $R$ be a commutative ring, and for $p, h, Q \in R$ set $K_{\mathrm{ch}}(p, h, Q) := (1 - p)^2 + Q^2 h^2 p$ at [writhe-character](#def:writhe-character) weight $Q$. Let $Q_1, Q_2, r_W, N_{\mathrm{gen}} \in R$, and let split-rank doublet weights $Q_+, Q_- \in R$ satisfy $2 r_W Q_+ = r_W + 1$ and $2 r_W Q_- = -(r_W - 1)$. Then $(1 + p^2) - p(2 - Q^2 h^2) = K_{\mathrm{ch}}(p, h, Q)$, $K_{\mathrm{ch}}(p, h, -Q) = K_{\mathrm{ch}}(p, h, Q)$, $K_{\mathrm{ch}}(p, h, 0) = (1 - p)^2$, $K_{\mathrm{ch}}(p, h, Q_1) - K_{\mathrm{ch}}(p, h, Q_2) = (Q_1^2 - Q_2^2) h^2 p$, $2 r_W(Q_+ - Q_-) = 2 r_W$, $4 r_W^2(Q_+^2 - Q_-^2) = 4 r_W$, $K_{\mathrm{ch}}(p, h, 1) - K_{\mathrm{ch}}(p, h, 0) = h^2 p$, and*
   $$
     4 r_W^2\bigl(N_{\mathrm{gen}}(r_W(Q_+^2 + Q_-^2) + 1) h^2 p\bigr)
     \;=\;
     2 r_W\bigl(N_{\mathrm{gen}}(r_W + 1)^2 h^2 p\bigr).
   $$
   *Moreover, if $R$ is a strictly ordered commutative ring with $0 < p$, $h \neq 0$, and $Q_2^2 < Q_1^2$, then $0 < (3 + h^2) p$ and $K_{\mathrm{ch}}(p, h, Q_2) < K_{\mathrm{ch}}(p, h, Q_1)$.*

3. (*Two-component exact-sequence identities, strict weight hierarchy, and homological parity screening.*) *Let $R$ be a commutative ring, and let $a_0, b_0, P_U, P_L, Q_V, Q_S, Q_A, Q_T \in R$ satisfy $Q_V = P_U + P_L$, $Q_S = P_U - P_L$, $a_0 Q_A = a_0 P_U - b_0 P_L$, and $a_0 Q_T = a_0 P_U + b_0 P_L$. Then*
   $$
     a_0 Q_A + (a_0 + b_0) P_L \;=\; a_0 Q_V,
     \qquad
     (a_0 + b_0)(Q_V - Q_S) \;=\; 2 a_0(Q_V - Q_A),
     \qquad
     a_0(Q_T - Q_A) \;=\; 2 b_0 P_L.
   $$
   *Moreover, if $R$ is a strictly ordered commutative ring with $0 < b_0 < a_0$ and $0 < P_L$, and if $E, m_{\mathrm{bare}}, m_{\mathrm{even}}, m_{\mathrm{odd}} \in R$ satisfy $0 < E < 1$, $0 < m_{\mathrm{bare}}$, $(1 + E) m_{\mathrm{even}} = m_{\mathrm{bare}}$, and $(1 - E) m_{\mathrm{odd}} = m_{\mathrm{bare}}$, then $Q_S < Q_A < Q_V$, $0 < m_{\mathrm{even}} < m_{\mathrm{bare}} < m_{\mathrm{odd}}$, and $(1 - E^2)(m_{\mathrm{odd}} - m_{\mathrm{even}}) = 2 E m_{\mathrm{bare}}$.*

4. (*Parametric split-rank quadratic square completion, strict global minimum, multiplicity monotonicity, and zero-weight / covering offsets.*) *Let $R$ be a strictly ordered commutative ring, let $r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W, p, h, d_{\mathrm{cov}} \in R$, and define*
   $$
     W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W)
     \;:=\;
     N_{\mathrm{gen}}\bigl(4(r_W + 1)(r_W - 2 r_W s_W + 2(r_W + 1) s_W^2)\bigr)
     \;-\;
     k_{\mathrm{top}}\bigl(2 r_W^2 - 4 r_W(r_W + 1) s_W + 4(r_W + 1)^2 s_W^2\bigr).
   $$
   *Whenever $0 < 2 N_{\mathrm{gen}} - k_{\mathrm{top}}$, $2(r_W + 1) s_W \neq r_W$, and $0 < r_W$, one has*
   $$
     W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W)
     \;=\;
     (2 N_{\mathrm{gen}} - k_{\mathrm{top}})\bigl(2(r_W + 1) s_W - r_W\bigr)^2
     \;+\;
     r_W\bigl(2 N_{\mathrm{gen}}(r_W + 2) - k_{\mathrm{top}} r_W\bigr),
   $$
   *$r_W\bigl(2 N_{\mathrm{gen}}(r_W + 2) - k_{\mathrm{top}} r_W\bigr) < W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W)$, $W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W) < W_{8 r_W}(r_W, N_{\mathrm{gen}} + 1, k_{\mathrm{top}}, s_W)$, $K_{\mathrm{ch}}(p, h, 0) - (1 - p)^2 = 0$, $0 \cdot r_W(r_W + 1) = 2 d_{\mathrm{cov}} \cdot 0 \cdot r_W$, and $2(2 d_{\mathrm{cov}} - 1)\bigl((2 d_{\mathrm{cov}} - 1) + 1\bigr) = 2 d_{\mathrm{cov}} \cdot 2(2 d_{\mathrm{cov}} - 1)$.*
