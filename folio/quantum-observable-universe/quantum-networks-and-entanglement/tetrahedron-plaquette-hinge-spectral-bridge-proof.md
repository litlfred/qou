1. *Simplicial counts, apex elimination, and hinge-fold conductance.* Direct enumeration of strictly increasing tuples in $\{0, \dots, A - 1\}$ gives $(V, E, F) = (2, 1, 0)$ at $A = 2$, $(3, 3, 1)$ at $A = 3$, and $(4, 6, 4)$ at $A = 4$. Substituting into $\beta_1(K_A) = E(A) + 1 - V(A)$ yields $\beta_1 = 0, 1, 3$, so $V(4) - E(4) + F(4) = 4 - 6 + 4 = 2$, $F(3)/\beta_1(K_3) = 1/1 = 1$, and $F(4)/\beta_1(K_4) = 4/3$ whenever $3 \ne 0$ in $K$. Under [Kron elimination](#prop:kron-reduction) of $v_0$ from conductance-$c$ $K_4$, the degree at $v_0$ is $d_0 = 3c \ne 0$, so each base pair $(i, j) \subset \{1, 2, 3\}$ receives Schur-complement conductance $c^2/(3c) = c/3$ in parallel with $c$ ([Gröbner circuit elimination](#prop:kron-groebner-elimination)). Minimising $c(\varphi_i - a)^2 + \frac{c}{3}(\varphi_i - b)^2$ with respect to $\varphi_i$ leaves the harmonic residual $\kappa_{K_4}(c)(a - b)^2$ with $\kappa_{K_4}(c) = \frac{c \cdot (c/3)}{c + c/3} = \frac{1}{4}c$, summing to $3 \cdot \frac{1}{4} = \frac{3}{4}$ at $c = 1$. On $K_4$, a unit potential drop between $v_1$ and $v_3$ leaves $v_0$ and $v_2$ at midpoint potential $\frac{1}{2}$ by symmetry, drawing current $c + \frac{c}{2} + \frac{c}{2} = 2c$. Identifying $v_0 \equiv v_3$ doubles both wing conductances to $2c$ (each with parallel harmonic weight $\frac{c \cdot c}{c + c} = \frac{1}{2}c$) while leaving $c$ on $(v_1, v_2)$; the series branch $(v_1 \to v_2 \to v_{03})$ has conductance $\frac{c \cdot 2c}{c + 2c} = \frac{2}{3}c$, so $G_{[1,2,2]}(c) = 2c + \frac{2}{3}c = \frac{8}{3}c$ and $G_{[1,2,2]}(c)/G_{K_4}(c) = \frac{4}{3}$.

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
   Over $F$, substituting $x = q^{-1}$ into $\mathcal{M}_1(x) = (1 + x)/(1 - x)^3$ gives $(1 + q^{-1})/\hbar_q^3$ directly. Because $\mathcal{M}_1(x)$ is monotone non-decreasing on $[0, 1)$ (as $1 + x$ increases and $(1 - x)^3 > 0$ decreases), restricting $q$ to $\bigl[\frac{110997}{100000},\, \frac{110998}{100000}\bigr]$ confines $q^{-1}$ to $\bigl[\frac{100000}{110998},\, \frac{100000}{110997}\bigr] \subset [0, 1)$, and exact rational arithmetic at the endpoints establishes $1954 < \mathcal{M}_1(q^{-1}) < 1955$, $2169 < q\,\mathcal{M}_1(q^{-1}) < 2170$, and $271 < \mathcal{M}_1(q^{-2}) < 272$. Finally, in $\Delta B_A = I_0^2 \mathcal{M}_{\mathrm{spec}}(R_{\mathrm{sep},A} - R_{\mathrm{join},A})$, the common factor $I_0^2 \mathcal{M}_{\mathrm{spec}} \ne 0$ cancels identically from $\Delta B_A / \Delta B_2$.
