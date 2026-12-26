For item 1, substitute: the transported action sends $\chi(c)\varphi(r)$ to $\chi(c \circ \sigma)\varphi(r \circ \sigma) = \operatorname{sign}(\sigma)\chi(c)\varphi(r \circ \sigma)$. A transposition has sign $-1$.

For item 2, write $\check R$ in the basis $e_{00}, e_{01}, e_{10}, e_{11}$: diagonal entries $q, h, 0, q$, so $\operatorname{tr}\check R = 3q - q^{-1}$. The twist $h \cdot 1 - \check R$ has trace $4h - (3q - q^{-1}) = q - 3q^{-1}$. Tensoring with the identity on the third factor doubles both traces (`ktr_onFirstTwo`). The difference is $2(3q - q^{-1}) - 2(q - 3q^{-1}) = 4(q + q^{-1})$. The relations $\check R^2 = h\check R + 1$ and $\check R(h - \check R) = -1$ are `jimbo_hecke` and `jimbo_twist_inverse`.

For item 3, trace is invariant under $A \mapsto UAV$ when $VU = 1$ (`ktr_eq_of_conj`, from $\operatorname{tr}(AB) = \operatorname{tr}(BA)$). A conjugation would make the two traces equal, so their difference $4(q + q^{-1})$ would vanish.

For the rigidity step, apply $\mathrm{ev}$ to the three character sums. At $q = 1$ the table is the $S_3$ table, and the three linear equations in $m_3, m_{21}, m_{111}$ have the unique integer solution stated (`omega`). Substituting it back gives the twist's trace.
