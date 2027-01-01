The form $\lambda$ is well defined because the coefficients $a, b, c, d$ of an element of $H_4$ are unique: the isomorphism of [Sweedler's algebra as a jet](#prop:sweedler-noncommutative-jet) sends $a + bG + cX + dGX$ to a pair from which all four coefficients can be read off, and $\lambda$ is defined as the coefficient of $g \otimes g$ in the second entry. (Coefficients in $A = k[\mathbb{Z}/2]$ and in $A \otimes_k A$ are unique because $A$ is free on $1, g$, so $A \otimes_k A$ is free on the four products of these.)

*Part 1.* Multiply out $xy$ with the multiplication table of the basis elements: $G^2 = 1$, $X^2 = 0$, $XG = -GX$, $G \cdot GX = X$, $X \cdot GX = 0$, $GX \cdot G = -X$, $GX \cdot X = 0$, $GX \cdot GX = 0$. The products that contribute to the coefficient of $GX$ are $1 \cdot GX$, $G \cdot X$, $X \cdot G = -GX$ and $GX \cdot 1$, with coefficients $ad'$, $bc'$, $-cb'$ and $da'$.

*Part 2.* Take $y$ to be $1$, $G$, $X$, $GX$ in turn. By part 1, $\lambda(xy)$ is then $d$, $-c$, $b$, $a$. If all four vanish, $x = 0$. On the other side, taking $x$ to be $1$, $G$, $X$, $GX$ gives $d'$, $c'$, $-b'$, $a'$, and the same conclusion holds for $y$.

*Part 3.* The elements $-G$ and $-X$ satisfy the three defining relations, so $\nu$ is a well-defined algebra map; it fixes $1$ and $GX$ and negates $G$ and $X$, so $\nu \circ \nu$ is the identity. With $\nu(x) = a - bG - cX + dGX$, part 1 gives
$$
  \lambda(y\,\nu(x)) = a'd + b'(-c) - c'(-b) + d'a = ad' + bc' - cb' + da' = \lambda(xy).
$$

*Part 4.* This is part 1 with $x = G$, $y = X$ and with $x = X$, $y = G$.

*Part 5.* Let $\mu$ be symmetric. From $G \cdot GX = X$ and $GX \cdot G = -X$, symmetry gives $\mu(X) = \mu(G \cdot GX) = \mu(GX \cdot G) = -\mu(X)$, so $2\mu(X) = 0$ and $\mu(X) = 0$ because $2$ is a unit. In the same way $\mu(GX) = \mu(X \cdot G) = -\mu(GX)$ gives $\mu(GX) = 0$. Since $X \cdot X = 0$ and $GX \cdot X = 0$, the value $\mu(yX)$ vanishes for $y$ equal to each of $1, G, X, GX$, hence for every $y$. Finally $X \neq 0$, because $\lambda(GX) = 1 \neq 0$ in a nontrivial ring while $GX = G \cdot X$ would be $0$ if $X$ were. So $X$ is a nonzero element of the radical of $\mu$, and $\mu$ is degenerate.
