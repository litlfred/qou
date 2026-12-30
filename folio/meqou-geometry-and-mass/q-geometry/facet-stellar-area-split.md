Let $R$ be a commutative ring. For $u, v \in R^2$ write $u \cdot v = u_1 v_1 + u_2 v_2$ and $D(a, b, c) = (b - a)_1 (c - a)_2 - (b - a)_2 (c - a)_1$ (twice the signed area). For $g \in R^2$ and $k \in R$ let $\varphi(u) = g \cdot u + k$ (an affine field), and for a triangle $(a, b, c)$ put
$$
\mathcal{E}_2(a, b, c) := \big((a - c)\cdot(b - c)\big)\big(\varphi(a) - \varphi(b)\big)^2 + \big((b - a)\cdot(c - a)\big)\big(\varphi(b) - \varphi(c)\big)^2 + \big((c - b)\cdot(a - b)\big)\big(\varphi(c) - \varphi(a)\big)^2 .
$$
Over $\mathbb{R}$ with $D(a, b, c) > 0$, $\mathcal{E}_2 = 2D \cdot E$, where $E$ is the energy of $\varphi$ in the cotangent-weight network of the triangle (conductance $\tfrac12 \cot$ of the opposite angle on each side).

1. *Area additivity.* For every $p \in R^2$, $D(a, b, c) = D(p, a, b) + D(p, b, c) + D(p, c, a)$.
2. *Energy is area times squared gradient.* $\mathcal{E}_2(a, b, c) = D(a, b, c)^2 \,(g \cdot g)$. Applied to the three children $(p, a, b)$, $(p, b, c)$, $(p, c, a)$, each child carries the fraction $D(\text{child})/D(a, b, c)$ of the parent energy, for every affine field.
3. *Linear precision at the centre.* With $D_1 = D(p, a, b)$, $D_2 = D(p, b, c)$, $D_3 = D(p, c, a)$, give the legs of the fan the cleared cotangent weights
$$
\begin{aligned}
W_a &= D_2\bigl(((p - b)\cdot(a - b))\,D_3 + ((p - c)\cdot(a - c))\,D_1\bigr),\\
W_b &= D_3\bigl(((p - a)\cdot(b - a))\,D_2 + ((p - c)\cdot(b - c))\,D_1\bigr),\\
W_c &= D_1\bigl(((p - b)\cdot(c - b))\,D_3 + ((p - a)\cdot(c - a))\,D_2\bigr),
\end{aligned}
$$
which are $D_1 D_2 D_3$ times the sums of the cotangents of the two angles opposite each leg. Then the cleared Kirchhoff sum at $p$ vanishes on every affine field:
$$
W_a\bigl(\varphi(a) - \varphi(p)\bigr) + W_b\bigl(\varphi(b) - \varphi(p)\bigr) + W_c\bigl(\varphi(c) - \varphi(p)\bigr) = 0 .
$$
4. *Recursive conservation.* Over a field, splitting an energy $E$ among children in proportion to nonzero additive signed areas, and repeating on any finite tree of subdivisions, leaves total leaf energy $E$.
5. *Doubled Kennelly star with reversed sides.* Over a field with $2 \ne 0$, for $x, y, z \ne 0$ with $s = xy + yz + zx \ne 0$, legs $2s/y, 2s/z, 2s/x$ at the corners $a, b, c$ and old sides $-x, -y, -z$ on $(a,b), (b,c), (c,a)$ Kron-reduce to $(x, y, z)$.
6. *The star of item 5 is the cotangent refinement at the Kennelly $q$-barycentre.* Let $D_a = (b-a)\cdot(c-a)$, $D_b = (c-b)\cdot(a-b)$, $D_c = (a-c)\cdot(b-c)$ be nonzero, $A = D(a,b,c) \ne 0$, and take the parent's cotangent conductances $x = D_c/A$, $y = D_a/A$, $z = D_b/A$, so that $xy + yz + zx = 1$. The point $p$ with barycentric weights $(1/y : 1/z : 1/x)$ gives the old side $(a,b)$ the cotangent conductance $-x$ and the leg $(p,a)$ the conductance $2A/D_a = 2s/y$, and cyclically. This $p$ is the orthocentre of $(a, b, c)$; when the triangle is obtuse it lies outside, and some of the child areas $D(p, a, b)$, $D(p, b, c)$, $D(p, c, a)$ are negative. Items 1, 2 and 4 hold with these signed areas.

**Remark (eliminating the centre).** When $W_a + W_b + W_c \ne 0$, item 3 says that $\varphi(p)$ is the $W$-weighted mean of the corner values, so the harmonic extension of the corner values of an affine field to $p$ is $\varphi(p)$ itself. Eliminating $p$ by [Kron reduction](#meqou-foundations:prop:kron-reduction) is then expected to return the parent triangle's cotangent network; this is pending.
