Let $R$ be a commutative ring. Take $u_U, L_U, L_R \in R$ and slope triples $e = (e_1, e_2, e_3)$, $f = (f_1, f_2, f_3) \in R^3$, write $e_{ij} := e_i - e_j$, $f_{ij} := f_i - f_j$, and $\det(e, f) := e_{32} f_{21} - e_{21} f_{32}$, and set
$$
  u_i := u_U + e_i L_U + f_i L_R \quad (i = 1, 2, 3),
  \qquad
  \mathcal{N}_W := 3 u_2,
  \qquad
  \mathcal{D}_W := 5 u_1 + 3 u_2.
$$

1. *(Two-stage B-test elimination law.)* $(5 e_{21} + 8 e_{32})\,\mathcal{N}_W = 15 e_{21} u_3 + 3 e_{32} \mathcal{D}_W + 15 \det(e, f)\,L_R$. Neither $u_U$ nor $L_U$ appears.
2. *(Upper-stage interval as an output.)* $e_{32} L_U = (u_3 - u_2) - f_{32} L_R$.
3. *(Thirty-fold cleared slopes $(42, -70, -210)$ and $(126, -90, -210)$.)* Taking item 1 with $e = (42, -70, -210)$ and $f = (126, -90, -210)$, and writing $t_U, t_R$ in place of $L_U, L_R$ so that $u_i = u_U + e_i t_U + f_i t_R$, with $3 u_{\mathrm{EM}} := 5 u_1 + 3 u_2$,
$$
  12 u_2 = 4 u_3 + 3 u_{\mathrm{EM}} - 600\,t_R.
$$

> **Scope.** Under inverse-coupling running conventions \cite{georgi-quinn-weinberg1974} ($u_i$ the inverse couplings at $M_Z$ with grand-unified $5/3$ normalization, $\mathcal{D}_W = 3\alpha_{\mathrm{EM}}^{-1}$, $u_3 = \alpha_s^{-1}$, and cleared log $30 t_R = \ell_R$ with $\ell_R := \ln(M_R/M_Z)/2\pi$, writing $t_R = \ell_R/30$ when $30$ is invertible), wherever $2$, $3$, and $u_{\mathrm{EM}}$ are invertible in $R$ (so $4$ and $3 u_{\mathrm{EM}}$ are units), item 3 gives
> $$
>   \frac{\mathcal{N}_W}{\mathcal{D}_W} = \frac14 + \frac{u_3 - 150\,t_R}{3\,u_{\mathrm{EM}}} = \frac14 + \frac{\alpha_s^{-1} - 5\,\ell_R}{3\,\alpha_{\mathrm{EM}}^{-1}},
> $$
> fixing the low-scale ratio from $\alpha_{\mathrm{EM}}$, $\alpha_s$, and the intermediate threshold $M_R$ alone without $M_U$ or $u_U$. At $f = 0$, item 1 is the single-stage B-test \cite{giveon-hall-sarid1991, giunti-kim-lee1991}, $\mathcal{N}_W/\mathcal{D}_W = (3B + 5 u_{\mathrm{EM}}/u_3)/(8B + 5)$ with $B = e_{32}/e_{21}$; the two-stage form belongs to intermediate-scale unification analyses \cite{deshpande-keith-pal1993, lindner-weiser1996, bertolini-diluzio-malinsky2009, langacker-polonsky1993}, and the slopes of item 3 correspond to $D$-parity Left--Right seesaw content over two light doublets \cite{mohapatra-senjanovic1980, chang-mohapatra-parida1984}. The proposition does not fix $M_R$: no proved statement of the paper selects the rung $k_R$ in $M_R = M_Z (q_0^2 - 1)^{-k_R}$, and each rung moves the value by about $-0.0030$.
