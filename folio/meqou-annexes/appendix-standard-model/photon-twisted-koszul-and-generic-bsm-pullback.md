*Twisting the two-letter Koszul Euler combination by an invertible gauge generator separates tree-level Abelian self-neutrality from charged-matter $h^2$ and $h^4$ shifts and from non-Abelian commutator defects inside the [gauge action groupoid](#meqou-foundations:def:gauge-action-groupoid), while unifying spinor axial :refterm[exact sequences]{#exact-sequence} and the parametric $Z$-boson decay-width quadratic over every :refterm[commutative ring]{#commutative-ring}, associative :refterm[algebra]{#algebra}, and strict linearly ordered commutative :refterm[ring]{#ring}:*

1. (*Associative-algebra photon-twisted Koszul gap, tree-level Abelian self-neutrality, virtual $h^4$ square, and non-Abelian commutator criterion.*) *Let $R$ be a commutative ring, let $A$ be an associative $R$-algebra, and for $p \in R$ and $g, g', x \in A$ define the twisted two-letter Koszul product $K_\gamma(p; g, g') := (1 - p \cdot g)(1 - p \cdot g')$, the adjoint conjugation $\mathrm{Ad}(g, g'; x) := g x g'$, the adjoint shift Laplacian $L_{\mathrm{Ad}}(g, g'; x) := 2 \cdot x - (\mathrm{Ad}(g, g'; x) + \mathrm{Ad}(g', g; x))$, and the adjoint-twisted Koszul operator $K_{\mathrm{Ad}}(p; g, g'; x) := (1 + p^2) \cdot x - p \cdot (\mathrm{Ad}(g, g'; x) + \mathrm{Ad}(g', g; x))$ [@yang-mills1954]. Let the letter weight and skein step $p, h \in R$, the :refterm[photon]{#photon} generator pair $V_\gamma, V_\gamma^{-1} \in A$, and gauge elements $a, a^{-1}, b \in A$ satisfy $V_\gamma^{-1} V_\gamma = 1$, $V_\gamma V_\gamma^{-1} = 1$, $1 + V_\gamma + V_\gamma^{-1} + h^2 \cdot 1 = 0$, $a^{-1} a = 1$, and $a a^{-1} = 1$. Then $K_\gamma(p; 1, 1) = (1 - p)^2 \cdot 1$,*

   $$
     K_\gamma(p; V_\gamma, V_\gamma^{-1}) \;=\; \bigl((1 - p)^2 + (3 + h^2) p\bigr) \cdot 1,
     \qquad
     K_\gamma(p; V_\gamma, V_\gamma^{-1}) - K_\gamma(p; 1, 1) \;=\; (3 + h^2) p \cdot 1,
   $$

   *while $L_{\mathrm{Ad}}(V_\gamma, V_\gamma^{-1}; V_\gamma) = 0$, $K_{\mathrm{Ad}}(p; V_\gamma, V_\gamma^{-1}; V_\gamma) = (1 - p)^2 \cdot V_\gamma$, $(1 + V_\gamma + V_\gamma^{-1})^2 = h^4 \cdot 1$, and*

   $$
     \mathrm{Ad}(a, a^{-1}; b) - b \;=\; (a b - b a) a^{-1},
     \qquad
     \mathrm{Ad}(a, a^{-1}; b) = b \;\Longleftrightarrow\; a b = b a.
   $$

2. (*Charge-covariant strand laws, universal $1/r_W$ quark splitting, $r_W$-independent meson shift, vacuum-polarization trace sum rule, and strict electromagnetic ordering.*) *Let $R$ be a commutative ring, and for $p, h, Q \in R$ write $K_{\mathrm{ch}}(p, h, Q) := (1 - p)^2 + Q^2 h^2 p$ for the charge-covariant Koszul factor at [Coulomb charge](#meqou-standard-model:def:coulomb-charge) $Q$. Let $Q_1, Q_2 \in R$ be arbitrary charges, let $r_W, N_{\mathrm{gen}} \in R$ be the colour-strand rank and generation count, and let the anomaly-free doublet :refterm[quark]{#quark} charges $Q_u, Q_d \in R$ satisfy $2 r_W Q_u = r_W + 1$ and $2 r_W Q_d = -(r_W - 1)$. Then $(1 + p^2) - p(2 - Q^2 h^2) = K_{\mathrm{ch}}(p, h, Q)$, $K_{\mathrm{ch}}(p, h, -Q) = K_{\mathrm{ch}}(p, h, Q)$, $K_{\mathrm{ch}}(p, h, 0) = (1 - p)^2$, $K_{\mathrm{ch}}(p, h, Q_1) - K_{\mathrm{ch}}(p, h, Q_2) = (Q_1^2 - Q_2^2) h^2 p$, $2 r_W(Q_u - Q_d) = 2 r_W$, $4 r_W^2(Q_u^2 - Q_d^2) = 4 r_W$, $K_{\mathrm{ch}}(p, h, 1) - K_{\mathrm{ch}}(p, h, 0) = h^2 p$, and*

   $$
     4 r_W^2\bigl(N_{\mathrm{gen}}(r_W(Q_u^2 + Q_d^2) + 1) h^2 p\bigr)
     \;=\;
     2 r_W\bigl(N_{\mathrm{gen}}(r_W + 1)^2 h^2 p\bigr).
   $$

   *Moreover, if $R$ is a strict linearly ordered commutative ring with $0 < p$, $h \neq 0$, and $Q_2^2 < Q_1^2$, then $0 < (3 + h^2) p$ and $K_{\mathrm{ch}}(p, h, Q_2) < K_{\mathrm{ch}}(p, h, Q_1)$.*

3. (*Unified axial-scalar-tensor exact-sequence law, strict charge hierarchy, and homological parity screening dichotomy.*) *Let $R$ be a commutative ring, and let the lower-channel flip weights $a_0, b_0 \in R$, upper and lower spinor weights $P_U, P_L \in R$, and vector, scalar, axial, and tensor charges $Q_V, Q_S, Q_A, Q_T \in R$ satisfy $Q_V = P_U + P_L$, $Q_S = P_U - P_L$, $a_0 Q_A = a_0 P_U - b_0 P_L$, and $a_0 Q_T = a_0 P_U + b_0 P_L$. Then*

   $$
     a_0 Q_A + (a_0 + b_0) P_L \;=\; a_0 Q_V,
     \qquad
     (a_0 + b_0)(Q_V - Q_S) \;=\; 2 a_0(Q_V - Q_A),
     \qquad
     a_0(Q_T - Q_A) \;=\; 2 b_0 P_L.
   $$

   *Moreover, if $R$ is a strict linearly ordered commutative ring with $0 < a_0$, $0 < b_0$, $b_0 < a_0$, $0 < P_L$, and the screening parameter and bare, even-shifted, and odd-shifted scales $E, m_{\mathrm{bare}}, m_{\mathrm{even}}, m_{\mathrm{odd}} \in R$ satisfy $0 < E$, $E < 1$, $0 < m_{\mathrm{bare}}$, $(1 + E) m_{\mathrm{even}} = m_{\mathrm{bare}}$, and $(1 - E) m_{\mathrm{odd}} = m_{\mathrm{bare}}$, then $Q_S < Q_A < Q_V$, $0 < m_{\mathrm{even}} < m_{\mathrm{bare}} < m_{\mathrm{odd}}$, and $(1 - E^2)(m_{\mathrm{odd}} - m_{\mathrm{even}}) = 2 E m_{\mathrm{bare}}$.*

4. (*Parametric $Z$-boson width square completion, strict global minimum, extra-generation monotonicity, and sterile dark-sector offsets.*) *Let $R$ be a strict linearly ordered commutative ring, let $r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W, p, h, d_{\mathrm{cov}} \in R$ be the colour rank, active generation count, decoupled heavy up-type count, weak-mixing variable, letter weight, skein step, and covering degree, and define the cleared active $Z$-width :refterm[polynomial]{#polynomial} [@lep-ewg2006; @pdg2024]*

   $$
     W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W)
     \;:=\;
     N_{\mathrm{gen}}\bigl(4(r_W + 1)(r_W - 2 r_W s_W + 2(r_W + 1) s_W^2)\bigr) \;-\;
       k_{\mathrm{top}}\bigl(2 r_W^2 - 4 r_W(r_W + 1) s_W + 4(r_W + 1)^2 s_W^2\bigr).
   $$

   *Whenever $0 < 2 N_{\mathrm{gen}} - k_{\mathrm{top}}$, $2(r_W + 1) s_W \neq r_W$, and $0 < r_W$, one has*

   $$
     W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W)
     \;=\;
     (2 N_{\mathrm{gen}} - k_{\mathrm{top}})\bigl(2(r_W + 1) s_W - r_W\bigr)^2 \;+\;
       r_W\bigl(2 N_{\mathrm{gen}}(r_W + 2) - k_{\mathrm{top}} r_W\bigr),
   $$

   *$r_W\bigl(2 N_{\mathrm{gen}}(r_W + 2) - k_{\mathrm{top}} r_W\bigr) < W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W)$, $W_{8 r_W}(r_W, N_{\mathrm{gen}}, k_{\mathrm{top}}, s_W) < W_{8 r_W}(r_W, N_{\mathrm{gen}} + 1, k_{\mathrm{top}}, s_W)$, $K_{\mathrm{ch}}(p, h, 0) - (1 - p)^2 = 0$, $0 \cdot r_W(r_W + 1) = 2 d_{\mathrm{cov}} \cdot 0 \cdot r_W$, and $2(2 d_{\mathrm{cov}} - 1)\bigl((2 d_{\mathrm{cov}} - 1) + 1\bigr) = 2 d_{\mathrm{cov}} \cdot 2(2 d_{\mathrm{cov}} - 1)$.*
