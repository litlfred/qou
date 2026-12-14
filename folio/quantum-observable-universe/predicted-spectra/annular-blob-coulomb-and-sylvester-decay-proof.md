**Discrete Poisson and annular blob identities.** Evaluating $(\Delta_{\mathrm{FCC}} G)(\mathbf{0}) = 12 G(\mathbf{0}) - \sum_{\mathbf{e} \in \mathcal{N}_{12}} G(\mathbf{e})$ under octahedral symmetry $G(\mathbf{e}) = G(1, 1, 0)$ on the twelve-element neighbour set $\mathcal{N}_{12}$ yields $12 G(\mathbf{0}) - 12 G(1, 1, 0) = 1$, and multiplying both sides by $8\pi\,\alpha_{\mathrm{EM}}(q_0)\,m_{\pi^\pm}$ gives the scaled Coulomb difference ([annular blob Coulomb holonomy and Sylvester decay](#conj:annular-blob-coulomb-and-sylvester-decay)). In $\mathcal{B}_{n,1}(\delta, \kappa_{\mathrm{blob}})$ \cite{martin-saleur1994,morrison-walker2012}, induction on $k \ge 0$ from $b^2 = b$ gives $b^{k+1} = b$, whence $e_1 b^{k+1} e_1 = e_1 b e_1 = \kappa_{\mathrm{blob}} e_1$. Applying $e_1^2 = \delta e_1$ and cyclic invariance of $\mathrm{tr}_{\mathrm{ann}}$ yields

$$
\delta\,\mathrm{tr}_{\mathrm{ann}}(e_1 b) = \mathrm{tr}_{\mathrm{ann}}(e_1^2 b) = \mathrm{tr}_{\mathrm{ann}}\!\bigl((e_1 b) e_1\bigr) = \mathrm{tr}_{\mathrm{ann}}(e_1 b e_1) = \kappa_{\mathrm{blob}}\,\mathrm{tr}_{\mathrm{ann}}(e_1),
$$

while spectator commutativity $b e_i = e_i b$ for $i \ge 2$ gives $(e_1 b e_1) e_i = \kappa_{\mathrm{blob}} e_1 e_i$ across non-adjacent strands in $\mathcal{B}_{9,1}(\delta, \kappa_{\mathrm{blob}})$. For $q \in R^\times$, expanding $(q + q^{-1})^2 = q^2 + 2 q q^{-1} + q^{-2} = q^2 + 2 + q^{-2}$ gives $[2]_q^2 - 1 = [3]_q$ and $[2]_q^2 q^{-2} - [3]_q = (1 + 2 q^{-2} + q^{-4}) - (q^2 + 1 + q^{-2}) = q^{-4}(1 + q^2 - q^6)$.

**Weinstein--Aronszajn, rank-$2$ Fermi-hop, and Schur-complement determinants.** For $U \in R^{m \times n}$ and $V \in R^{n \times m}$, consider the $(m + n) \times (m + n)$ block matrix $M = \begin{pmatrix} 1_m & U \\ -V & 1_n \end{pmatrix}$ over $R$. Left-multiplication by unitriangular block matrices gives

$$
\begin{pmatrix} 1_m & -U \\ 0 & 1_n \end{pmatrix} \begin{pmatrix} 1_m & U \\ -V & 1_n \end{pmatrix} = \begin{pmatrix} 1_m + U V & 0 \\ -V & 1_n \end{pmatrix}, \qquad \begin{pmatrix} 1_m & 0 \\ V & 1_n \end{pmatrix} \begin{pmatrix} 1_m & U \\ -V & 1_n \end{pmatrix} = \begin{pmatrix} 1_m & U \\ 0 & 1_n + V U \end{pmatrix}.
$$

Because both unitriangular factors have determinant $1$, block-triangular determinant factorization yields $\det(1_m + U V) = \det M = \det(1_n + V U)$. When $\det(1_A + K_A) \in R^\times$, Cramer's adjugate inverse $(1_A + K_A)^{-1}$ over $R$ satisfies $(1_A + K_A)(1_A + K_A)^{-1} = 1_A$, so factoring $1_A + K_A + U V = (1_A + K_A)\bigl(1_A + (1_A + K_A)^{-1} U V\bigr)$ and applying $\det\bigl(1_A + ((1_A + K_A)^{-1} U) V\bigr) = \det\bigl(1_r + V (1_A + K_A)^{-1} U\bigr)$ yields the rank-$r$ transition identity. Specializing to $r = 2$ with $U_2 = [u_P \mid u_N]$ and $V_2 = [v_P ; -v_N]$ gives

$$
1_2 + V_2 (1_A + K_A)^{-1} U_2 = \begin{pmatrix} 1 + g_{PP} & g_{PN} \\ -g_{NP} & 1 - g_{NN} \end{pmatrix},
$$

whose $2 \times 2$ determinant equals $(1 + g_{PP})(1 - g_{NN}) + g_{PN} g_{NP}$. Evaluating the parity functional $(1 - (Z \bmod 2) - (N \bmod 2))\Delta_{\mathrm{pair}}$ across $(Z, N) \to (Z + 1, N - 1)$ yields $+2\Delta_{\mathrm{pair}}$ when $Z \equiv N \equiv 1 \pmod{2}$, $-2\Delta_{\mathrm{pair}}$ when $Z \equiv N \equiv 0 \pmod{2}$, and $0$ when $Z + N \equiv 1 \pmod{2}$, while expanding $N_{\mathrm{bulk}}(R_{\mathrm{sh}}) = \frac{1}{3}(10 R_{\mathrm{sh}}^3 + 15 R_{\mathrm{sh}}^2 + 11 R_{\mathrm{sh}} + 3)$ and $E_{\mathrm{tot}}(R_{\mathrm{sh}}) = 40 R_{\mathrm{sh}}^3 + 24 R_{\mathrm{sh}}^2 + 8 R_{\mathrm{sh}}$ gives $12 N_{\mathrm{bulk}}(R_{\mathrm{sh}}) - E_{\mathrm{tot}}(R_{\mathrm{sh}}) = 12(3 R_{\mathrm{sh}}^2 + 3 R_{\mathrm{sh}} + 1)$. Finally, right-multiplying $\begin{pmatrix} M_{\mathrm{core}} & B_{\mathrm{cpl}} \\ C_{\mathrm{cpl}} & M_\alpha \end{pmatrix}$ by the unitriangular matrix $\begin{pmatrix} 1_{A_{\mathrm{core}}} & -M_{\mathrm{core}}^{-1} B_{\mathrm{cpl}} \\ 0 & 1_4 \end{pmatrix}$ clears the upper-right block and yields $\det M_{\mathrm{core}} \cdot \det(M_\alpha - C_{\mathrm{cpl}} M_{\mathrm{core}}^{-1} B_{\mathrm{cpl}})$.
