*The reflection.* Let $\pi$ reverse the order of the six factors and exchange $u$ and $d$ in each of them, and write $\bar A = \pi A\pi$. Then $\check R_i$ goes to $\bar{\check R}_i = \check R_{6-i}$: exchanging $u$ and $d$ and exchanging the two places both take $ud$ to $du$, so together they fix $ud$ and $du$ and exchange $uu$ and $dd$. Hence $\bar H = H$, $\bar P_{a,b} = P_{3-b,\,3-a}$, and
$$
  \bar C = (\check R_5\check R_4^{-1})^3(\check R_2\check R_1^{-1})^3 = C^{-1} .
$$

*(a)* Let $D = \check R_1\check R_2\check R_1\,\check R_4\check R_5\check R_4$. By the braid relation, conjugation with $D$ exchanges $\check R_1$ with $\check R_2$ and $\check R_4$ with $\check R_5$. So it takes $\check R_1\check R_2^{-1}$ to its inverse $\check R_2\check R_1^{-1}$, and likewise for the other three strands. Hence $DCD^{-1} = C^{-1} = \bar C$. The operators $\check R_1, \check R_2, \check R_4, \check R_5$ do not change the number of letters $u$ in a block, so $D$ commutes with every $P_{a,b}$. Put $Y' = D^{-1}\bar Y D$. Since $\check R_i^{-1} = \check R_i - h$, both $D$ and $D^{-1}$ are in $H$, and $Y \mapsto Y'$ is a bijection of $H$ with $1' = 1$. A trace does not change under $A \mapsto \bar A$. So
$$
  T_Y(a,b) = \operatorname{tr}(\bar P_{a,b}\,DCD^{-1}\,\bar Y) = \operatorname{tr}(\bar P_{a,b}\,C\,D^{-1}\bar YD) = T_{Y'}(3-b,\,3-a) .
$$

*(b)* $T_1(a,b)$ is the product of the traces of $(\check R_1\check R_2^{-1})^3$ on the words of three letters with $a$ letters $u$ and on those with $b$ letters $u$. By [the sector trace of the nucleon word](#prop:nucleon-word-sector-trace) each of the two is $3 - h^4(q^2 + 1 + q^{-2})$.

*(c)* The functions $T_Y$ on the four pairs form a linear space. So it is enough to find four elements $Y$ whose values form a matrix with a determinant that is not zero. This determinant is a Laurent polynomial in $q$ with rational coefficients, and it is enough that it is not zero at $q = 2$. There $T_1 = 1509^2/64^2$ on all four pairs, with $1509^2 = 2277081$. The table has the values of $1509^2\,T_Y/T_1$.

| $Y$ | $(2,2)$ | $(2,1)$ | $(1,2)$ | $(1,1)$ |
|---|---|---|---|---|
| $1$ | $2277081$ | $2277081$ | $2277081$ | $2277081$ |
| $\check R_3$ | $3194752$ | $5218376$ | $3708338$ | $3415072$ |
| $\check R_2\check R_3^{-1}$ | $-140503$ | $-431111$ | $-315299$ | $182633$ |
| $\check R_3\check R_4^{-1}$ | $2598272$ | $3959536$ | $2935084$ | $2737808$ |

The determinant of the table is $2277081 \cdot 7997435119042560 \ne 0$. $\square$
