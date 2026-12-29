*Let $I(m,e)$ be the [tetrahedron index](#prop:tetrahedron-index-triality), and write $[t^k]$ for the coefficient of $t^k$. For $m, e \in \mathbb{Z}$ let $J(m,e) = \sum_{c \in \mathbb{Z}} I(m-c,\,m+e-c)\,I(e-c,\,-c)$. Each power of $t$ receives finitely many non-zero terms in the sums over $c$ and $e$ below.*

*(a) If $[t^{a}]I(-c,e-c)\cdot[t^{-a}]I(e-c,-c) \ne 0$, then $e = c = a = 0$, and for these values the product is $1$.*

*(b) If $[t^{a}]I(1-c,1+e-c)\cdot[t^{-1-e-a}]I(e-c,-c) \ne 0$, then $e = -2$, $c = 0$, $a = 1$, and for these values the product is $-1$.*

*(c) So $[t^0]\sum_e J(0,e) = 1$ and $[t^0]\bigl(t\sum_e t^e J(1,e)\bigr) = -1$, and $2 \cdot 1 - (-1) = 3$.*

*(d) Let $R$ be a commutative ring with $x, q, 1 - qx^2 \in R$ invertible, and put*
$$
  \mathcal{L} = \begin{pmatrix} -1 & 0 \\[2pt] -\dfrac{1 - qx^2 - qx^3}{x(1-qx^2)} & \dfrac{qx}{1-qx^2} \end{pmatrix}, \qquad
  \mathcal{R} = \begin{pmatrix} -1 & -\dfrac{1 + x - qx^3}{1 - qx^2} \\[4pt] 0 & -\dfrac{x}{1-qx^2} \end{pmatrix} .
$$
*For every $2 \times 2$ matrix $N$ over $R$,*
$$
  (\mathcal{L}N\mathcal{R})_{11} = N_{11}, \qquad (\mathcal{L}N\mathcal{R})_{12} = \frac{(1 + x - qx^3)\,N_{11} + x\,N_{12}}{1 - qx^2} .
$$

The number $3$ in (c) is the entry $S^+(0)_{12}$ of the [figure-eight Stokes matrix](#prop:figure-eight-stokes-leading). Part (d) explains the combination. The equations of [@garoufalidis-gu-marino2023peacock] for the Stokes matrix with a fugacity $x$ give it the form $\mathcal{L}N\mathcal{R}$, where $N$ is the matrix of index series with $N_{11} = \sum_e J(0,e)x^e$ and $N_{12} = -t\sum_e J(1,e)(tx)^e$. At $q = 0$ only the terms in (a) and (b) are left, so $N_{11} = 1$ and $N_{12} = x^{-2}$. Then $S^+_{12} = (1 + x) + x\cdot x^{-2} = 1 + x + x^{-1}$, which is $3$ at $x = 1$. The relation between $S^+$ and $N$ for general $x$ rests on the source and is not proved here. At $x = 1$ the identity $S^+_{11} = N_{11}$ is [proved to all orders](#prop:figure-eight-index-stokes-entry).
