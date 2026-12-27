*(a)* We have $\det(q - e_1) = q(q - d) = -1$ and $\det(q^{-1} - e_2) = q^{-1}(q^{-1} - d) = -1$, so $\det V = 1$. Since $\operatorname{tr} e_1 = \operatorname{tr} e_2 = d$ and $\operatorname{tr}(e_1e_2) = 1$,
$$
  \operatorname{tr} V = 2 - q\,d - q^{-1}d + 1 = 3 - d^2 = 1 - q^2 - q^{-2}.
$$
This is $-(1 + (q - q^{-1})^2)$, which is negative.

*(b)* A combination $\sum c_ib_i$ with $c_i \ge 0$ and $\operatorname{tr} b_i \ge 0$ has nonnegative trace. By (a) $V$ has negative trace. The matrices $1, e_1, e_2, e_1e_2, e_2e_1$ have the traces $2, d, d, 1, 1$. For the second basis, $\operatorname{tr} C_i = 2d - d = d$ and $\operatorname{tr}(C_1C_2) = 2d^2 - 2d^2 + 1 = 1$, and the same for $C_2C_1$. On $K^2$ we have $C_1 = \binom{-1}{d}\,(0 \;\; 1)$ and $C_2 = \begin{pmatrix} d & 0 \\ -1 & 0 \end{pmatrix}$. The number $(0 \;\; 1)\,C_2\binom{-1}{d}$ is $1$, so $C_1C_2C_1 = C_1$. So the last element acts as $0$. All these traces are nonnegative, since $d > 0$.

*(c)* By the Cayley–Hamilton theorem and $\det V = 1$, $V^2 = (\operatorname{tr} V)V - 1$. So $\operatorname{tr}V^2 = (\operatorname{tr} V)^2 - 2$ and $\operatorname{tr} V^3 = (\operatorname{tr} V)^3 - 3\operatorname{tr} V$. Put $\operatorname{tr} V = -c$. $\square$
