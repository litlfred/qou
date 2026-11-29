Write $A = (x_1, y_0, 0)$, $C = (x_0, y_1, 0)$ and $D = (x_0, y_0, 0)$ for the neighbours of $B$ and the opposite corner, and set
$$
\lambda(z) = (y_1 - y_0)\,z_0 + (x_1 - x_0)\,z_1, \qquad c = \lambda(A) = \lambda(C).
$$
Then $\lambda(D) < c$, so the triangle $\operatorname{conv}\{C, A, D\}$ lies in the half-plane $\lambda \le c$. On the edges $[A, B]$ and $[B, C]$ the function $\lambda$ is at least $c$, with equality only at $A$ and $C$. So the triangle meets the rectangle only in the two edges through $D$, and removing $D$ is the inverse of a :refterm[Δ-move]{#delta-move}. The remaining triangle $ABC$ is an :refterm[unknot]{#unknot} by [the triangle proposition](#prop:plk-triangle-unknot).
