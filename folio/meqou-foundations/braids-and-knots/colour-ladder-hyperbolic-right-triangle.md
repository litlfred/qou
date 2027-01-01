*Let $\lambda > 0$, $q = e^{\lambda}$, $Q = q^{2}$ and $k \ge 1$, and let $c_k = (Q-1)(Q^{k+1}+1)/((Q+1)(Q^{k+1}-1))$ be the number of :ref[prop:colour-ladder-massive-kenyon-chain]. Then*
$$
c_k = \frac{\tanh\lambda}{\tanh((k+1)\lambda)}, \qquad 0 < c_k < 1 ,
$$
*so $\beta_k = \arccos c_k$ lies in $(0, \pi/2)$. In the hyperboloid model of the hyperbolic plane there is a right triangle with a leg of length $\lambda$ and hypotenuse $(k+1)\lambda$ whose angle at the end of that leg (away from the right angle) is $\beta_k$.*

**Proof.** *The number.* At $q = e^{\lambda}$ one has $\tanh y = (e^{2y} - 1)/(e^{2y} + 1)$, so $\tanh\lambda = (Q-1)/(Q+1)$ and $\tanh((k+1)\lambda) = (Q^{k+1}-1)/(Q^{k+1}+1)$; their quotient is $c_k$. Since $Q > 1$ and $k \ge 1$, $Q^{k+1} > Q$; the numerator and denominator of $c_k$ are positive and their difference is $2(Q^{k+1} - Q) > 0$, so $0 < c_k < 1$ and $\arccos c_k \in (0, \pi/2)$.

*The triangle.* Work in $\mathbb R^{3}$ with the Minkowski form $\langle x, y\rangle = x_0y_0 - x_1y_1 - x_2y_2$; the hyperbolic plane is the sheet $\langle x, x\rangle = 1$, $x_0 > 0$, the distance satisfies $\cosh d(x,y) = \langle x, y\rangle$, and the angle at a point $p$ between the directions to $x$ and $y$ is measured by the tangent vectors $t_x = x - \langle x, p\rangle p$, $t_y = y - \langle y, p\rangle p$, which have $\langle t, t\rangle < 0$: its cosine is $-\langle t_x, t_y\rangle / \sqrt{\langle t_x, t_x\rangle\langle t_y, t_y\rangle}$. Take $C = (1, 0, 0)$, $B = (\cosh\lambda, \sinh\lambda, 0)$, so $d(C, B) = \lambda$, and $A = (a_0, 0, \sqrt{a_0^{2} - 1})$ with $a_0 = \cosh((k+1)\lambda)/\cosh\lambda \ge 1$. A direct computation, valid over any commutative ring once $\cosh^{2} - \sinh^{2} = 1$ is imposed, shows that the tangents at $C$ towards $B$ and $A$ are orthogonal (the right angle), that $\langle A, B\rangle = a_0\cosh\lambda = \cosh((k+1)\lambda)$ (Pythagoras, $\cosh c = \cosh a\cosh b$, so the hypotenuse is $(k+1)\lambda$), and that at $B$
$$
-\langle t_C, t_A\rangle = a_0 \sinh^{2}\lambda, \qquad \langle t_C, t_C\rangle\langle t_A, t_A\rangle = \sinh^{2}\lambda\,\sinh^{2}((k+1)\lambda).
$$
The cosine of the angle at $B$ is therefore $a_0\sinh\lambda/\sinh((k+1)\lambda) = \tanh\lambda/\tanh((k+1)\lambda) = c_k$, which is the classical law $\cos B = \tanh(\text{adjacent leg})/\tanh(\text{hypotenuse})$ for hyperbolic right triangles. $\square$
