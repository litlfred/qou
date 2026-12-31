Let $R$ be a commutative ring. Take $u_U, L_U, L_R \in R$ and slope triples $e = (e_1, e_2, e_3)$, $f = (f_1, f_2, f_3) \in R^3$, write $e_{ij} := e_i - e_j$, $f_{ij} := f_i - f_j$ and $\det(e, f) := e_{32} f_{21} - e_{21} f_{32}$, and set
$$
u_i := u_U + e_i L_U + f_i L_R \quad (i = 1, 2, 3), \qquad \mathcal{N}_W := 3 u_2, \qquad \mathcal{D}_W := 5 u_1 + 3 u_2 .
$$

1. *Two-stage B-test law.* $(5 e_{21} + 8 e_{32})\,\mathcal{N}_W = 15 e_{21} u_3 + 3 e_{32} \mathcal{D}_W + 15 \det(e, f)\, L_R$. Neither $u_U$ nor $L_U$ appears.
2. *The unification log is an output.* $e_{32} L_U = (u_3 - u_2) - f_{32} L_R$.
3. *Triplet-seesaw Left--Right content over two light doublets.* Take the setting of item 1 with the thirty-fold cleared slopes $e = (42, -70, -210)$ and $f = (126, -90, -210)$, and write the two logs as $t_U, t_R$ in place of $L_U, L_R$, so that $u_i = u_U + e_i t_U + f_i t_R$. With $3 u_{\mathrm{EM}} := 5 u_1 + 3 u_2$,
$$
12 u_2 = 4 u_3 + 3 u_{\mathrm{EM}} - 600\, t_R .
$$

Read with the conventions of [the two-stage Weinberg theorem](#thm:two-stage-weinberg-chiral-threshold-rg), $u_i$ are the inverse gauge couplings at $M_Z$ (hypercharge in grand-unified normalisation), $\mathcal{D}_W = 3\alpha_{\mathrm{EM}}^{-1}$, $u_3 = \alpha_s^{-1}$, and the cleared log is $t_R = \ell_R/30$ with $\ell_R := \ln(M_R/M_Z)/2\pi$ (likewise $t_U = \ell_U/30$ for the log $\ell_U$ of the stage above $M_R$). Wherever $2$, $3$ and $u_{\mathrm{EM}}$ are invertible (so that $4$ and $3u_{\mathrm{EM}}$ are units; for instance over a field of characteristic $0$ with $u_{\mathrm{EM}} \neq 0$), item 3 then says
$$
\sin^2\theta_W(M_Z) = \frac{\mathcal{N}_W}{\mathcal{D}_W} = \frac14 + \frac{\alpha_s^{-1} - 5 \ell_R}{3\,\alpha_{\mathrm{EM}}^{-1}},
$$
where $5\ell_R = 150\, t_R$ because $30 t_R = \ell_R$ (writing $t_R = \ell_R/30$ also needs $30$ invertible),
so for this content the Weinberg ratio at $M_Z$ is fixed by $\alpha_{\mathrm{EM}}$, $\alpha_s$ and the intermediate scale $M_R$ alone; the unification scale $M_U$ and the unified coupling do not enter. With $f = 0$ item 1 is the single-stage B-test of grand unification \cite{giveon-hall-sarid1991,giunti-kim-lee1991}, $\sin^2\theta_W = (3B + 5\alpha_{\mathrm{EM}}/\alpha_s)/(8B + 5)$ with $B = e_{32}/e_{21}$; the intermediate-stage form belongs to the analyses of intermediate scales in unified models \cite{deshpande-keith-pal1993,lindner-weiser1996,bertolini-diluzio-malinsky2009} and of the uncertainties of coupling unification \cite{langacker-polonsky1993}, and the content of item 3 is the $D$-parity Left--Right seesaw model \cite{mohapatra-senjanovic1980,chang-mohapatra-parida1984}. The proposition does not fix $M_R$: no proved statement of the paper selects the rung $k_R$ in $M_R = M_Z (q_0^2 - 1)^{-k_R}$, and each rung moves the value by about $-0.0030$.

*Volume 0 core:* Standard Model specialization of Volume 0 [two-stage affine elimination for the split norm ratio](#meqou-foundations:prop:two-stage-split-norm-ratio-scale-free) (reading $u_i$ as inverse gauge couplings at $M_Z$ and $\mathcal{N}/\mathcal{D}$ as $\sin^2\theta_W(M_Z)$).
