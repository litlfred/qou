The point is that squares of lengths add when uncorrelated displacements are added, while a skin of fixed thickness adds to the length itself.

(a) Write $x$ for $x^{(A)}$, expand $|x + y|^2 = |x|^2 + 2\,x\cdot y + |y|^2$ and take the expectation. The middle term is $2\sum_i \mathbb{E}(x_i)\,\mathbb{E}(y_i)$, because $x$ and $y$ are uncorrelated, and it vanishes because $y$ is centred. Hence $\mathbb{E}|x + y|^2 = \mathbb{E}|x|^2 + \mathbb{E}|y|^2$. Multiply by $5$ and insert the two definitions of a radius:
$$3\,c(A)^2A^{2/3} = 3\,c_0^2A^{2/3} + 5\,\mathbb{E}|y|^2.$$
The profile is the same for every $A$, so the right side of (a) is one constant.

(b) By (a) the numbers $3\bigl(c(A)^2 - c_0^2\bigr)A^{2/3}$ and $3\bigl(c(3)^2 - c_0^2\bigr)3^{2/3}$ are equal. Cancel $3A^{2/3}$, which is not zero.

(c) Write $K = \bigl(c(A)^2 - c_0^2\bigr)A^{2/3}$, the same for all $A$ by (a), and $u = A^{-1/3}$. If $c(A) = c_0 + s u$, then $(c_0 + su)^2 = c_0^2 + Ku^2$. Subtract $c_0^2$ and cancel $u$:
$$2\,c_0\,s = (K - s^2)\,u.$$
The left side is not zero, so $K - s^2 \ne 0$, and this equation determines $u$. Two mass numbers at which the laws agree therefore have the same $A^{-1/3}$, and cubing gives the same $A$.
