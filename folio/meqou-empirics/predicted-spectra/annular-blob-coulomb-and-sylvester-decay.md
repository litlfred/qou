Let $R$ be a commutative ring, let $q \in R^\times$ be an invertible parameter with quantum integers $[2]_q = q + q^{-1}$ and $[3]_q = q^2 + 1 + q^{-2}$, and let $\mathcal{B}_{n,1}(\delta, \kappa_{\mathrm{blob}})$ denote an annular blob algebra over $R$ \cite{martin-saleur1994} with loop scalar $\delta \in R$, strand-$1$ boundary idempotent $b^2 = b$, Temperley--Lieb cup-cap generators $e_1, \dots, e_{n-1}$ satisfying $e_i^2 = \delta e_i$ and $e_1 b e_1 = \kappa_{\mathrm{blob}} e_1$, spectator locality $b e_i = e_i b$ for $i \ge 2$, and cyclic $R$-linear trace $\mathrm{tr}_{\mathrm{ann}}$ ([Skein-Coulomb enhancement](#rem:skein-coulomb-enhancement)).

**Proposition.** *Over every commutative ring $R$:*

1. ***Twelve-neighbour Poisson relation.*** *Let $\mathcal{N}_{12} \subset \Lambda_{\mathrm{FCC}}$ denote the twelve nearest-neighbour lattice vectors of squared Euclidean norm $2$, and let $(\Delta_{\mathrm{FCC}} G)(\mathbf{x}) = 12 G(\mathbf{x}) - \sum_{\mathbf{e} \in \mathcal{N}_{12}} G(\mathbf{x} + \mathbf{e})$ denote the twelve-neighbour discrete Laplacian over $R$. Every lattice function $G : \mathbb{Z}^3 \to R$ satisfying the point-source equation $(\Delta_{\mathrm{FCC}} G)(\mathbf{0}) = 1$ and octahedral nearest-neighbour symmetry $G(\mathbf{e}) = G(1, 1, 0)$ for all $\mathbf{e} \in \mathcal{N}_{12}$ obeys*

$$
12\,\bigl(G(\mathbf{0}) - G(1, 1, 0)\bigr) = 1,
$$

*and hence $12\bigl(c\,G(\mathbf{0}) - c\,G(1, 1, 0)\bigr) = c$ for every $c \in R$.*

2. ***Annular blob reduction.*** *In $\mathcal{B}_{9,1}(\delta, \kappa_{\mathrm{blob}})$, positive boundary winding powers collapse via $e_1 b^{k+1} e_1 = \kappa_{\mathrm{blob}} e_1$ for all $k \ge 0$, while $[2]_q^2 - 1 = [3]_q$ and $[2]_q^2 q^{-2} - [3]_q = q^{-4}(1 + q^2 - q^6)$.*

3. ***Sylvester rank-$r$ factorization.*** *For every $A \times A$ matrix $1 + K_A$ over $R$ with invertible determinant $\det(1 + K_A) \in R^\times$ and every rank-$r$ factorization $U \in R^{A \times r}$, $V \in R^{r \times A}$ ([hadron half-life](#meqou-standard-model:def:hadron-half-life)),*

$$
\det(1_A + U V) = \det(1_r + V U), \qquad \det(1_A + K_A + U V) = \det(1_A + K_A)\,\det\!\bigl(1_r + V (1_A + K_A)^{-1} U\bigr).
$$

4. ***Rank $2$.*** *For $U_2 = [u_P \mid u_N] \in R^{A \times 2}$ and $V_2 = [v_P ; -v_N] \in R^{2 \times A}$, the $2 \times 2$ Schur determinant factorizes as*

$$
\det\!\bigl(1_2 + V_2 (1_A + K_A)^{-1} U_2\bigr) = (1 + g_{PP})(1 - g_{NN}) + g_{PN} g_{NP},
$$

*where $g_{\alpha\beta} = v_\alpha^\top (1_A + K_A)^{-1} u_\beta$.*

5. ***Parity step and cuboctahedral deficit.*** *The parity functional $(1 - (Z \bmod 2) - (N \bmod 2))\Delta_{\mathrm{pair}}$ changes by $+2\Delta_{\mathrm{pair}}$ across $(Z, N) \to (Z + 1, N - 1)$ when $Z \equiv N \equiv 1 \pmod 2$, by $-2\Delta_{\mathrm{pair}}$ when $Z \equiv N \equiv 0 \pmod 2$, and by $0$ when $Z + N \equiv 1 \pmod 2$. With $N_{\mathrm{bulk}}(R_{\mathrm{sh}}) = \frac{1}{3}(10 R_{\mathrm{sh}}^3 + 15 R_{\mathrm{sh}}^2 + 11 R_{\mathrm{sh}} + 3)$ and $E_{\mathrm{tot}}(R_{\mathrm{sh}}) = 40 R_{\mathrm{sh}}^3 + 24 R_{\mathrm{sh}}^2 + 8 R_{\mathrm{sh}}$, one has $12 N_{\mathrm{bulk}}(R_{\mathrm{sh}}) - E_{\mathrm{tot}}(R_{\mathrm{sh}}) = 12(3 R_{\mathrm{sh}}^2 + 3 R_{\mathrm{sh}} + 1)$.*

6. ***Four-strand Schur complement.*** *For a block matrix on $A = A_{\mathrm{core}} + 4$ strands with invertible core block $M_{\mathrm{core}} \in R^{A_{\mathrm{core}} \times A_{\mathrm{core}}}$, the block determinant reduces to $\det M_{\mathrm{core}} \cdot \det(M_\alpha - C_{\mathrm{cpl}} M_{\mathrm{core}}^{-1} B_{\mathrm{cpl}})$ on the $4 \times 4$ Schur complement.*

The physical reading of these identities (the lattice spacing $\tfrac32\bar\lambda_\pi$, the Coulomb potential with $\alpha_{\mathrm{EM}}(q_0)$, the $A = 3$ mirror split and the nuclear $\beta^-$ and $\alpha$ transitions) is given in the remark that follows; it is not part of the statement.
