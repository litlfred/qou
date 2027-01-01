Let $A$ be a :refterm[ring]{#ring} and let $R$ be a strict linearly ordered :refterm[commutative ring]{#commutative-ring} extending the degeneration analysis of [channel collapse at the symmetric point](#prop:symmetric-point-channel-collapse) away from $q = 1$ ([aether deformation parameter](#def:aether-parameter)) \cite{wick-wightman-wigner1952,kobayashi-maskawa1973}. Let $g = (s_C, s_P, s_T) \in R^3$ satisfy $s_C^2 = s_P^2 = s_T^2 = 1$, and define the combined sign products $s_{CP} := s_C s_P$ and $s_{CPT} := s_C s_P s_T$. For $d, k, m_{\deg} \in \mathbb{N}$ and a coordinate vector $x : \{0, \dots, d\} \to R$, define the degree-$k$ simplex power sum $p_k(x) := \sum_{i=0}^d x_i^k$. In $A$, let $q, q^{-1}, x_A, y_A, x_B, y_B \in A$ satisfy $q q^{-1} = q^{-1} q = 1$, $y_A x_A = q(x_A y_A)$, $y_B x_B = q(x_B y_B)$, and $y_B x_B = q^{-1}(x_B y_B)$. In $R$, let $\chi, N_g \in R$ satisfy $\chi^2 = 1$, define the cleared chiral projectors $2 P_L := 1 - \chi$ and $2 P_R := 1 + \chi$, and define the $2\times$-cleared rephasing polynomials $\Phi_{\mathrm{rel}}(N_g) := (N_g - 1)(N_g - 2)$, $\Theta_{\mathrm{ang}}(N_g) := N_g(N_g - 1)$, and $\Phi_{\mathrm{sym}}(N_g) := N_g(N_g - 1)$. Then:

1. *$\mathbb{Z}_2^3$ involutive closure and sign-triple products.* One has $s_{CP}^2 = 1$ and $s_{CPT}^2 = 1$, while the sign triples $(+1, -1, -1)$, $(+1, -1, +1)$, and $(+1, +1, +1)$ yield $(s_{CP}, s_{CPT}) = (-1, +1)$, $(-1, -1)$, and $(+1, +1)$, respectively.

2. *Simplex power-sum central-inversion parity.* For every $d, k, m_{\deg} \in \mathbb{N}$, $p_k(-x) = (-1)^k p_k(x)$, with $(-1)^{2 m_{\deg}} = 1$ and $(-1)^{2 m_{\deg} + 1} = -1$.

3. *Noncommutative $q$-plane order-reversed relation versus bare parameter inversion.* In $A$, the relation $y_A x_A = q(x_A y_A)$ is equivalent to $x_A y_A = q^{-1}(y_A x_A)$, restoring $y_A x_A = q(x_A y_A)$ upon a second application; by contrast, imposing both $y_B x_B = q(x_B y_B)$ and $y_B x_B = q^{-1}(x_B y_B)$ without order reversal forces $(q - q^{-1})(x_B y_B) = 0$.

4. *Cleared chiral projectors and unitary $U(N_g)$ rephasing counts.* The cleared projectors satisfy $(2 P_L)^2 = 2(2 P_L)$, $(2 P_R)^2 = 2(2 P_R)$, $(2 P_L)(2 P_R) = 0$, $2 P_L + 2 P_R = 2$, $2 P_L(-\chi) = 2 P_R(\chi)$, and $2 P_R - 2 P_L = 2\chi$. The rephasing polynomials satisfy

   $$
   N_g(N_g + 1) - 2(2 N_g - 1) = \Phi_{\mathrm{rel}}(N_g), \qquad
   \Theta_{\mathrm{ang}}(N_g) + \Phi_{\mathrm{rel}}(N_g) + 2(2 N_g - 1) = 2 N_g^2,
   $$

   together with $N_g(N_g + 1) - 2 N_g = \Phi_{\mathrm{sym}}(N_g)$ and $\Phi_{\mathrm{sym}}(N_g) - \Phi_{\mathrm{rel}}(N_g) = 2(N_g - 1)$, giving $\Phi_{\mathrm{rel}}(1, 2, 3, 4, 5) = 2 \cdot (0, 0, 1, 3, 6)$, $\Phi_{\mathrm{sym}}(1, 2, 3) = 2 \cdot (0, 1, 3)$, and $0 < \Phi_{\mathrm{rel}}(N_g)$ whenever $N_g \ge 3$.

This theorem records only these algebraic identities; the physical CPT theorem and dynamical vanishing of odd lattice or Strong-CP operators remain open.
