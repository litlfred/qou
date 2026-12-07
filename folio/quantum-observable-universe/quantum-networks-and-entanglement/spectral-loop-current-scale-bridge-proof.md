*Item 1.* At $u = 1$, $D_+ - 1^2 D_- = J_{\mathrm{loop}}$ and $D_+ + 1^2 D_- = K_{\mathrm{stiff}}$. For general $u\,u^{-1} = 1$, subtracting $D(u^{-1}) = u^{-1}D_+ + u D_- + D_0$ from $D(u) = u D_+ + u^{-1}D_- + D_0$ cancels $D_0$ and leaves $(u - u^{-1})(D_+ - D_-)$, while $D(u) - 2D(1) + D(u^{-1}) = (u + u^{-1} - 2)(D_+ + D_-)$ with $(u + u^{-1} - 2)u = u^2 + 1 - 2u = (u - 1)^2$. Multiplying $(z\mathbf{1} - D(u^{-1})) - (z\mathbf{1} - D(u)) = D(u) - D(u^{-1})$ on the left by $G_u$ and on the right by $G_{u^{-1}}$ gives $G_u - G_{u^{-1}} = (u - u^{-1})\,G_u J_{\mathrm{loop}} G_{u^{-1}}$ by associativity, and cyclicity of the matrix trace gives $\mathrm{tr}(G_1 J_{\mathrm{loop}} G_1) = \mathrm{tr}(G_1^2 J_{\mathrm{loop}})$.

*Item 2.* Splitting the index $k = 0$ from $\{0, \dots, N\}$ gives $(\lambda_0 - \lambda_0)^2 = 0$ on the initial summand. On $\lambda_k = \lambda_0 + k\Delta$ with $z - \lambda_k = \Gamma_0$, each activated summand is $x^{k-1}(k\Delta)^2 \Gamma_0^{-1} = (\Delta^2/\Gamma_0)\,k^2 x^{k-1}$.

*Item 3.* Induct on $N$. At $N = 0$ the sum is empty and $(1 + x) - x^0(1 + x) = 0$. Assuming the identity for $N$, adding $(1 - x)^3(N + 1)^2 x^N$ to the right-hand side factors out $-x^N$ times
$$
\Bigl((N + 1)^2 - (2N^2 + 2N - 1)x + N^2 x^2\Bigr) - (1 - 3x + 3x^2 - x^3)(N + 1)^2 = x\Bigl((N + 2)^2 - \bigl(2(N + 1)^2 + 2(N + 1) - 1\bigr)x + (N + 1)^2 x^2\Bigr),
$$
closing the induction over any commutative ring $R$. Over a field $K$, substituting $x = q^{-1}$ into $\mathcal{M}_1(x) = (1 + x)/(1 - x)^3$ gives $(1 + q^{-1})/\hbar_q^3$ and $q\,\mathcal{M}_1(q^{-1}) = (1 + q)/\hbar_q^3$, while $1 - q^{-2} = (1 - q^{-1})(1 + q^{-1})$ gives $\mathcal{M}_1(q^{-1})/\mathcal{M}_1(q^{-2}) = (1 + q^{-1})^4/(1 + q^{-2})$. The values at the input $q_0$ quoted after the statement are an evaluation of these closed forms and are not part of the proof.

*Item 4.* In $K$, $(I_0^2\,\mathcal{M}_{\mathrm{spec}})$ is a nonzero common factor in numerator and denominator of $\Delta B_A / \Delta B_2$ and cancels identically.
