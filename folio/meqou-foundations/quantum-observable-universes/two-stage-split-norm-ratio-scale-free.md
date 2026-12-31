Let $R$ be a commutative ring. Given $u_U, L_U, L_R \in R$ and two slope triples $e = (e_1, e_2, e_3)$, $f = (f_1, f_2, f_3) \in R^3$, write $e_{ij} := e_i - e_j$, $f_{ij} := f_i - f_j$, and $\det(e, f) := e_{32} f_{21} - e_{21} f_{32}$, and set
$$
  u_i := u_U + e_i L_U + f_i L_R \quad (i = 1, 2, 3),
  \qquad
  \mathcal{N} := 3 u_2,
  \qquad
  \mathcal{D} := 5 u_1 + 3 u_2.
$$

1. *(Two-stage scale-free elimination law.)* In $R$,
$$
  (5 e_{21} + 8 e_{32})\,\mathcal{N}
  = 15 e_{21} u_3 + 3 e_{32} \mathcal{D} + 15 \det(e, f)\,L_R.
$$
Neither the unified norm $u_U$ nor the upper-stage interval $L_U$ appears.
2. *(Upper-stage interval as an output.)* $e_{32} L_U = (u_3 - u_2) - f_{32} L_R$.
3. *(Cleared slope specialization $(42, -70, -210)$ and $(126, -90, -210)$.)* Taking $e = (42, -70, -210)$, $f = (126, -90, -210)$, and variables $t_U, t_R$ in place of $L_U, L_R$, if $3 u_{\mathrm{sum}} = 5 u_1 + 3 u_2$ then
$$
  12 u_2 = 4 u_3 + 3 u_{\mathrm{sum}} - 600\,t_R.
$$

When $f = 0$, item 1 reduces to the single-stage projective ratio relation of \cite{giveon-hall-sarid1991, giunti-kim-lee1991}. Whenever $4$ and $3 u_{\mathrm{sum}}$ are units in $R$, item 3 gives the split norm ratio $\mathcal{N}/\mathcal{D} = \tfrac14 + (u_3 - 150\,t_R)/(3 u_{\mathrm{sum}})$, independent of $u_U$ and $t_U$.
