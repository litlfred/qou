Let $R$ be a commutative ring in a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe} ([Quantum Observable Universe](#meqou-foundations:def:quantum-observable-universe)):

1. *Division-free $3 \times 3$ skew-Cayley CKM \cite{kobayashi-maskawa1973} unitarity, $\mathrm{SO}(3)$ determinant, and nearest-neighbor Artin cascade.* For any three skew-generator parameters $a, b, c \in R$ representing $S = \bigl(\begin{smallmatrix} 0 & -a & -b \\ a & 0 & -c \\ b & c & 0 \end{smallmatrix}\bigr)$, define the cleared determinant $D(a, b, c) := 1 + a^2 + b^2 + c^2$ and the nine cleared cofactor-product numerators of $M(a, b, c) := D(a, b, c)I - 2S + 2S^2$:
$$
\begin{aligned}
(N_{ud}, N_{us}, N_{ub}) &:= \bigl(1 - a^2 - b^2 + c^2,\; 2(a - bc),\; 2(b + ac)\bigr), \\
(N_{cd}, N_{cs}, N_{cb}) &:= \bigl(-2(a + bc),\; 1 - a^2 + b^2 - c^2,\; 2(c - ab)\bigr), \\
(N_{td}, N_{ts}, N_{tb}) &:= \bigl(-2(b - ac),\; -2(c + ab),\; 1 + a^2 - b^2 - c^2\bigr).
\end{aligned}
$$
Then over $R$:
$$
N_{ud}^2 + N_{us}^2 + N_{ub}^2 = D(a, b, c)^2, \qquad N_{ud}N_{cd} + N_{us}N_{cs} + N_{ub}N_{cb} = 0, \qquad \det M(a, b, c) = D(a, b, c)^3,
$$
and on the tridiagonal nearest-neighbor slice $b = 0$ (zero direct $1 \leftrightarrow 3$ generator entry), second-order Cayley unitarization induces $N_{ub}(a, 0, c) = 2ac$.
2. *Correlated $(\mathcal{F}t, \tau_n)$ $(V_{ud}, \Delta_R^V)$ cancellation and simultaneous-update decomposition.* For cleared superallowed $0^+ \to 0^+$ Fermi rate $\Gamma_{00}(K, v, \rho_V) := 2 K v \rho_V$ and free-neutron decay rate $\Gamma_n(K, f_C, v, \rho_{\mathrm{out}}, \rho_V, \lambda) := K f_C v \rho_{\mathrm{out}} \rho_V (1 + 3\lambda^2)$ \cite{marciano-sirlin2006,hardy-towner2020}, every $K, f_C, v_0, v_1, \rho_{\mathrm{out}}, \rho_V, \lambda_0, \lambda_1 \in R$ satisfies
$$
2\,\Gamma_n(K, f_C, v_1, \rho_{\mathrm{out}}, \rho_V, \lambda_1) = f_C\,\rho_{\mathrm{out}}(1 + 3\lambda_1^2)\,\Gamma_{00}(K, v_1, \rho_V),
$$
cancelling both $v_1 = |V_{ud}^\star|^2$ and $\rho_V = 1 + \Delta_R^V$, together with the exact bilinear shift decomposition
$$
\Gamma_n(K, f_C, v_1, \rho_{\mathrm{out}}, \rho_V, \lambda_1) - \Gamma_n(K, f_C, v_0, \rho_{\mathrm{out}}, \rho_V, \lambda_0) = K f_C \rho_{\mathrm{out}} \rho_V\Bigl((v_1 - v_0)(1 + 3\lambda_0^2) + 3v_1(\lambda_1^2 - \lambda_0^2)\Bigr),
$$
separating the pure vector Cabibbo update from the correlated axial spin--isospin shift of [the constituent magnetic-moment definition](#def:constituent-magnetic-moment) and [the one-body magnetic--axial closure criterion](#prop:magnetic-axial-joint-closure).
3. *Generation-independence of cleared one-loop electroweak beta differences.* For any $N_g, N_H \in R$, the thirty-fold cleared one-loop beta polynomials $B_1(N_g, N_H) := 40 N_g + 3 N_H$ and $B_2(N_g, N_H) := 40 N_g - 220 + 5 N_H$ satisfy \cite{georgi-quinn-weinberg1974}
$$
B_1(N_g, N_H) - B_2(N_g, N_H) = 220 - 2 N_H, \qquad 5\,B_1(3, 1) + 3\,B_2(3, 1) = 330,
$$
cancelling the generation multiplicity $N_g$ identically.
4. *Projective two-coupling Georgi--Quinn--Weinberg identity and minimal-SM coupling-triangle invariant.* For any unified inverse coupling $u_U \in R$, slope parameters $b_1, b_2 \in R$, and logarithmic scale step $L, t \in R$, the projective numerator $\mathcal{N}_W := 3 u_U + 3 b_2 L$ and denominator $\mathcal{D}_W := 8 u_U + (5 b_1 + 3 b_2)L$ satisfy \cite{georgi-quinn-weinberg1974}
$$
8\,\mathcal{N}_W - 3\,\mathcal{D}_W = -15(b_1 - b_2)L, \qquad 115(u_U + 123 t) - 333(u_U - 95 t) + 218(u_U - 210 t) = 0,
$$
eliminating external $\alpha_{\mathrm{EM}}(M_Z)$ inputs and locking the single-scale minimal-SM running lines of [the meson-octet tensor decomposition](#prop:meson-octet-decomposition) and $\mathrm{SU}(2)_L \times \mathrm{U}(1)_Y$ into a zero-sum triangle over $R$.
