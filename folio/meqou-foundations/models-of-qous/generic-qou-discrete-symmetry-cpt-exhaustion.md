Let $A$ be a :refterm[ring]{#ring} and let $R$ be a strict linearly ordered :refterm[commutative ring]{#commutative-ring} extending the degeneration analysis of [channel collapse at the symmetric point](#prop:symmetric-point-channel-collapse) away from $q = 1$ ([aether deformation parameter](#def:aether-parameter)) \cite{wick-wightman-wigner1952,kobayashi-maskawa1973}. Let $g = (s_C, s_P, s_T) \in R^3$ satisfy $s_C^2 = s_P^2 = s_T^2 = 1$ with combined parities $s_{CP} := s_C s_P$ and $s_{CPT} := s_C s_P s_T$. For $d, k, m_{\deg} \in \mathbb{N}$ and a coordinate vector $x : \{0, \dots, d\} \to R$, denote by $p_k(x) := \sum_{i=0}^d x_i^k$ the degree-$k$ simplex power-sum invariant. In $A$, let $q, q^{-1}, x_A, y_A, x_B, y_B \in A$ satisfy $q q^{-1} = q^{-1} q = 1$, $y_A x_A = q(x_A y_A)$, $y_B x_B = q(x_B y_B)$, and $y_B x_B = q^{-1}(x_B y_B)$. In $R$, let $\chi, N_g \in R$ satisfy $\chi^2 = 1$, define cleared chiral projectors $2 P_L := 1 - \chi$ and $2 P_R := 1 + \chi$, and define the $2\times$-cleared unitary rephasing invariants $\Phi_{\mathrm{rel}}(N_g) := (N_g - 1)(N_g - 2)$, $\Theta_{\mathrm{ang}}(N_g) := N_g(N_g - 1)$, and $\Phi_{\mathrm{sym}}(N_g) := N_g(N_g - 1)$. Assume also a premise tuple $P$ over $R$ carrying $N_{g,P} \ge 3$, odd-invariant elements $c_3, \bar{\theta} \in R$ with $-c_3 = c_3$ and $-\bar{\theta} = \bar{\theta}$, and scales $0 < E_{\mathrm{ir}} < M_{\mathrm{Pl}}$. Then:

1. *$\mathbb{Z}_2^3$ involutive closure and parity table.* One has $s_{CP}^2 = 1$ and $s_{CPT}^2 = 1$, while the three canonical sign triples $(+1, -1, -1)$, $(+1, -1, +1)$, and $(+1, +1, +1)$ yield $(s_{CP}, s_{CPT}) = (-1, +1)$, $(-1, -1)$, and $(+1, +1)$, respectively.

2. *Universal $A_d^*$ simplex central-inversion law.* For every $d, k, m_{\deg} \in \mathbb{N}$, $p_k(-x) = (-1)^k p_k(x)$, with $(-1)^{2 m_{\deg}} = 1$ and $(-1)^{2 m_{\deg} + 1} = -1$.

3. *Noncommutative $q$-plane involutive anti-automorphism versus bare parameter inversion.* In $A$, the relation $y_A x_A = q(x_A y_A)$ is equivalent to the order-reversed inverted relation $x_A y_A = q^{-1}(y_A x_A)$, restoring $y_A x_A = q(x_A y_A)$ upon a second application; by contrast, inverting $q \mapsto q^{-1}$ without order reversal forces $(q - q^{-1})(x_B y_B) = 0$.

4. *Cleared chiral projectors, unitary $U(N_g)$ rephasing identities, and conditional odd-invariant lock.* The cleared projectors satisfy $(2 P_L)^2 = 2(2 P_L)$, $(2 P_R)^2 = 2(2 P_R)$, $(2 P_L)(2 P_R) = 0$, $2 P_L + 2 P_R = 2$, $2 P_L(-\chi) = 2 P_R(\chi)$, and $2 P_R - 2 P_L = 2\chi$. The rephasing invariants satisfy

   $$
   N_g(N_g + 1) - 2(2 N_g - 1) = \Phi_{\mathrm{rel}}(N_g), \qquad
   \Theta_{\mathrm{ang}}(N_g) + \Phi_{\mathrm{rel}}(N_g) + 2(2 N_g - 1) = 2 N_g^2,
   $$

   together with $N_g(N_g + 1) - 2 N_g = \Phi_{\mathrm{sym}}(N_g)$ and $\Phi_{\mathrm{sym}}(N_g) - \Phi_{\mathrm{rel}}(N_g) = 2(N_g - 1)$, yielding $\Phi_{\mathrm{rel}}(1, 2, 3, 4, 5) = 2 \cdot (0, 0, 1, 3, 6)$ and $\Phi_{\mathrm{sym}}(1, 2, 3) = 2 \cdot (0, 1, 3)$. Finally, on $P$ one has $c_3 = 0$, $\bar{\theta} = 0$, $E_{\mathrm{ir}}^2 < E_{\mathrm{ir}} M_{\mathrm{Pl}}$, and $0 < \Phi_{\mathrm{rel}}(N_{g,P})$.
