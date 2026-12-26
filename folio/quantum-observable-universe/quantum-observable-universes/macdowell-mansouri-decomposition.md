*Let $R$ be a commutative ring. For bivectors $\alpha, \beta \in \Lambda^2 R^4$ write $\alpha \wedge \beta \in R$ for the coefficient of $e_0 \wedge e_1 \wedge e_2 \wedge e_3$. A curvature is a family $F = (F^{ab})_{a<b}$ of bivectors indexed by the six pairs in $\{0, 1, 2, 3\}$. Put*

$$
\langle A, B\rangle = 4 \sum_{a<b} \epsilon_{ab\bar a\bar b}\, A^{ab} \wedge B^{\bar a\bar b},
$$

*where $\bar a < \bar b$ is the complementary pair and $\epsilon_{ab\bar a\bar b}$ the sign of the permutation $(a, b, \bar a, \bar b)$. For a coframe $e = (e^0, \dots, e^3)$ in $R^4$ let $E^{ab} = e^a \wedge e^b$ and $\det e = E^{01} \wedge E^{23}$. Then for every curvature $F$ and every $\lambda \in R$:*

1. *$\langle E, E\rangle = 24 \det e$;*
2. *$\langle F - \lambda E,\ F - \lambda E\rangle = \langle F, F\rangle - 2\lambda\,\langle E, F\rangle + 24\lambda^2 \det e$.*

*At $e = 0$ both the second and third terms vanish; at the standard coframe $\det e = 1$ and $\langle E, E\rangle = 24$.*

As a reading, this is the MacDowell–Mansouri decomposition: the quadratic density of the shifted curvature $F - \lambda\, e \wedge e$ is the Euler density $\langle F, F\rangle$, minus $2\lambda$ times the Palatini density $\langle E, F\rangle$, plus a cosmological volume term $24\lambda^2 \det e$.
