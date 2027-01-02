
We write $\zeta = z^{-1}$, $\zeta' = (1 - z)^{-1}$ and $\zeta'' = (z (z - 1))^{-1}$. These are the derivatives of $\log z$, $\log z'$ and $\log z''$ by $z$. So $G_i \zeta_i + G_i' \zeta_i' + G_i'' \zeta_i''$ is what we get when we take the logarithm of an equation and its derivative by $z_i$. Nothing below needs a logarithm; the word only explains where the identities come from.

**Another form of the value.** From $z'' + z^{-1} = 1$ we get
$$
  z z''\, (G \zeta + G' \zeta' + G'' \zeta'') = G z'' - G' + G'' z^{-1} = (G - G')\, z'' + (G'' - G')\, z^{-1} .
$$
Also $\zeta' = -(z z'')^{-1}$ and $\zeta'' = (z^2 z'')^{-1}$, so for $f + f' + f'' = 1$ we have $\zeta^{f} (\zeta')^{f'} (\zeta'')^{f''} = \pm\, z^{-1 - f''} (z'')^{f - 1}$. Hence
$$
  \delta = \pm \det\bigl( G \operatorname{diag} \zeta + G' \operatorname{diag} \zeta' + G'' \operatorname{diag} \zeta'' \bigr) \Big/ \prod_i \zeta_i^{f_i} (\zeta_i')^{f_i'} (\zeta_i'')^{f_i''} . \tag{1}
$$
If $z'$ takes the part of $z$ in one tetrahedron, then its $\zeta, \zeta', \zeta''$ are all multiplied by the same unit $(1 - z)^2$. The determinant gets this factor once, and so does the product, because $f + f' + f'' = 1$. So new numbers do not change the values.

**Row operations.** Two kinds of rows can be added to an equation without changing the determinant in (1). The first is a multiple of the row $(1, 1, 1)$ of one tetrahedron, since $\zeta + \zeta' + \zeta'' = 0$; it belongs to $z z' z'' = -1$. The second is a multiple of another equation in the array. Each edge can be left out instead of any other, because the sum of the rows of all edges is $(2, 2, 2)$ in every tetrahedron. So the set of values does not depend on the edge that is left out. If we move the curve across a vertex of the link, its row changes by $\pm$ the row of an edge and by rows $(1,1,1)$, in such a way that the sum with a flattening stays $0$. If we turn its direction around, its row changes the sign. So an isotopy or the other direction keeps the values.

**The 2–3 move.** Let $w_0 = z y$, $w_1 = z' y''$ and $w_2 = z'' y'$ be the shapes at the new edge. Their product is $(z z' z'')(y y' y'') = 1$, which is the equation of the new edge. The other shapes of the three tetrahedra satisfy
$$
  w_1' = y\, (z')^{-1}\, w_0' , \qquad w_2' = z\, (y')^{-1}\, w_0' ,
$$
and it follows that at each of the nine outer edges the product of the shapes is the same before and after the move. So all equations of the edges hold after the move if they hold before it. The relations also show that the three new tetrahedra have shapes as soon as $1 - w_0$ is a unit. This is the part of item 3 on edges. In the same way $x$ is fixed in a 0–2 move: the equation of one half of the divided edge contains, apart from shapes of the old tetrahedra, only the shape $x$ and pairs of angles side by side with the product $1$.

Now we compare the determinants. We do not leave out the new edge. After the move there is one more equation, that of the new edge, and one more shape. We write the derivatives by $w_0, w_1, w_2$ in the directions of $z$ and $y$ and in the third direction $(w_0, 0, 0)$, in which the row of the new edge has the entry $1$. In the first two directions, the rows of all old equations become the old rows, and the row of the new edge becomes zero, because the product $w_0 w_1 w_2$ is constant. So the determinant after the change of variables is, up to the sign, the old one. The change of variables itself has the determinant
$$
  \kappa = -\,\frac{z' y'}{w_0\, w_0'} ,
$$
so $\kappa \cdot \det_{\text{new}} = \pm \det_{\text{old}}$.

A flattening $f$ after the move gives one before the move: at an angle that the new edge divides, we add the integers of the two parts, and at the other tetrahedra nothing changes. Every flattening before the move comes from one after the move in this way. A computation with the relations above gives the same factor for the products:
$$
  \kappa \cdot \prod \zeta^{f} \Big|_{\text{new}} = \pm \prod \zeta^{f} \Big|_{\text{old}} .
$$
We divide and use (1). The values are the same.

**The 0–2 move.** The new edge is one edge of each new tetrahedron and touches no other one, so the shapes there are $x$ and $x^{-1}$. An oriented triangulation whose cusp is one torus has at least two tetrahedra, so at least two edges. So we can leave out an edge that is not divided. The old edge, along which the faces were opened, is divided into two edges. Their rows are $P$ and $Q$ on the old tetrahedra, and $P + Q$ is the row of the old edge. There are two more equations and two more shapes than before. We add a multiple of the column of one new tetrahedron to that of the other, such that the row of the new edge has only one entry left, and expand along this row. In the other new column only the two halves have an entry, and these are opposite to each other. We add one of the two rows to the other, which gives the row $P + Q$, and expand along the column. The result is the old determinant up to the sign.

Let $f$ be a flattening after the move, and let $P$ belong to the half at the new tetrahedron of shape $x$, and let $m$ be the sum of its integers at the angles $x'$ and $(x^{-1})''$, which lie side by side at an outer edge. At the angles $x''$ and $(x^{-1})'$ the sum is then $-m$. The products of the $\zeta$ differ by $\pm x^{\pm m}$. If $m = 0$, we are done. If not, the restriction of $f$ to the old tetrahedra is not a flattening: at an outer edge, where the new tetrahedra lie side by side, and for a curve that crosses the opened faces, its sum is off by a multiple of $m$. We change the restriction of $f$ to the old tetrahedra: we subtract $m$ times the integers that are dual to the row $P$ for the form
$$
  \sum_i \det \begin{pmatrix} 1 & 1 & 1 \\ a_i & a_i' & a_i'' \\ b_i & b_i' & b_i'' \end{pmatrix} .
$$
The full rows of all equations after the move are orthogonal to each other for this form, by Neumann and Zagier \cite{neumann-zagier1985}. So on the old tetrahedra the pairing of $P$ with the row of another edge or of the curve is minus the pairing of the two full rows on the new tetrahedra. This is what corrects the sums, and we get a flattening of the old triangulation again. Its product of the $\zeta$ differs from that of the restriction of $f$ by the value of $P$ at the shapes to the power $\pm m$, up to the sign. This value is $x^{\pm 1}$, by the equation of the half $P$, and the two factors cancel. Conversely every flattening before the move is the restriction of one after the move with $m = 0$.

**The curve.** The changed part of the triangulation meets the link in a few discs, and a curve passes through them in short pieces. For each piece before a 2–3 or a 0–2 move there is one after the move with the same ends and the same rotation number. There are finitely many cases, and the computer checks all of them. The row of the new curve is then the old row, carried over as the rows of the edges are, plus $\alpha$ times the row of the new edge and $\beta_i$ times the row $(1, 1, 1)$ of the tetrahedron $i$, and for a 0–2 move a part at the outer edges of the two new tetrahedra, where the two contributions cancel in the equation and in the determinant. The equal rotation number says $2 \alpha + \sum_i \beta_i = 0$. So the sum with a flattening stays $0$, for a 0–2 move after the correction for $m$ above, and the determinants stay as they are, by the row operations. This gives the rest of item 3, and with the two sections above item 1.

**Item 2.** By Theorem 1.3 of Dimofte and Garoufalidis, which is checked here over every commutative ring in which $2$ is a unit, two sets of choices for the same solution give invariants that differ by a factor with square $1$. We use it for $S$ and for $S'$, and item 1 between them.

**Item 4.** For the shape $\omega$ we have $\omega' = \omega'' = \omega$ and $\omega^6 = 1$. All exponent sums are $6$ for the edges and $0$ for the meridian, so the equations hold, and a direct computation gives the value $1 - 2\omega$. In (a) the exponent sums of the four equations, with the sign $-1$ for the third tetrahedron, are multiples of $6$. In (b) the three shapes at the new edge are all $\omega^2 = \omega - 1$. We have
$$
  1 - \omega^2 = 2 - \omega , \qquad (2 - \omega)(1 + \omega) = 3 , \qquad 1 - \omega^{-2} = 1 + \omega .
$$
If $3$ is a unit, then $1 - \omega^2$ is a unit, and the shapes are $\omega^2$, $\tfrac13 (1 + \omega)$ and $1 + \omega$. By item 3 they solve the equations. Conversely, if the three tetrahedra have shapes, then $2 - \omega$ and $1 + \omega$ are units, and so is their product $3$. $\blacksquare$
