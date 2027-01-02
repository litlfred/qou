Let $R$ be a strictly linearly ordered :refterm[commutative ring]{#meqou-annexes:commutative-ring} (hereafter the ordered base :refterm[ring]{#meqou-annexes:ring} $R$; [aether deformation parameter](#meqou-foundations:def:aether-parameter)). Fix a simplicial lattice dimension $d \in \mathbb{N}$ satisfying $2 \le d$, directional step-count maps $n_+, n_- : \{0, \dots, d\} \to \mathbb{N}$, and a common integer net winding $k_{\mathrm{w}} \in \mathbb{Z}$ satisfying $n_+(a) - n_-(a) = k_{\mathrm{w}}$ in $\mathbb{Z}$ for every axis $a \in \{0, \dots, d\}$. Let $\nu : \{0, \dots, d\} \to R$ be an axis-norm map and let $T_{\mathrm{norm}}, \delta_f, c \in R$ be total hop bound, diagonal gap element, and inter-axis inner-product element satisfying $\nu(a) \le 1$ for every $a \in \{0, \dots, d\}$, $T_{\mathrm{norm}} \le \sum_{a=0}^d \nu(a)$, $d + 1 < \delta_f$ in $R$, and either $d \cdot c = -1$ or $d \cdot c = 1$ in $R$. Let $r, G, X_0, c_1, C_2, R_2, t, t_*, V, B, \alpha, c_{\mathrm{eff}} \in R$ be resolvent ratio, variance weight, bare ceiling, linear contraction slope, quadratic remainder coefficient, quadratic remainder term, deformation step parameter, window threshold, nonnegative variance shift, constant baseline, positive scale parameter, and effective quadratic coefficient satisfying $0 < r$, $0 < G$, $0 < C_2$, $0 < t$, $t < t_*$, $C_2 t_* = c_1$, $R_2 \le C_2 t^2$, $0 \le V$, $0 < \alpha$, and

$$
(B + \alpha X_0) - \Bigl(B + \alpha\bigl((X_0 - c_1 t + R_2) - V\bigr)\Bigr) = c_{\mathrm{eff}}\,\alpha^2.
$$

Then the following three families of combinatorial and ordered-ring laws hold:

1. *Closed-walk length decomposition, dimension-parity dichotomy, and double-winding threshold on $A_d^*$.*
   - Summing over the $d + 1$ simplex axes gives the exact closed-walk length decomposition in $\mathbb{N}$:

     $$
     \sum_{a=0}^d \bigl(n_+(a) + n_-(a)\bigr) = (d + 1)\,|k_{\mathrm{w}}| + 2 \sum_{a=0}^d \min\bigl(n_+(a), n_-(a)\bigr).
     $$

   - For all $m_{\mathrm{dim}}, k_{\mathrm{abs}}, P_{\mathrm{pair}} \in \mathbb{N}$ (odd dimension $2 m_{\mathrm{dim}} + 1$), there exists $l_{\mathrm{even}} \in \mathbb{N}$ such that $\bigl((2 m_{\mathrm{dim}} + 1) + 1\bigr) k_{\mathrm{abs}} + 2 P_{\mathrm{pair}} = 2 l_{\mathrm{even}}$.
   - For all $m_{\mathrm{dim}}, k_{\mathrm{abs}}, P_{\mathrm{pair}}, L_{\mathrm{walk}} \in \mathbb{N}$ (even dimension $2 m_{\mathrm{dim}}$) satisfying $(2 m_{\mathrm{dim}} + 1) k_{\mathrm{abs}} + 2 P_{\mathrm{pair}} = L_{\mathrm{walk}}$ and $L_{\mathrm{walk}} \bmod 2 = 1$, one has $1 \le k_{\mathrm{abs}}$ and $2 m_{\mathrm{dim}} + 1 \le L_{\mathrm{walk}}$.
   - For all $d_3, k_{\mathrm{abs}}, P_{\mathrm{pair}} \in \mathbb{N}$ with $3 \le d_3$, one has $(d_3 + 1) k_{\mathrm{abs}} + 2 P_{\mathrm{pair}} \ne 1$ and $(d_3 + 1) k_{\mathrm{abs}} + 2 P_{\mathrm{pair}} \ne 3$.
   - For all $L_1, L_2 \in \mathbb{N}$ with $4 \le L_1$ and $4 \le L_2$, one has $8 \le L_1 + L_2$, whereas at $d = 2$ one has $(2 + 1)\cdot 1 + 2\cdot 0 = 3$ and $3 + 3 = 6$.

2. *Uniform axis-pair hop bound and cleared planar four-step rhombus law.* In $R$, casting $d$ and $d + 1$ into $R$, one has $T_{\mathrm{norm}} \le d + 1$, $0 < \delta_f - (d + 1)$, and $T_{\mathrm{norm}} < \delta_f$, together with the cleared planar rhombus identity and strict negativity

   $$
   d^2(4 c^2 - 4) = 4 - 4 d^2 \quad\text{and}\quad d^2(4 c^2 - 4) < 0.
   $$

3. *Faà di Bruno resolvent polynomials and certified small-$t$ dressed ceiling.* Define the Faà di Bruno resolvent :refterm[polynomials]{#meqou-annexes:polynomial} in $R$ by $P_2(r) := r + r^2$, $P_4(r) := r + 7 r^2 + 12 r^3 + 6 r^4$, $P_6(r) := r + 31 r^2 + 180 r^3 + 390 r^4 + 360 r^5 + 120 r^6$, and the cleared second-derivative bound $C_{2,\mathrm{cl}}(r, G) := G^2\bigl(P_6(r) + 3 P_4(r) P_2(r) + 2 P_2(r)^3\bigr)$. Then $0 < P_2(r)$, $0 < P_4(r)$, $0 < P_6(r)$, and $0 < C_{2,\mathrm{cl}}(r, G)$; moreover, the dressed ceiling elements $X_\nu := X_0 - c_1 t + R_2$ and $P := X_\nu - V$ satisfy

   $$
   X_\nu < X_0, \qquad P < X_0, \qquad B + \alpha P < B + \alpha X_0, \qquad 0 < c_{\mathrm{eff}}.
   $$
