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

3. *Deformed family* (the family of \cite[Rem.~4.1]{lam-pylyavskyy2015}, realised there in a different presentation). Let $t \in k$, and replace $efe = e$, $fef = f$ by $efe = t\,e$, $fef = t\,f$. If $S_t = a + c + t\,abc$ is a unit, then
   $$
   u_e(a)\,u_f(b)\,u_e(c) = u_f\!\bigl(bc\,S_t^{-1}\bigr)\,u_e(S_t)\,u_f\!\bigl(ab\,S_t^{-1}\bigr).
   $$
   At $t = 1$ this is item 1. At $t = 0$ it is Lusztig's relation of total positivity, $S_0 = a + c$.

4. *Kron form.* Let $a$ and $c$ also be units. Take the star on four vertices with centre $o$, terminals $1$, $2$ and ground $0$, and arm conductances $a^{-1}$ (to $1$), $c^{-1}$ (to $2$) and $b$ (to $0$). The degree of the centre is $a^{-1} + c^{-1} + b = S\,(ac)^{-1}$, a unit with inverse $ac\,S^{-1}$. Eliminating the centre (one Schur complement of the Laplacian, Kennelly's star–mesh step) leaves conductances
   $$
   S^{-1} \text{ between } 1 \text{ and } 2, \qquad bc\,S^{-1} \text{ between } 1 \text{ and } 0, \qquad ab\,S^{-1} \text{ between } 2 \text{ and } 0 .
   $$
   These are the three parameters on the right of item 1, at the positions where they occur there.

A pair $e, f$ with $e^2 = f^2 = 0$, $efe = e$, $fef = f$ is the same thing as a pair of Temperley–Lieb generators with loop value $0$. The sign change $e \mapsto -e$, $f \mapsto -f$ takes loop value $d$ to $-d$, so at loop value $0$ it changes only the signs of the parameters.

Read as two-port transfer matrices, the left side of item 1 is a T-section: series $a$, shunt $b$, series $c$. The right side is a Π-section: shunt $bc/S$, series $S$, shunt $ab/S$. Item 1 is therefore Kennelly's star–triangle (Y–Δ) transformation \cite{kennelly1899}, written as a relation of braid shape: the generator $u_e$ appears twice on the left and $u_f$ twice on the right, as $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$, but the parameters change. The new parameters $bc/S_t$, $S_t$, $ab/S_t$ use no subtraction when $t = 0$ or $t = 1$, so for those two values the relation makes sense over a semifield of positive conductances as well as over a ring. At $t = -1$ the parameter map $(a, b, c) \mapsto (bc/S_{-1}, S_{-1}, ab/S_{-1})$ is the one of Ohm's law as a [local Yang–Baxter operator](#prop:ohm-local-yang-baxter), and a subtraction appears.
