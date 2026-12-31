Taking pairwise differences eliminates $u_U$: $u_2 - u_1 = e_{21} L_U + f_{21} L_R$ and $u_3 - u_2 = e_{32} L_U + f_{32} L_R$. Cross-multiplying removes $L_U$:
$$
  e_{21}(u_3 - u_2) - e_{32}(u_2 - u_1)
  = (e_{21} f_{32} - e_{32} f_{21}) L_R
  = -\det(e, f)\,L_R.
$$

*Item 1.* Since $15 u_1 = 3 \mathcal{D} - 3 \mathcal{N}$ and $15 u_2 = 5 \mathcal{N}$, multiplying the cross-eliminated relation by $-15$ and substituting gives
$$
  (5 e_{21} + 8 e_{32})\,\mathcal{N} - 15 e_{21} u_3 - 3 e_{32} \mathcal{D} = 15 \det(e, f)\,L_R,
$$
which holds identically in every commutative ring $R$.

*Item 2.* Rearranging $u_3 - u_2 = e_{32} L_U + f_{32} L_R$ gives $e_{32} L_U = (u_3 - u_2) - f_{32} L_R$.

*Item 3.* Substituting $u_1 = u_U + 42 t_U + 126 t_R$, $u_2 = u_U - 70 t_U - 90 t_R$, and $u_3 = u_U - 210 t_U - 210 t_R$ gives $3 u_{\mathrm{sum}} = 8 u_U + 360 t_R$ (since $5 \cdot 42 + 3 \cdot (-70) = 0$) and $12 u_2 - 4 u_3 = 8 u_U - 240 t_R$ (since $12 \cdot (-70) - 4 \cdot (-210) = 0$), whence $12 u_2 = 4 u_3 + 3 u_{\mathrm{sum}} - 600 t_R$. $\square$
