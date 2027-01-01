The idea is that the word is a commutator, and that a trace does not see the first terms of a commutator.

*Step 1: a commutator.* Put $X = a^2$ and $Y = b^2$. By [the cube of the photon vertex](#prop:photon-vertex-cube-commutator), $(ab^{-1})^3 = XYX^{-1}Y^{-1}$.

*Step 2: the expansion.* Write $c = xy - yx$. Then $XY - YX = h^2c$, so
$$
  XYX^{-1}Y^{-1} = \bigl(YX + h^2c\bigr)X^{-1}Y^{-1} = 1 + h^2\,c\,X^{-1}Y^{-1} .
$$
From $XX^{-1} = 1$ we get $X^{-1} = 1 - h\,xX^{-1}$, and if this is used once more, $X^{-1} = 1 - hx + h^2x^2X^{-1}$. The same holds for $Y$. So
$$
  X^{-1}Y^{-1} = (1 - h\,xX^{-1})(1 - h\,yY^{-1}) = 1 - h\,(x + y) + h^2\bigl(x^2X^{-1} + y^2Y^{-1} + xX^{-1}\,yY^{-1}\bigr) .
$$
Together
$$
  (ab^{-1})^3 = 1 + h^2\,c - h^3\,c\,(x + y) + h^4\,z .
$$

*Step 3: the trace.* We have $\psi(c) = \psi(xy) - \psi(yx) = 0$. Next,
$$
  c\,(x + y) = \bigl(x\cdot yx - yx\cdot x\bigr) + \bigl(xy\cdot y - y\cdot xy\bigr),
$$
and $\psi$ is $0$ on both brackets. So only $\psi(1)$ and $h^4\psi(z)$ remain.

*The term of fourth order.* Modulo $h$ the inverses $X^{-1}$ and $Y^{-1}$ are $1$, so $\psi(z)$ is $\psi\bigl(c\,(x^2 + y^2 + xy)\bigr)$ modulo $h$. Here $\psi(c\,x^2) = \psi(xyx^2) - \psi(yx^3) = 0$ and in the same way $\psi(c\,y^2) = 0$. The last part is $\psi(c\,xy) = \psi(xyxy) - \psi(yx\cdot xy) = \psi(xyxy) - \psi(x^2y^2)$. $\square$
