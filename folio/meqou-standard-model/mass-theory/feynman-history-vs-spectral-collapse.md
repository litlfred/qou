> *General Volume 1 foundation:* The ring-first folded-walk history collapse, two-row Schur--Weyl sector identity on $H_3(R, q)$, and Gelfand--Tsetlin eigenbasis dichotomy are proved in Volume 1 ([folded-walk spectral collapse](#meqou-geometry-and-mass:thm:hecke-folded-walk-spectral-collapse)).

*Let $R$ be a commutative ring, let $q, q^{-1} \in R$ satisfy $q q^{-1} = 1$, and set $h_A = q - q^{-1}$ and $[2]_q = q + q^{-1}$.*

1. **($H_2(R, q)$ folded-history recursion vs two-eigenvalue collapse.)**
   *Define $(f_L, g_L) \in R \times R$ recursively by $(f_0, g_0) = (0, 1)$ and $(f_{L+1}, g_{L+1}) = (h_A f_L + g_L, f_L)$, encoding the permutation-basis expansion $\sigma_1^L = f_L\,\sigma_1 + g_L\,T_e$ under $\sigma_1^2 = h_A \sigma_1 + 1$. For every $L \in \mathbb{N}$, the $[2]_q^2$-cleared Markov trace at $z\,[2]_q = q^2$ satisfies*
   $$
     f_L\,q^2 [2]_q + g_L\,[2]_q^2
     \;=\;
     (q^2 + 1 + q^{-2})\,q^L + (-q^{-1})^L.
   $$

2. **($H_3(R, q)$ all-word folded-history sum vs two-row sector trace.)**
   *On the $6$-element permutation basis $\{T_e, T_{s_1}, T_{s_2}, T_{s_1 s_2}, T_{s_2 s_1}, T_{w_0}\}$ of $H_3(R, q)$ equipped with the folded-walk transitions for $\{\sigma_1^{\pm 1}, \sigma_2^{\pm 1}\}$ \cite{ram2006}, let $\mathrm{tr}_{M,\mathrm{cl}}$ denote the $[2]_q^2$-cleared Markov trace determined by $\mathrm{tr}_M(T_e) = 1$, $\mathrm{tr}_M(T_{s_i}) = z$, $\mathrm{tr}_M(T_{s_i s_j}) = z^2$, and $\mathrm{tr}_M(T_{w_0}) = h_A z^2 + z$ at $z\,[2]_q = q^2$. Let $\rho_{(3)}(\sigma_i^{\pm 1}) = q^{\pm 1}$ on $S_{(3)} = R$ and let $\rho_{(2,1)}$ be the division-free $2 \times 2$ representation on $S_{(2,1)} = R \times R$ defined by*
   $$
     \rho_{(2,1)}(\sigma_1) = \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix},
     \qquad
     \rho_{(2,1)}(\sigma_2) = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix},
     \qquad
     \rho_{(2,1)}(\sigma_i^{-1}) = \rho_{(2,1)}(\sigma_i) - h_A I_2.
   $$
   *Then the three-row sector $S_{(1,1,1)}$ carries weight $0$, and for every signed $3$-strand braid word $W \in \{\sigma_1^{\pm 1}, \sigma_2^{\pm 1}\}^*$ of arbitrary crossing length $L$,*
   $$
     \mathrm{tr}_{M,\mathrm{cl}}\bigl(\rho_{\mathrm{perm}}(W)\bigr)
     \;=\;
     (q^2 + q^{-2})\,\rho_{(3)}(W) + \mathrm{tr}_{S_{(2,1)}}\bigl(\rho_{(2,1)}(W)\bigr).
   $$
   *In particular, $\mathrm{tr}_{M,\mathrm{cl}}(\sigma_1 \sigma_2) = q^4$, $\mathrm{tr}_{M,\mathrm{cl}}\bigl((\sigma_1 \sigma_2)^3\bigr) = q^8 + q^4 + 2$, and for the figure-eight braid $4_1 = (\sigma_1 \sigma_2^{-1})^2$, $\mathrm{tr}_{S_{(2,1)}}(4_1) = q^4 - 2q^2 + 1 - 2q^{-2} + q^{-4}$ and $\mathrm{tr}_{M,\mathrm{cl}}(4_1) = q^4 - q^2 + 1 - q^{-2} + q^{-4}$ \cite{jones1987,wenzl1988}.*

3. **(Gelfand--Tsetlin $1 \times 1$ simultaneous eigenbasis vs non-commutative $B_3$ obstruction.)**
   *Let $J_2 = \rho_{(2,1)}(\sigma_1)^2$ and $J_3 = \rho_{(2,1)}(\sigma_2)\,\rho_{(2,1)}(\sigma_1)^2\,\rho_{(2,1)}(\sigma_2)$, and define the division-free Young seminormal vectors $v_{T_1} = (1, 0)$ and $v_{T_2} = (-1, q + q^{-1})$ in $S_{(2,1)} = R \times R$ \cite{hoefsmit1974,okounkov-vershik1996}. Then $J_2 J_3 = J_3 J_2 = \rho_{(2,1)}\bigl((\sigma_1 \sigma_2)^3\bigr) = I_2$, and*
   $$
     J_2 v_{T_1} = q^2 v_{T_1}, \quad
     J_2 v_{T_2} = q^{-2} v_{T_2}, \quad
     J_3 v_{T_1} = q^{-2} v_{T_1}, \quad
     J_3 v_{T_2} = q^2 v_{T_2}.
   $$
   *Conversely, the commutator $C = \rho_{(2,1)}(\sigma_1)\rho_{(2,1)}(\sigma_2) - \rho_{(2,1)}(\sigma_2)\rho_{(2,1)}(\sigma_1)$ equals $\begin{psmallmatrix} 1 & q + q^{-1} \\ -(q + q^{-1}) & -1 \end{psmallmatrix}$ with $\det C = q^2 + 1 + q^{-2}$: every common eigenvector $u \in R \times R$ of $\rho_{(2,1)}(\sigma_1)$ and $\rho_{(2,1)}(\sigma_2)$ satisfies $(q^2 + 1 + q^{-2})\,u = (0, 0)$, no pair of common eigenvectors spans $R \times R$ when $R$ is nontrivial, and on $4_1 = (\sigma_1 \sigma_2^{-1})^2$ the second coordinate of $\rho_{(2,1)}(4_1)\,v_{T_1}$ equals $q - q^{-1} + q^{-3}$.*
