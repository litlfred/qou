*Item 1.* Expanding the squares of the first-row polynomials in the commutative ring $R$ gives
$$
\begin{aligned}
N_{ud}^2 + N_{us}^2 + N_{ub}^2 &= (1 - a^2 - b^2 + c^2)^2 + 4(a - bc)^2 + 4(b + ac)^2 \\
&= 1 + a^4 + b^4 + c^4 - 2a^2 - 2b^2 + 2c^2 + 2a^2 b^2 - 2a^2 c^2 - 2b^2 c^2 \\
&\quad + 4a^2 - 8abc + 4b^2 c^2 + 4b^2 + 8abc + 4a^2 c^2 \\
&= 1 + a^4 + b^4 + c^4 + 2a^2 + 2b^2 + 2c^2 + 2a^2 b^2 + 2a^2 c^2 + 2b^2 c^2 = (1 + a^2 + b^2 + c^2)^2 = D(a, b, c)^2.
\end{aligned}
$$
For the inner product of the first two rows, expanding $N_{ud}N_{cd} + N_{us}N_{cs} + N_{ub}N_{cb}$ gives
$$
-2(a + bc)(1 - a^2 - b^2 + c^2) + 2(a - bc)(1 - a^2 + b^2 - c^2) + 4(b + ac)(c - ab) = 0,
$$
because the linear terms $-2a + 2a = 0$, the quadratic terms $(-2 - 2 + 4)bc = 0$, the cubic terms $(2 - 2)a^3 + (2 + 2 - 4)ab^2 + (-2 + 2)bc^3 + (-2 - 2 + 4)ac^2 = 0$, and the quartic terms $(2 + 2 - 4)a^2 bc = 0$ all cancel identically in $R$. Expanding the cofactor determinant $N_{ud}(N_{cs}N_{tb} - N_{cb}N_{ts}) - N_{us}(N_{cd}N_{tb} - N_{cb}N_{td}) + N_{ub}(N_{cd}N_{ts} - N_{cs}N_{td})$ collects directly into $(1 + a^2 + b^2 + c^2)^3 = D(a, b, c)^3$. Finally, setting $b = 0$ in $N_{ub}(a, b, c) = 2(b + ac)$ yields $N_{ub}(a, 0, c) = 2ac$.

*Item 2.* By commutativity and associativity of multiplication in $R$,
$$
2\,\Gamma_n(K, f_C, v_1, \rho_{\mathrm{out}}, \rho_V, \lambda_1) = 2 K f_C v_1 \rho_{\mathrm{out}} \rho_V(1 + 3\lambda_1^2) = f_C \rho_{\mathrm{out}}(1 + 3\lambda_1^2)(2 K v_1 \rho_V) = f_C \rho_{\mathrm{out}}(1 + 3\lambda_1^2)\,\Gamma_{00}(K, v_1, \rho_V).
$$
For the simultaneous-update difference, adding and subtracting the intermediate vector-updated rate $\Gamma_n(K, f_C, v_1, \rho_{\mathrm{out}}, \rho_V, \lambda_0)$ factors out $K f_C \rho_{\mathrm{out}} \rho_V$ and leaves
$$
v_1(1 + 3\lambda_1^2) - v_0(1 + 3\lambda_0^2) = \bigl(v_1(1 + 3\lambda_0^2) - v_0(1 + 3\lambda_0^2)\bigr) + \bigl(v_1(1 + 3\lambda_1^2) - v_1(1 + 3\lambda_0^2)\bigr) = (v_1 - v_0)(1 + 3\lambda_0^2) + 3v_1(\lambda_1^2 - \lambda_0^2).
$$

*Item 3.* Subtracting $B_2(N_g, N_H) = 40 N_g - 220 + 5 N_H$ from $B_1(N_g, N_H) = 40 N_g + 3 N_H$ cancels $40 N_g - 40 N_g = 0$ and leaves $220 + (3 - 5)N_H = 220 - 2 N_H$. Evaluating at $(N_g, N_H) = (3, 1)$ gives $B_1(3, 1) = 120 + 3 = 123$ and $B_2(3, 1) = 120 - 220 + 5 = -95$, whence $5\cdot 123 + 3\cdot(-95) = 615 - 285 = 330$.

*Item 4.* Expanding $8\mathcal{N}_W - 3\mathcal{D}_W$ in $R$ cancels the UV coupling $24 u_U - 24 u_U = 0$ identically:
$$
8(3 u_U + 3 b_2 L) - 3\bigl(8 u_U + (5 b_1 + 3 b_2)L\bigr) = (24 - 24)u_U + (24 b_2 - 15 b_1 - 9 b_2)L = -15(b_1 - b_2)L.
$$
Likewise, expanding $115(u_U + 123 t) - 333(u_U - 95 t) + 218(u_U - 210 t)$ gives $(115 - 333 + 218)u_U + (115\cdot 123 + 333\cdot 95 - 218\cdot 210)t = 0\cdot u_U + (14145 + 31635 - 45780)t = 0$.
