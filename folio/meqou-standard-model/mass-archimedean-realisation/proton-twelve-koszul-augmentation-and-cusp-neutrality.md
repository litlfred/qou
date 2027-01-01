*Projecting a bulk mass module onto the kernel of a split cusp-boundary short :refterm[exact sequence]{#meqou-annexes:exact-sequence} forces subtraction of the boundary image without introducing a double Koszul pole in the [proton second mass functional](#prop:proton-identity-second-mass-functional) coupled to the [Borromean observable](#meqou-foundations:def:f-bor-borromean-observable), leaves colourless trivial-boundary sectors unshifted, and pairs with linear :refterm[hadron]{#hadron} diquark cancellations over arbitrary additive commutative :refterm[groups]{#meqou-annexes:group}, every :refterm[commutative ring]{#meqou-annexes:commutative-ring}, and every strict linearly ordered commutative :refterm[ring]{#meqou-annexes:ring}:*

1. (*Split cusp-neutral projection, forced mass subtraction, trivial-boundary vanishing, and strict leakage excess.*) *Let $B$ and $Z$ be additive commutative groups, let $E$ be a commutative ring, and let the cusp-boundary augmentation homomorphism $\varepsilon_0 : B \to_+ Z$, the splitting section $\sigma : Z \to_+ B$, and the additive mass functional $m : B \to_+ E$ satisfy $\varepsilon_0(\sigma(z)) = z$ for all $z \in Z$ [@weibel1994]. For every bulk state $b \in B$, write $p_{\mathrm{phys}}(b) := b - \sigma(\varepsilon_0(b))$. Then:*
   - *$p_{\mathrm{phys}}(b) \in \ker(\varepsilon_0)$ and $b = p_{\mathrm{phys}}(b) + \sigma(\varepsilon_0(b))$, and for every $b_0 \in B$ and $z \in Z$ with $b_0 \in \ker(\varepsilon_0)$ and $b = b_0 + \sigma(z)$, one has $z = \varepsilon_0(b)$ and $b_0 = p_{\mathrm{phys}}(b)$;*
   - *$m(p_{\mathrm{phys}}(b)) + m(\sigma(\varepsilon_0(b))) = m(b)$ and $m(p_{\mathrm{phys}}(b)) = m(b) - m(\sigma(\varepsilon_0(b)))$;*
   - *if $z = 0$ for every $z \in Z$, then $p_{\mathrm{phys}}(b) = b$ and $m(p_{\mathrm{phys}}(b)) = m(b)$.*

   *Moreover, if $E$ is a strict linearly ordered commutative ring and $b_0 \in B$, $z \in Z$ satisfy $0 < m(\sigma(z))$, then $m(b_0) < m(b_0 + \sigma(z))$.*

2. (*Coupled Koszul mapping-cone divisibility, remainder-pole obstruction, and conserved-sum tetrahedron equivalence.*) *Let $M$ be an additive commutative group, let $E$ be a commutative ring, let the degree-shift endomorphism $s : M \to_+ M$, the additive mass functional $m : M \to_+ E$, and the letter weight and unit scale $p, m_e \in E$ satisfy $m(s(y)) = p\,m(y)$ for all $y \in M$, and write $K_V(x) := x - 2 \cdot s(x) + s(s(x))$ for the two-letter Koszul Euler combination [@polishchuk-positselski2005]. For any bulk, baryon, cross-syzygy, unit-vacuum, and bare-residue classes $B, P, Z_{VW}, R_e, R_{\mathrm{bar}} \in M$ and integer multiplicity $N_{VW} \in \mathbb{Z}$ satisfying $K_V(B) = K_V(P) + K_V(Z_{VW})$, $m(K_V(B)) = m(R_{\mathrm{bar}})$, $Z_{VW} = N_{VW} \cdot R_e$, and $m(R_e) = m_e$,*

   $$
     m\bigl(K_V(Z_{VW})\bigr) \;=\; N_{VW}(1 - p)^2 m_e,
     \qquad
     (1 - p)^2 m(P) + N_{VW}(1 - p)^2 m_e \;=\; m(R_{\mathrm{bar}}),
     \qquad
     (1 - p)^2\bigl(m(P) + N_{VW} m_e\bigr) \;=\; m(R_{\mathrm{bar}}).
   $$

   *Furthermore, over any commutative ring $R$, let the :refterm[lepton]{#lepton} Koszul factor $P_V \in R$, the baryon mass and bare residue $m_B, m_{R,B} \in R$, the cross-syzygy factor, quotient, and remainder $C_{VW}, N_0, R_{\mathrm{rem}} \in R$, the unit, [proton](#prop:proton-muon-stokes-ahat-and-factor-two), and :refterm[muon]{#muon} scales $m_e, m_p, m_\mu \in R$, the step parameter $\hbar \in R$, the figure-eight and regular-tetrahedron volumes $v_{4_1}, v_3 \in R$ [@gueritaud2006; @futer-kalfagianni-purcell2010], and the Borromean factor $F_{\mathrm{Bor}} \in R$ satisfy $P_V m_B + C_{VW} m_e = m_{R,B}$, $C_{VW} = N_0 P_V + R_{\mathrm{rem}}$, $\hbar^2 m_\mu = v_{4_1} m_e$, $v_{4_1} = 2 v_3$, and $\hbar^2 m_p = 2 v_{4_1} F_{\mathrm{Bor}} m_e - 12 \hbar^2 m_e$. Then $P_V(m_B + N_0 m_e) = m_{R,B} - R_{\mathrm{rem}} m_e$ with $P_V(m_B + N_0 m_e) = m_{R,B} \iff R_{\mathrm{rem}} m_e = 0$, and*

   $$
     \hbar^2(m_p + 12 m_e) \;=\; \hbar^2(2 F_{\mathrm{Bor}} m_\mu),
     \qquad
     \hbar^2(m_p + 12 m_e) \;=\; 2(v_{4_1} F_{\mathrm{Bor}} m_e),
     \qquad
     3 \hbar^2(m_p + 12 m_e) \;=\; 12 v_3 F_{\mathrm{Bor}} m_e.
   $$

3. (*Degree-zero Hilbert concentration equivalence and cross-syzygy colour-rank uniqueness.*) *Let $R$ be a strict linearly ordered commutative ring, let $d \in \mathbb{N}$, let the graded boundary ranks $c(0), \dots, c(d) \in R$ satisfy $0 \le c(i)$ for all $0 \le i \le d$, and let the positive letter weight $p \in R$, positive weak-strand rank $r_V \in R$, and colour-strand rank $r_W \in R$ satisfy $0 < p$ and $0 < r_V$ [@kuperberg1996]. Then*

   $$
     \sum_{i=0}^{d} c(i)\,p^i \;=\; c(0)
     \;\Longleftrightarrow\;
     \bigl(\forall i \neq 0,\; c(i) = 0\bigr),
   $$

   *and comparing the doubled two-fold-cover mixed-relation count $4 r_V r_W$ with the doubled middle exterior cross-syzygy rank $r_V r_W(r_W + 1)$ gives $r_V r_W(r_W + 1) - 4 r_V r_W = r_V r_W(r_W - 3)$,*

   $$
     r_V r_W(r_W + 1) \;=\; 4 r_V r_W
     \;\Longleftrightarrow\;
     (r_W = 0 \;\lor\; r_W = 3),
   $$

   *with cusp-excess tetrahedron counts $(1 - 1)\cdot 2 = 3 \cdot 0$ and $(4 - 1)\cdot 12 = 3 \cdot 12$.*

4. (*Heavy-hadron diquark hyperfine sum rule, flavor-splitting universality, and sextet second-difference curvature.*) *Let $R$ be a commutative ring, let $m_b, m_c \in R$ be heavy-quark masses, let $m_u, m_s \in R$ be light constituent masses, let $A_B \in R$ be the baryon hyperfine coupling, and let $x \in R$ be the strange-to-light hyperfine ratio [@derujula-georgi-glashow1975]. Define the scalar and axial-vector diquark and light-baryon combinations $m_{[ud]_0} := 2 m_u - 3 A_B$, $m_{\{uu\}_1} := 2 m_u + A_B$, $m_{[us]_0} := m_u + m_s - 3 A_B x$, $m_{\{us\}_1} := m_u + m_s + A_B x$, $m_{\{ss\}_1} := 2 m_s + A_B x^2$, $m_N := 3 m_u - 3 A_B$, and $m_\Delta := 3 m_u + 3 A_B$. Then $3(m_{\{uu\}_1} - m_{[ud]_0}) = 2(m_\Delta - m_N)$, $m_{\{uu\}_1} - m_{[ud]_0} = 4 A_B$,*

   $$
     (m_b + m_{\{uu\}_1}) - (m_b + m_{[ud]_0}) \;=\; (m_c + m_{\{uu\}_1}) - (m_c + m_{[ud]_0}),
     \qquad
     (m_b + m_{[u{}s]_0}) - (m_b + m_{[ud]_0}) \;=\; (m_c + m_{[u{}s]_0}) - (m_c + m_{[ud]_0}),
   $$

   $$
     (m_b + m_{\{ss\}_1}) - (m_b + m_{[ud]_0}) \;=\; (m_c + m_{\{ss\}_1}) - (m_c + m_{[ud]_0}),
     \qquad
     (m_b + m_{[ud]_0}) - (m_c + m_{[ud]_0}) \;=\; (m_b + m_u) - (m_c + m_u) \;=\; m_b - m_c,
   $$

   *and $(m_{\{ss\}_1} - m_{\{us\}_1}) - (m_{\{us\}_1} - m_{\{uu\}_1}) = A_B(1 - x)^2$.*
