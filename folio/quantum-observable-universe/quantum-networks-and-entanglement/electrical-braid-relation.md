Let $k$ be a commutative ring and $A$ a $k$-algebra. Let $e, f \in A$ satisfy

$$
e^2 = f^2 = 0, \qquad efe = e, \qquad fef = f,
$$

and put $u_e(a) = 1 + a\,e$ and $u_f(b) = 1 + b\,f$ for $a, b \in k$. Let $a, b, c \in k$ be such that $S = a + c + abc$ is a unit of $k$.

1. *Electrical braid relation* \cite{lam-pylyavskyy2015}:
   $$
   u_e(a)\,u_f(b)\,u_e(c) = u_f\!\bigl(bc\,S^{-1}\bigr)\,u_e(S)\,u_f\!\bigl(ab\,S^{-1}\bigr).
   $$
2. *Two-port form.* In $2 \times 2$ matrices over $k$, the matrix units $e = \left(\begin{smallmatrix} 0 & 1 \\ 0 & 0 \end{smallmatrix}\right)$ and $f = \left(\begin{smallmatrix} 0 & 0 \\ 1 & 0 \end{smallmatrix}\right)$ satisfy these relations, so item 1 holds for the transfer matrices $u_e(a)$ of a series element and $u_f(b)$ of a shunt element.

Read as two-port transfer matrices, the left side of item 1 is a T-section: series $a$, shunt $b$, series $c$. The right side is a Π-section: shunt $bc/S$, series $S$, shunt $ab/S$. Item 1 is therefore Kennelly's star–triangle (Y–Δ) transformation \cite{kennelly1899}, written as a relation of braid shape: the generator $u_e$ appears twice on the left and $u_f$ twice on the right, as $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$, but the parameters change. The new parameters $bc/S$, $S$, $ab/S$ use no subtraction, so the relation makes sense over a semifield of positive conductances as well as over a ring.
