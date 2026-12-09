Work inside the formal Gaussian ring $R[i] = R \times R$ (`CkmGauss R`) and the explicit nine-entry $3 \times 3$ matrix type $M_3(R[i])$ (`CkmMat3 R`).

*Item 1 (`two_sector_ckm_unitarity_and_real_cube_det`).* For a single nearest-neighbor skew-Hermitian generator
$$
K(z_{12}, z_{23}) =
\begin{pmatrix}
0 & z_{12} & 0 \\
-\bar z_{12} & 0 & z_{23} \\
0 & -\bar z_{23} & 0
\end{pmatrix},
$$
expanding the $3 \times 3$ matrix products and determinant over $R[i]$ (`single_sector_cayley_unitarity_and_cube_det`) yields four division-free polynomial identities:
$$
\bigl(I_3 - K(z_{12}, z_{23})\bigr) N(z_{12}, z_{23}) = D(z_{12}, z_{23}) \bigl(I_3 + K(z_{12}, z_{23})\bigr),
$$
$$
N(z_{12}, z_{23})^\dagger N(z_{12}, z_{23}) = D(z_{12}, z_{23})^2 I_3 = N(z_{12}, z_{23}) N(z_{12}, z_{23})^\dagger, \qquad
\det N(z_{12}, z_{23}) = \bigl(D(z_{12}, z_{23})^3,\, 0\bigr),
$$
because the trilinear skew cross-term $2\,\operatorname{Re}(z_{12} z_{23} \bar z_{13})$ in $\det(I_3 \pm K)$ vanishes identically when $z_{13} = 0$. Setting $N_u := N(w_{12}, w_{23})$, $N_d := N(z_{12}, z_{23})$, and $V := N_u^\dagger N_d$, associativity of $3 \times 3$ matrix multiplication (`CkmMat3.mul_assoc`), involutivity and anti-multiplicativity of conjugate transposition (`CkmMat3.conjTranspose_conjTranspose`, `CkmMat3.conjTranspose_mul`), and scalar centrality (`CkmMat3.mul_scaleReal`, `CkmMat3.scaleReal_mul`) give
$$
V^\dagger V = N_d^\dagger (N_u N_u^\dagger) N_d = D_u^2 (N_d^\dagger N_d) = (D_u^2 D_d^2) I_3, \qquad
V V^\dagger = N_u^\dagger (N_d N_d^\dagger) N_u = D_d^2 (N_u^\dagger N_u) = (D_u^2 D_d^2) I_3.
$$
By universal multiplicativity and conjugation covariance of the $3 \times 3$ determinant over $R[i]$ (`CkmMat3.det3_mul`, `CkmMat3.det3_conjTranspose`),
$$
\det V = \overline{\det N_u}\,\det N_d = \overline{(D_u^3, 0)}\,(D_d^3, 0) = (D_u^3 D_d^3,\, 0).
$$

*Item 2 (`ckm_v12_v13_phase_interference_and_quadrature`).* Direct evaluation of row $1$ of $N_u^\dagger$ against columns $2$ and $3$ of $N_d$ (`ckm_v12_and_v13_exact_entries`) yields
$$
\begin{aligned}
V_{12} &= 2(1 - |w_{12}|^2 + |w_{23}|^2) z_{12} - 2(1 - |z_{12}|^2 - |z_{23}|^2) w_{12} - 4 w_{12} w_{23} \bar z_{23}, \\
V_{13} &= 2(1 - |w_{12}|^2 + |w_{23}|^2) z_{12} z_{23} - 4 w_{12} z_{23} + 2(1 + |z_{12}|^2 - |z_{23}|^2) w_{12} w_{23}.
\end{aligned}
$$
Substituting $w_{12} = (a_u c_1, a_u s_1)$ with $|w_{12}|^2 = a_u^2 (c_1^2 + s_1^2) = a_u^2$ (via `linear_combination au ^ 2 * hc1`) and real $(w_{23}, z_{12}, z_{23}) = \bigl((c_u, 0), (a_d, 0), (c_d, 0)\bigr)$ gives
$$
(V_{\mathrm{gen}})_{12} = (A_{12} + B_{12} c_1,\, B_{12} s_1), \qquad
(V_{\mathrm{gen}})_{13} = (C_{13} + D_{13} c_1,\, D_{13} s_1).
$$
Taking squared moduli and substituting $c_1^2 + s_1^2 = 1$ gives $|(V_{\mathrm{gen}})_{12}|^2 = A_{12}^2 + B_{12}^2 + 2 A_{12} B_{12} c_1$ and $|(V_{\mathrm{gen}})_{13}|^2 = C_{13}^2 + D_{13}^2 + 2 C_{13} D_{13} c_1$. Specializing to $(c_1, s_1) = (0, 1)$ eliminates the linear $c_1$ interference term and leaves $A_{12}^2 + B_{12}^2$ and $C_{13}^2 + D_{13}^2$.

*Item 3 (`jarlskog_plaquette_subblock_equality`, `ckm_offdiag_and_jarlskog_linear_in_sin_phi1`, `jarlskog_strict_max_at_orthogonal_complex_structure`).* First, the $(1, 2)$ entry of $V V^\dagger = (D_u^2 D_d^2) I_3$ from Item 1 enforces exact orthogonality of rows $1$ and $2$:
$$
(V V^\dagger)_{12} = V_{11} \bar V_{21} + V_{12} \bar V_{22} + V_{13} \bar V_{23} = (0, 0).
$$
Multiplying $(V V^\dagger)_{12}$ by $V_{22} \bar V_{12}$ in $R[i]$ gives
$$
V_{11} V_{22} \bar V_{12} \bar V_{21} + |V_{12}|^2 |V_{22}|^2 + \overline{V_{12} V_{23} \bar V_{13} \bar V_{22}} = (0, 0);
$$
taking imaginary parts cancels the purely real middle term $|V_{12}|^2 |V_{22}|^2$ and uses $\operatorname{Im}(\bar z) = -\operatorname{Im}(z)$ to yield $J_{12}^{\mathrm{cl}}(V) = J_{23}^{\mathrm{cl}}(V)$.

Next, expanding $\operatorname{Im}\bigl((V_{\mathrm{gen}})_{12}\,\overline{(V_{\mathrm{gen}})_{13}}\bigr)$ and $J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}})$ over $R$ and reducing modulo $c_1^2 + s_1^2 - 1 = 0$ via `linear_combination` produces the two exact $s_1$-linear polynomial factorizations. Setting
$$
K := 8 a_u a_d c_d^2 (1 - a_u^2)(1 + a_u^2)^2 (1 + a_d^2 - c_d^2)(1 + a_d^2 + c_d^2),
$$
the hypotheses $0 < a_u$, $a_u^2 < 1$, $0 < a_d$, $0 < c_d$, and $c_d^2 < 1 + a_d^2$ imply that every factor of $K$ is strictly positive in $R$, hence $0 < K = J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}})$. Finally, $c_1^2 \ge 0$ and $c_1^2 + s_1^2 = 1$ imply $s_1^2 \le 1$; in any strict linearly ordered ring, if $s_1 > 1$ then $s_1 - 1 > 0$ and $s_1 + 1 > 0$, contradicting $(s_1 - 1)(s_1 + 1) = s_1^2 - 1 \le 0$. Thus $s_1 \le 1$, so
$$
J_{12}^{\mathrm{cl}}(V_{0,\mathrm{orth}}) - J_{12}^{\mathrm{cl}}(V_{0,\mathrm{gen}}) = (1 - s_1) K \ge 0,
$$
with strict positivity $(1 - s_1) K > 0$ whenever $s_1 \ne 1$.
