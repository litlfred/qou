Every item follows from one fact: conjugating by the diagonal matrix $K^{-1}$ scales the entry in row $i$, column $j$ by $K_{ii}^{-1} K_{jj}$. On the diagonal that factor is $q^{-1} q = 1$. Off the diagonal it is $q^{-2}$ in row 1, column 2 and $q^{2}$ in row 2, column 1. This is item 2.

*Item 1.* The ordinary trace is cyclic, $\operatorname{tr}(K x y) = \operatorname{tr}(y K x)$, and $y K = K\,(K^{-1} y K) = K\,\nu(y)$. Hence $\tau(x y) = \operatorname{tr}(K\,\nu(y)\,x) = \tau(\nu(y)\,x)$. The quantum trace fails to be cyclic exactly by moving $y$ past $K$, and $\nu$ records that move.

*Item 3.* By item 2, $\nu(y) = y$ forces $(q^{-2} - 1)\,y_{12} = 0$ and $(q^{2} - 1)\,y_{21} = 0$. If $q^4 \neq 1$ then $q^2 \neq 1$, and also $q^{-2} \neq 1$, since $q^{-2} = 1$ would give $q^2 = q^2 q^{-2} = 1$. In a domain both off-diagonal entries therefore vanish. Conversely, a diagonal matrix is fixed by item 2.

*Item 4.* The unit is diagonal, so it is fixed by item 2. For the counit, $\tau(\nu(y)) = \operatorname{tr}(K K^{-1} y K) = \operatorname{tr}(y K) = \tau(y)$.

*Item 5.* $\tau(1) = q + q^{-1}$, and $\tau(\operatorname{diag}(q^{-1}, -q)) = q\,q^{-1} - q^{-1} q = 0$. $\square$
