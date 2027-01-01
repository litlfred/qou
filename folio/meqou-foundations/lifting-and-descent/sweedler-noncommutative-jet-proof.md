Write $e_{11} = 1 \otimes 1$, $e_{1g} = 1 \otimes g$, $e_{g1} = g \otimes 1$, $e_{gg} = g \otimes g$; every element of $A \otimes A$ is a combination $p\,e_{11} + q\,e_{1g} + r\,e_{g1} + s\,e_{gg}$. Since $(g \otimes 1)(1 \otimes g - g \otimes 1) = e_{gg} - e_{11}$ and $(1 \otimes g)(1 \otimes g - g \otimes 1) = e_{11} - e_{gg}$, one gets $g \cdot dg = e_{gg} - e_{11} = -\,dg \cdot g$, which is the relation needed for the map to exist.

By part 1 of [Sweedler's algebra](#prop:sweedler-hopf-algebra), every element of $H_4$ is $a + bG + cX + dGX$ for some $a, b, c, d \in k$, and the map sends it to
$$
  \bigl(a + b g,\; c\,dg + d\,g \cdot dg\bigr) = \bigl(a + b g,\; -d\,e_{11} + c\,e_{1g} - c\,e_{g1} + d\,e_{gg}\bigr).
$$

*Injective.* Since $A$ is free on $1, g$, the module $A \otimes_k A$ is free on $e_{11}, e_{1g}, e_{g1}, e_{gg}$, so coefficients in both can be compared. If the image is $0$, the first entry gives $a = b = 0$, and the second entry gives $c = d = 0$ (read off the coefficients of $e_{1g}$ and $e_{gg}$). So the element was $0$.

*Surjective.* Every element of $A$ is $a + bg$, so it remains to reach every $\omega \in \Omega^1_u(A)$. Write $\omega = p\,e_{11} + q\,e_{1g} + r\,e_{g1} + s\,e_{gg}$. Then $m(\omega) = (p + s) + (q + r) g = 0$ forces $s = -p$ and $r = -q$, so $\omega = q\,dg + s\,(g \cdot dg)$, which is the image of $qX + sGX$.

A bijective algebra map is an isomorphism of algebras.
