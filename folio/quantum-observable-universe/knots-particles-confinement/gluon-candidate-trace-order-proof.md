The trace of a word is found from its normal form in $H_3(q)$; the inequalities then compare five short polynomials.

*The table.* The trace is determined by $T(1) = [2]_q^2$, $T(\sigma_i) = [2]_q\,q^2$ and $T(\sigma_0\sigma_1) = T(\sigma_1\sigma_0) = q^4$. So $T(\sigma_1) = q^3 + q$. The Hecke relation gives $\sigma_0^2 = 1 + h\sigma_0$ with $h = q - q^{-1}$, hence $T(\sigma_0^2) = [2]_q^2 + h\,(q^3 + q) = q^4 + q^2 + 1 + q^{-2}$. Also $\sigma_1^{-1} = \sigma_1 - h$, so $T(\sigma_0\sigma_1^{-1}) = q^4 - h\,(q^3 + q) = q^4 - (q^4 - 1) = 1$ (`gluon_candidates_cleared_convD_traces`). The other columns are read off from the words (`gluon_candidates_combinatorial_table`).

*The order.* As $q > 1$, $1 < q^4$. Next, $q^3 + q - q^4 = q\,(q^2 + 1 - q^3) > 0$ by hypothesis. For the third inequality, multiply $T(1) - T(\sigma_1) = q^2 + 2 + q^{-2} - q^3 - q$ by $q^2 > 0$ to get $(q^2 + 1)(q^2 + 1 - q^3)$, which is positive for the same reason. Finally $T(\sigma_0^2) - T(1) = h\,(q^3 + q) > 0$.
