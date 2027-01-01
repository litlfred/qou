*For $L$ and $M$ in a commutative ring put*
$$
  A(L, M) = M^4L^2 - (M^8 - M^6 - 2M^4 - M^2 + 1)\,L + M^4 .
$$

*(a) Let $z_0, z_1, L, M$ be elements of an integral domain with $L \ne 0$ and*
$$
  z_0z_1(1 - z_0)(1 - z_1) = 1, \qquad M^2z_0(1 - z_1) = 1, \qquad z_0(1 - z_0) = -L .
$$
*Then $A(L, M) = 0$.*

*(b) If the last equation is replaced by $L^2z_1(1 - z_1) = z_0(1 - z_0)$, then $A(L, M)\,A(-L, M) = 0$.*

*(c) $A(L, \pm1) = (L + 1)^2$. If $L$ and $M$ are units, then $L^2A(L^{-1}, M) = A(L, M)$ and $M^8A(L, M^{-1}) = A(L, M)$.*

If $L$ and $M$ are units, $A(L, M) = 0$ can be written as
$$
  L + L^{-1} = M^4 - M^2 - 2 - M^{-2} + M^{-4} .
$$

The first equation in (a) is the equation of an edge in a triangulation of the complement by two ideal tetrahedra with the shapes $z_0$ and $z_1$. The other two are the equations of the meridian and the longitude. They were written down by a program, which builds the triangulation from a braid. At $M^2 = L^2 = 1$ they are the equations in [the connector of the figure-eight knot](#meqou-standard-model:rem:vol41-from-connector). [The two tetrahedra of the complement](#cor:figure-eight-bloch-class) have the same equations with other names for the parameters. That the equations belong to the figure-eight knot is not proved here. $M$ and $L$ stand for eigenvalues of the meridian and the longitude, and the equations of a triangulation see only $M^2$ and $L^2$. In (a) no division is needed, and the proof works in every commutative ring. Part (b) gives the curve only up to the sign of $L$. The sign in (a) is the one for which the complete structure, with $z_0 = z_1$ and $z_0^2 - z_0 + 1 = 0$, has $M^2 = 1$ and $L = -1$.

*Near the complete structure.* Put $M^2 = e^u$ and $L = -e^v$ with small $u$ and $v$. Then the relation is
$$
  -\cosh v = \cosh 2u - \cosh u - 1 ,
$$
and to second order $v^2 = -3u^2$. So $v = \pm i\sqrt3\,u + \dots$, which is the constant $\tau = -i\sqrt3$ used for [the complex volume near the complete structure](#prop:figure-eight-leading-complex-volume), up to orientation.

The symmetry $L \mapsto L^{-1}$ in (c) reflects the fact that this knot is equal to its mirror image.
