Several blow-ups appear in this chapter, and each has its own :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}. This remark says how :refterm[Bring's surface]{#meqou-foundations:brings-surface} $\mathcal{B}$ is related to them.

**A point of the curve.** Blowing up a point of a smooth curve changes nothing: the exceptional divisor is one point, not a sphere. The branch points of the colour projection are smooth points of the [colour cubic](#prop:color-elliptic), so the curve needs no resolution.

**A point of the plane.** The colour cubic is a curve in the plane with coordinates $(X, z)$. Blowing up that plane at a branch point $z_c$ gives a sphere $\mathcal{S}_c \cong \mathbb{P}^1(\mathbb{C})$, whose points are the directions in the plane at that point. Near the branch point the curve is $z - z_c = c\,(X - X_c)^2 + \cdots$ with $c \neq 0$ ([intrinsic resolution](#rem:brings-intrinsic-resolution)), so it meets $\mathcal{S}_c$ in one point, the direction along which $z$ does not change to first order. There are six such spheres, one for each branch point.

**The vertex of the cone.** The affine cone $C(\mathcal{B})$ has one singular point, its vertex. Blowing up the vertex replaces it by the set of lines of the cone, which is $\mathcal{B}$ itself. So $\mathcal{B}$ is the exceptional divisor of its own cone, with self-intersection $-6$, the Euler number of [the link](#rem:bring-cone-link-unit-tangent-bundle).

**The two together.** The equation $\sum x_i^2 = 0$ on $\sum x_i = 0$ defines the cone of $2 \times 2$ matrices of determinant $0$. Blowing up its vertex gives $\mathbb{P}^1 \times \mathbb{P}^1$, and $\mathcal{B}$ lies in it as a curve of bidegree $(3,3)$. Each line $\{a\} \times \mathbb{P}^1$ is a sphere that meets $\mathcal{B}$ in three points, counted with multiplicity, and sending a point of $\mathcal{B}$ to the line through it is a map $\mathcal{B} \to \mathbb{P}^1$ of degree $3$. Pulled back along this map, the lines form the product $\mathcal{B} \times \mathbb{P}^1$, with $\mathcal{B}$ as the base and a sphere as each fibre.

These three points are not the three colours over $z = x_0/x_1$. The coordinates $x_0$ and $x_1$ have no common zero on $\mathcal{B}$, so $z$ has degree $6$ there, and the colour cubic is a quotient of $\mathcal{B}$ of genus one.

That the sphere $\mathcal{S}_p$ of [the state bundle](#meqou-foundations:ex:c-quantum-universe) is one of these lines is not claimed.
