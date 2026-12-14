*Let $R$ be a commutative ring and $\mathbb{H}_R$ the quaternions over $R$; for
$R = \mathbb{R}$ this is $\mathbb{H} = \mathbb{C}^2$, the local model of the affine
cone of [the tetraplectic structure](#def:bring-cone-tetraplectic-structure) at its
smooth points. The statement is about this model, not about the link of the cone's
vertex (see [the link of the Bring cone](#rem:bring-cone-link-unit-tangent-bundle)).*

*Following Foth–Leitner \cite{fothleitner2003} for quaternionic flag manifolds,
model the triad on $\mathbb{H}_R$ by right-multiplication by the imaginary
units — $M_x(p) = p\,x$ for $x \in \{\mathbf{i}, \mathbf{j}, \mathbf{k}\}$, or
in $2 \times 2$ block form*

$$
  M_x = \begin{pmatrix} x & 0 \\ 0 & x \end{pmatrix} .
$$

*Write $[M_x, M_y] := M_y \circ M_x - M_x \circ M_y$. Then*

$$
  [M_x, M_y] \;=\; 2\,M_{x \cdot y}
  \qquad (x \neq y),
$$

*that is, $[M_i, M_j] = 2M_k$, $[M_j, M_k] = 2M_i$, $[M_k, M_i] = 2M_j$ — the
$\mathfrak{su}(2)$ commutation relations with structure constant $+2$.*

*Geometrically this is the* **quaternionic twist** *on the model*: *flowing
along $M_i$ preserves its own complex structure but rotates the two
complementary structures into one another, and the bracket above measures
exactly that torsion.*

*The same construction run on the split quaternions over $R$ gives
$[M_i, M_j] = 2M_k$, $[M_j, M_k] = -2M_i$, $[M_k, M_i] = 2M_j$ — one sign
flipped — and when $R$ has characteristic zero (for instance $R = \mathbb{R}$) the
split and compact brackets $[M_j, M_k]$ are distinct.*
