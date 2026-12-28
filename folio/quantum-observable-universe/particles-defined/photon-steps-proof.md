The weights of a passage form a $2 \times 2$ matrix, with rows for the first meeting and columns for the second. If the two meetings are independent, the matrix is a column times a row, and such a matrix has determinant $0$.

**Item 1.** Expand the product. The four terms are $a_0b_0\mathbf{1}$, $a_1b_0\sigma_0$, $a_0b_1\sigma_1^{-1}$ and $a_1b_1\sigma_0\sigma_1^{-1}$, which are the terms of the passage with weights $a_ib_j$.

**Item 2.** The matrix $ab^{\mathsf T} + a'b'^{\mathsf T}$ is the product of the matrix with columns $a, a'$ and the matrix with rows $b, b'$. The determinant is multiplicative, and the two factors have determinants $\operatorname{vol}(a, a')$ and $\operatorname{vol}(b, b')$. For one step take $a' = 0$: then $\operatorname{vol}(a, 0) = 0$.

**Item 3.** Split $M$ into its rows. The first row is the step with $a = (1, 0)$ and $b = (M_{00}, M_{01})$, and the second is the step with $a' = (0, 1)$ and $b' = (M_{10}, M_{11})$. In words: either nothing happens at the first meeting, or the crossing does, and each case has its own outcome at the second.

**Item 4.** The determinant of $M_\varphi$ is $(1 + h\varphi_1)\varphi_{01} - \varphi_1\varphi_0 = \varphi_{01} - (\varphi_0 - h\varphi_{01})\varphi_1$. If $M_\varphi$ is a single step, this is $0$ by item 2. Conversely, suppose it is $0$ and put $a = (1,\, \varphi_0 - h\varphi_{01})$ and $b = (1 + h\varphi_1,\, \varphi_1)$. Then $a_0b_0$ and $a_0b_1$ are the first row of $M_\varphi$, and $a_1b_1 = \varphi_{01}$ is the assumption. The last entry is $a_1b_0 = (\varphi_0 - h\varphi_{01}) + h\,a_1b_1 = \varphi_0$. So $M_\varphi = ab^{\mathsf T}$, over any commutative ring and without division. $\square$
