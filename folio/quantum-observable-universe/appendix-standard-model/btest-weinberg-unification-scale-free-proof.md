The idea is that the two unknowns one would like to avoid, the unified coupling $u_U$ and the unification log $L_U$, enter the three couplings linearly, so two linear combinations of the couplings can be chosen that do not see them. Differences remove $u_U$: $u_2 - u_1 = e_{21} L_U + f_{21} L_R$ and $u_3 - u_2 = e_{32} L_U + f_{32} L_R$. Cross-multiplying removes $L_U$:
$$
e_{21}(u_3 - u_2) - e_{32}(u_2 - u_1) = (e_{21} f_{32} - e_{32} f_{21}) L_R = -\det(e, f)\, L_R .
$$
This is the B-relation; for one stage ($f = 0$) its right side vanishes, which is the classical statement that the couplings at $M_Z$ fix the ratio $B = e_{32}/e_{21}$ \cite{giveon-hall-sarid1991}.

*Item 1.* The relation is rewritten in terms of $\mathcal{N}_W = 3u_2$ and $\mathcal{D}_W = 5u_1 + 3u_2$. Since $15 u_1 = 3\mathcal{D}_W - 3\mathcal{N}_W$, multiplying the B-relation by $-15$ and replacing $15 u_1$ and $15 u_2 = 5\mathcal{N}_W$ gives
$$
(5 e_{21} + 8 e_{32})\,\mathcal{N}_W - 15 e_{21} u_3 - 3 e_{32} \mathcal{D}_W = 15 \det(e, f)\, L_R ,
$$
which is item 1. Every step is an identity of polynomials in the entries, so it holds in any commutative ring; in the Lean proof `ring` checks the expanded form directly.

*Item 2.* It is the second difference above, solved for the $L_U$ term: $e_{32} L_U = (u_3 - u_2) - f_{32} L_R$. Once $u_2, u_3$ and $L_R$ are given, $L_U$ is determined whenever $e_{32}$ is invertible, so $M_U$ is predicted rather than chosen.

*Item 3.* Substituting $u_1 = u_U + 42 t_U + 126 t_R$, $u_2 = u_U - 70 t_U - 90 t_R$, $u_3 = u_U - 210 t_U - 210 t_R$, the hypothesis reads $3u_{\mathrm{EM}} = 8u_U + 0\cdot t_U + 360\, t_R$. Then $12 u_2 - 4 u_3 = 8 u_U - 0 \cdot t_U - 240\, t_R$, and $3u_{\mathrm{EM}} - 600\, t_R = 8 u_U - 240\, t_R$, so the two sides agree. The coefficient of $t_U$ cancels on both sides because the triplet-seesaw slopes satisfy $5 \cdot 42 + 3 \cdot (-70) = 0$ and $12 \cdot (-70) - 4 \cdot (-210) = 0$: the stage above $M_R$ contributes nothing to $\mathcal{D}_W$ nor to $12u_2 - 4u_3$, which is exactly why $M_U$ drops out for this content. The Lean proof is the single certificate `linear_combination (-1) * hEM`.

The reading $\sin^2\theta_W = \tfrac14 + (\alpha_s^{-1} - 5L_R)/(3\alpha_{\mathrm{EM}}^{-1})$ follows by dividing item 3 by $12 u_{\mathrm{EM}}$, where $u_{\mathrm{EM}}$ is invertible, and writing $600\, t_R = 20 L_R$.
