The four vectors are alternate corners of the cube $[-1,1]^3$, and every claim is a count of sign agreements. Two of the vectors agree in some coordinates and disagree in the others; each agreement contributes $+1$ to the dot product and each disagreement $-1$.

**The four vectors.** The sign patterns of $(\pm1, \pm1, \pm1)$ with an even number of minus signs are
$$
  u_1 = (1,1,1),\quad u_2 = (1,-1,-1),\quad u_3 = (-1,1,-1),\quad u_4 = (-1,-1,1).
$$

**Balanced sum.** In each coordinate, two of the four vectors have $+1$ and two have $-1$, so each coordinate of $u_1 + u_2 + u_3 + u_4$ is $0$.

**Squared length.** Each $u_i$ has three entries $\pm 1$, so $u_i \cdot u_i = 3$.

**Pairwise dot product.** Two distinct vectors cannot differ in exactly one coordinate or in all three: changing one sign or three signs changes the parity of the number of minus signs, and both vectors have even parity. So any two distinct $u_i, u_j$ differ in exactly two coordinates and agree in one, and $u_i \cdot u_j = 1 - 1 - 1 = -1$.

**The angle.** Hence
$$
  \cos\theta_0 = \frac{u_i\cdot u_j}{|u_i|\,|u_j|} = \frac{-1}{\sqrt3\,\sqrt3} = -\frac13 .
$$
All six pairwise distances are equal, $|u_i - u_j|^2 = 3 + 3 + 2 = 8$, so the four endpoints are the vertices of a regular tetrahedron centred at the origin, and $\theta_0$ is the angle it subtends between any two vertices.

The computation is exact. The assignment of these four directions to the two donor and two acceptor bonds of [a water molecule in ice](#def:h2o-molecular-braid) is the geometric input of the model; the bent angle that water's lone pairs produce from $\theta_0$ is a separate question. $\qquad\blacksquare$
