Let $R$ be any commutative ring, let $q, q^{-1} \in R$ satisfy $q q^{-1} = 1$, and set $h_A = q - q^{-1}$ and $[2]_q = q + q^{-1}$ \cite{ram2006,jones1987,wenzl1988,hoefsmit1974,okounkov-vershik1996,feynman1948}.

1. **Two-strand folded-history collapse.** With $(f_0, g_0) = (0, 1)$ and $(f_{L+1}, g_{L+1}) = (h_A f_L + g_L, f_L)$ encoding $\sigma_1^L = f_L \sigma_1 + g_L T_e$ in $H_2(R, q)$, the $[2]_q^2$-cleared Markov trace at $z[2]_q = q^2$ satisfies $f_L q^2 [2]_q + g_L [2]_q^2 = (q^2 + 1 + q^{-2}) q^L + (-q^{-1})^L$ for every $L \in \mathbb{N}$.
2. **Three-strand two-row sector collapse.** On $H_3(R, q)$ with $\rho_{(3)}(\sigma_i^{\pm 1}) = q^{\pm 1}$ and division-free $\rho_{(2,1)}(\sigma_1) = \bigl(\begin{smallmatrix} q & 1 \\ 0 & -q^{-1} \end{smallmatrix}\bigr)$, $\rho_{(2,1)}(\sigma_2) = \bigl(\begin{smallmatrix} -q^{-1} & 0 \\ 1 & q \end{smallmatrix}\bigr)$, the three-row sector $S_{(1,1,1)}$ has weight $0$, and for every signed $3$-strand braid word $W$,

$$
  \mathrm{tr}_{M,\mathrm{cl}}\bigl(\rho_{\mathrm{perm}}(W)\bigr)
  \;=\;
  (q^2 + q^{-2})\,\rho_{(3)}(W) + \mathrm{tr}_{S_{(2,1)}}\bigl(\rho_{(2,1)}(W)\bigr),
$$

with $\mathrm{tr}_{M,\mathrm{cl}}(\sigma_1 \sigma_2) = q^4$, $\mathrm{tr}_{M,\mathrm{cl}}\bigl((\sigma_1\sigma_2)^3\bigr) = q^8 + q^4 + 2$, and $\mathrm{tr}_{M,\mathrm{cl}}\bigl((\sigma_1\sigma_2^{-1})^2\bigr) = q^4 - q^2 + 1 - q^{-2} + q^{-4}$.
3. **Gelfand--Tsetlin eigenbasis vs non-commuting braid obstruction.** The Jucys--Murphy operators $J_2 = \rho_{(2,1)}(\sigma_1)^2$ and $J_3 = \rho_{(2,1)}(\sigma_2)\rho_{(2,1)}(\sigma_1)^2\rho_{(2,1)}(\sigma_2)$ commute ($J_2 J_3 = J_3 J_2 = I_2$) and are simultaneously diagonal on $v_{T_1} = (1, 0)$ and $v_{T_2} = (-1, [2]_q)$ with eigenvalues $(q^2, q^{-2})$ and $(q^{-2}, q^2)$, whereas the commutator $C = [\rho_{(2,1)}(\sigma_1), \rho_{(2,1)}(\sigma_2)]$ has determinant $q^2 + 1 + q^{-2}$ so every common eigenvector $u$ satisfies $(q^2 + 1 + q^{-2}) u = 0$ and no common eigenbasis spans $R^2$ when $R \neq 0$.
