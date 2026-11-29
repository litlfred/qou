**Item 1.** On $V_{(2,1)}$ take $\sigma_0 = \begin{pmatrix} q & 1 \\ 0 & -q^{-1}\end{pmatrix}$ and $\sigma_1 = \begin{pmatrix} -q^{-1} & 0 \\ 1 & q\end{pmatrix}$. Both satisfy $\sigma^2 = h\sigma + 1$, and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$, so this is the block up to equivalence. With $\sigma_1^{-1} = \sigma_1 - h$, a direct computation gives $\operatorname{tr} V = -(1+h^2)$ and $\det V = 1$. Cayley–Hamilton then gives $V^2 + (1+h^2)V + 1 = 0$. On the one-dimensional blocks $\sigma_0$ and $\sigma_1$ act by the same scalar, so $V = 1$. Multiplying the quadratic relation by $V - 1$ gives $V^3 + h^2V^2 - h^2V - 1 = 0$ on every block, and so in $H_3(q)$ whenever it is semisimple.

**Item 2.** Induct on $k$. If $X^k = A_k + B_kX + C_kX^2$, then
$$X^{k+1} = A_kX + B_kX^2 + C_kX^3 = C_k + (A_k + xC_k)X + (B_k - xC_k)X^2,$$
which is the recurrence defining the triple.

**Item 3.** Expand each of $X^a$, $Y^b$, $Z^c$ by item 2 and multiply out. The scalars are central, so they move to the front.

**Item 4.** Multiply $V^2 + (1+h^2)V + 1 = 0$ by $V^k$ and take traces. With $\operatorname{tr} V^0 = 2$ and $\operatorname{tr} V = -(1+h^2) = 2\cdot\left(-\tfrac{1+h^2}{2}\right)$, the sequence $\tfrac12\operatorname{tr} V^k$ obeys the Chebyshev recurrence $T_{k+2}(t) = 2t\,T_{k+1}(t) - T_k(t)$ with the same initial values. $\square$
