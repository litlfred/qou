Everything except part 6 is a computation with $2 \times 2$ integer matrices, and the whole proposition rests on one fact: the full twist goes to $-I$. Once that is known, a full twist can only multiply a trace by $-1$.

*The map.* Multiplying out, $RL^{-1} = \begin{pmatrix} 0 & 1 \\ -1 & 1 \end{pmatrix}$ and $L^{-1}R = \begin{pmatrix} 1 & 1 \\ -1 & 0 \end{pmatrix}$. Multiplying the first by $R$ on the right and the second by $L^{-1}$ on the right gives the same matrix,
$$
  RL^{-1}R = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix} = L^{-1}RL^{-1} .
$$
So $R$ and $L^{-1}$ satisfy the braid relation, which is the only relation of $B_3$, and $\sigma_0 \mapsto R$, $\sigma_1 \mapsto L^{-1}$ extends to a homomorphism. The same computation shows $\rho(\Delta) = J$. Squaring, $J^2 = \begin{pmatrix} -1 & 0 \\ 0 & -1 \end{pmatrix} = -I$, so $J^4 = I$ and $J$ has order $4$.

*Full twists.* By part 1, $\rho(\Delta^2)^k = (-I)^k = (-1)^k I$. Hence $M\,\rho(\Delta^2)^k = (-1)^k M$, and the trace is linear, so $\operatorname{tr}\bigl(M\,\rho(\Delta^2)^k\bigr) = (-1)^k\operatorname{tr} M$. Taking $M = \rho(\beta)$ and using that $\rho$ is a homomorphism gives the statement about $\beta\,\Delta^{2k}$; the sign disappears in the absolute value.

*Odd powers of the half twist.* Write $\Delta^{2k+1} = \Delta\,(\Delta^2)^k$ and apply part 2 with $M = J$: the trace is $(-1)^k \operatorname{tr} J = (-1)^k(0 + 0) = 0$.

*The figure-eight word.* $\rho(\sigma_1^{-1}) = (L^{-1})^{-1} = L$, so $\rho(\sigma_0\sigma_1^{-1}) = RL$, and
$$
  RL = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}\begin{pmatrix} 1 & 0 \\ 1 & 1 \end{pmatrix} = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix},
$$
whose trace is $2 + 1 = 3$. The bound on integer traces is the discreteness of $\mathbb{Z}$: an integer strictly greater than $2$ is at least $3$.

*Its root.* The product $(3 + s)(3 - s) = 9 - s^2 = 4$. Multiplying by $(1/2)^2$ gives $\frac{3 + s}{2} \cdot \frac{3 - s}{2} = 1$, so $\lambda$ is a unit with inverse $(3 - s)/2$; no division other than by the unit $2$ is used. Then $\lambda + \lambda^{-1} = \frac{(3 + s) + (3 - s)}{2} = \frac{6}{2} = 3$.

*Parity.* The transpositions $(0\,1)$ and $(1\,2)$ satisfy the braid relation, since both $(0\,1)(1\,2)(0\,1)$ and $(1\,2)(0\,1)(1\,2)$ equal $(0\,2)$. So $\pi$ is a homomorphism, and $\pi(\beta)$ is some element of $S_3$. There are only six, and each is checked: the identity is even and has three cycles; the three transpositions are odd and have two cycles each (one $2$-cycle and one fixed point); the two $3$-cycles are even and have one cycle. So odd, exactly two cycles and being a transposition are the same condition on an element of $S_3$, and in particular on $\pi(\beta)$. $\square$
