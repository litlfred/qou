1. *Simplicial counts, apex elimination, and hinge-fold conductance.* Direct enumeration of strictly increasing tuples in $\{0, \dots, A - 1\}$ gives $(V, E, F) = (2, 1, 0)$ at $A = 2$, $(3, 3, 1)$ at $A = 3$, and $(4, 6, 4)$ at $A = 4$. Substituting into $\beta_1(K_A) = E(A) + 1 - V(A)$ yields $\beta_1 = 0, 1, 3$, so $V(4) - E(4) + F(4) = 4 - 6 + 4 = 2$, $F(3)/\beta_1(K_3) = 1/1 = 1$, and $F(4)/\beta_1(K_4) = 4/3$ whenever $3 \ne 0$ in $K$. The conductance clauses are rational identities in $c$, and each one is the arithmetic of a series or parallel combination. Cancelling $c \ne 0$ gives $c^2/(3c) = c/3$. The parallel weight of $c$ with $c/3$ is $\frac{c \cdot (c/3)}{4c/3} = \frac{1}{4}c$, three of them at $c = 1$ sum to $\frac{3}{4}$, and two equal channels give $\frac{c^2}{2c} = \frac{1}{2}c$. For the wing conductances, $c + \frac{c}{2} + \frac{c}{2} = 2c$, and the series path in the folded triangle contributes $\frac{2c^2}{3c} = \frac{2}{3}c$, so $G_{[1,2,2]}(c) = \frac{8}{3}c$. The ratio $\frac{8}{3}c / 2c = \frac{4}{3}$ is the same as $F(4)/\beta_1(K_4) = 4/3$ computed above. The networks these formulas come from are described in the remark after the statement.

2. *Non-abelian Stokes factorization and Frobenius bound.* Using associativity of matrix multiplication over $R$ and the two-sided inverse relations $U_{ba} U_{ab} = I_n$,
   $$
   \begin{aligned}
   K_L^{-1}\,K_R^{(v_1)}\,H_2
   &= (U_{10} U_{03} U_{31})\bigl(U_{13} U_{30} U_{02} U_{23} U_{31}\bigr)(U_{13} U_{32} U_{21}) \\
   &= U_{10} U_{03} (U_{31} U_{13}) U_{30} U_{02} U_{23} (U_{31} U_{13}) U_{32} U_{21} \\
   &= U_{10} (U_{03} U_{30}) U_{02} (U_{23} U_{32}) U_{21}
   = U_{10} U_{02} U_{21} = H_1,
   \end{aligned}
   $$
   and right-multiplying by $H_2^{-1} = U_{12} U_{23} U_{31}$ gives $H_1 H_2^{-1} = K_L^{-1} K_R^{(v_1)}$. Over $F$, $\|M\|_F^2 = \operatorname{tr}(M^{\mathsf{T}} M)$. When $K_L K_L^{\mathsf{T}} = I_n$, $(K_L^{\mathsf{T}} X)^{\mathsf{T}}(K_L^{\mathsf{T}} X) = X^{\mathsf{T}} (K_L K_L^{\mathsf{T}}) X = X^{\mathsf{T}} X$, so $\|K_L^{\mathsf{T}} X\|_F^2 = \|X\|_F^2$ and $K_L^{\mathsf{T}} K_L = I_n$. Rewriting $I_n - K_L^{\mathsf{T}} K_R^{(v_1)} = K_L^{\mathsf{T}}\bigl((K_L - I_n) + (I_n - K_R^{(v_1)})\bigr)$ and applying entrywise $(a + b)^2 = 2(a^2 + b^2) - (a - b)^2 \le 2(a^2 + b^2)$ in $F$ yields
   $$
   \bigl\|I_n - K_L^{\mathsf{T}} K_R^{(v_1)}\bigr\|_F^2
   = \bigl\|(K_L - I_n) + (I_n - K_R^{(v_1)})\bigr\|_F^2
   \le 2\Bigl(\|I_n - K_L\|_F^2 + \bigl\|I_n - K_R^{(v_1)}\bigr\|_F^2\Bigr),
   $$
   and multiplying by $\frac{1}{4} > 0$ gives the stated bound.

3. *Resolvent current, cubic generating identity, and ordered-field brackets.* Expanding $D(u) \pm D(u^{-1})$ isolates $(u - u^{-1})(D_+ - D_-)$ and $(u + u^{-1})(D_+ + D_-) + 2 D_0$. Multiplying $(z \cdot 1 - D(u^{-1})) - (z \cdot 1 - D(u)) = D(u) - D(u^{-1})$ on the left by $G_u$ and on the right by $G_{u^{-1}}$ gives $G_u - G_{u^{-1}} = (u - u^{-1})\,G_u J_{\mathrm{loop}} G_{u^{-1}}$. The polynomial identity for $(1 - x)^3 \sum_{k=1}^N k^2 x^{k-1}$ holds at $N = 0$ (both sides vanish) and advances from $N$ to $N + 1$ in $R[x]$ by expanding
   $$
   -x^N\Bigl((N + 1)^2 - (2N^2 + 2N - 1)x + N^2 x^2\Bigr) + (1 - x)^3 (N + 1)^2 x^N
   = -x^{N+1}\Bigl((N + 2)^2 - \bigl(2(N+1)^2 + 2(N+1) - 1\bigr)x + (N + 1)^2 x^2\Bigr).
   $$
   Over $F$, substituting $x = q^{-1}$ into $\mathcal{M}_1(x) = (1 + x)/(1 - x)^3$ gives $(1 + q^{-1})/\hbar_q^3$ directly, and multiplying by $q$ gives $(1 + q)/\hbar_q^3$. The numerical values at the input $q_0$ quoted in the statement are an evaluation of these closed forms and are not part of the proof. Finally, in $\Delta B_A = I_0^2 \mathcal{M}_{\mathrm{spec}}(R_{\mathrm{sep},A} - R_{\mathrm{join},A})$, the common factor $I_0^2 \mathcal{M}_{\mathrm{spec}} \ne 0$ cancels identically from $\Delta B_A / \Delta B_2$.
