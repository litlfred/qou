The point of the representation is to make the abstract Coxeter group act by explicit reflections of a vector space, so that two generators which act differently cannot be equal. Two things must be checked. First, the proposed reflections satisfy the Coxeter relations, so the action exists. The relation for a pair $i, j$ only involves the two pairings $\langle \alpha_i, \cdot \rangle$ and $\langle \alpha_j, \cdot \rangle$, and the coefficient $c = \langle \alpha_i, \alpha_j \rangle$ is chosen so that the product $f_i f_j$ moves these two numbers by a matrix whose eigenvalues are the $m$-th roots of unity $\zeta_{2m}^{\pm 2}$. Second, distinct generators act differently, which is visible on a single vector.

*Involutions.* The reflection $f_i$ satisfies $\langle \alpha_i, f_i v \rangle = \langle \alpha_i, v \rangle - 2 \langle \alpha_i, v \rangle = -\langle \alpha_i, v \rangle$, so
$$
f_i(f_i v) = f_i v - 2 \langle \alpha_i, f_i v \rangle \alpha_i = v - 2\langle \alpha_i, v\rangle\alpha_i + 2\langle \alpha_i, v\rangle\alpha_i = v .
$$

*Order $m_{ij} = 2$.* Here $\zeta_4^{2} = -1$, so $\zeta_4^{-1} = -\zeta_4$ and $c = 0$. Then $f_i f_j v = v - 2\langle \alpha_j, v\rangle \alpha_j - 2\langle \alpha_i, v\rangle \alpha_i$. This is symmetric in $i$ and $j$, so $f_i f_j = f_j f_i$ and $(f_i f_j)^2 = f_i^2 f_j^2 = 1$.

*Order $3 \le m = m_{ij} < \infty$.* Write $g = f_i f_j$, $c = \langle \alpha_i, \alpha_j \rangle$, and for a vector $w$ put $x_k = \langle \alpha_i, g^{k} w \rangle$ and $y_k = \langle \alpha_j, g^{k} w \rangle$. Expanding $g$ gives
$$
g\,w = w - 2y_0\,\alpha_j - 2(x_0 - 2c\,y_0)\,\alpha_i ,
$$
so $g$ differs from the identity by a combination of $\alpha_i$ and $\alpha_j$ whose coefficients are linear in $(x_0, y_0)$, and pairing with $\alpha_i$ and $\alpha_j$ shows that $(x_k, y_k)$ evolves by the matrix $\begin{pmatrix} -1 & 2c \\ -2c & 4c^{2}-1 \end{pmatrix}$. Its trace is $4c^{2} - 2$ and its determinant is $1$, so by the Cayley–Hamilton theorem both $x_k$ and $y_k$ satisfy
$$
u_{k+2} = (4c^{2} - 2)\,u_{k+1} - u_k .
$$
With $\zeta = \zeta_{2m}$ and $\omega = \zeta^{2}$, $4c^{2} - 2 = (\zeta + \zeta^{-1})^{2} - 2 = \omega + \omega^{-1}$. The roots $\omega$ and $\omega^{-1}$ of $t^{2} - (\omega + \omega^{-1})t + 1$ are distinct, because $\omega$ is a primitive $m$-th root of unity with $m \ge 3$, so every solution has the form $u_k = a\,\omega^{k} + b\,\omega^{-k}$, and $\omega^{m} = 1$ gives $u_{k+m} = u_k$. Summing the expansion of $g$ along the orbit, $g^{m}w = w - 2S_y\,\alpha_j - 2(S_x - 2c\,S_y)\,\alpha_i$ with $S_x = \sum_{k<m} x_k$ and $S_y = \sum_{k<m} y_k$, so it remains to show $S_x = S_y = 0$. Sum the one-step rule $(x_{k+1}, y_{k+1}) = (-x_k + 2c\,y_k,\; -2c\,x_k + (4c^{2}-1)\,y_k)$ over $k < m$. By periodicity the shifted sums $\sum_{k<m} x_{k+1}$ and $\sum_{k<m} y_{k+1}$ are again $S_x$ and $S_y$, so $(S_x, S_y)$ is fixed by the matrix:
$$
2S_x - 2c\,S_y = 0, \qquad 2c\,S_x + (2 - 4c^{2})\,S_y = 0 .
$$
This system has determinant $4 - 4c^{2} = 2(2 - 2c^{2})$, and $2 - 2c^{2} = -(\zeta - \zeta^{-1})^{2}/2$ is nonzero because $\zeta^{2} \neq 1$. So $S_x = S_y = 0$. Hence $g^{m} w = w$ for every $w$. When $m_{ij} = \infty$ there is no relation to check. Together with $f_i^2 = 1$, every relation of $M$ holds, and by the presentation of $W$, $s_i \mapsto f_i$ extends to a homomorphism $\sigma \colon W \to \mathrm{GL}(E)$.

*Distinctness.* Let $i \neq j$. Then $f_i(\alpha_i) = -\alpha_i$, while $f_j(\alpha_i) = \alpha_i - 2\langle \alpha_j, \alpha_i \rangle \alpha_j$ has coefficient $+1$ on the basis vector $\alpha_i$. Since $-1 \neq 1$ in a field of characteristic zero, $f_i \neq f_j$. As $\sigma(s_i) = f_i \neq f_j = \sigma(s_j)$, it follows that $s_i \neq s_j$ in $W$. $\square$
