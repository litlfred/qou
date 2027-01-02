A nearly Kähler space is an almost Hermitian space whose complex structure is not parallel, but changes in the most symmetric way. In dimension six a homogeneous space of this kind is known from very little: from the dimension of the group that fixes a point. This page proves the algebraic part of that statement. It is about a Lie algebra with a complement of a subalgebra, and no manifold or group occurs.

*Definition.* Let $\mathfrak{g}$ be a real Lie algebra of finite dimension, $\mathfrak{h}$ a subalgebra, and $\mathfrak{m}$ a linear complement of $\mathfrak{h}$ with $[\mathfrak{h}, \mathfrak{m}] \subseteq \mathfrak{m}$. Let $\dim \mathfrak{m} = 6$, and let only $0$ in $\mathfrak{h}$ act as zero on $\mathfrak{m}$. Let $g$ be a scalar product on $\mathfrak{m}$ and $J$ a linear map of $\mathfrak{m}$ with $J^2 = -1$ and $g(Jx, y) = -g(x, Jy)$, and let $\mathfrak{h}$ act by skew maps that commute with $J$. Write $[x, y]_{\mathfrak{m}}$ for the part of $[x, y]$ in $\mathfrak{m}$. There is exactly one bilinear map $(x, y) \mapsto \Lambda_x y$ on $\mathfrak{m}$ with
$$
  g(\Lambda_x y, z) = -g(y, \Lambda_x z) , \qquad \Lambda_x y - \Lambda_y x = [x, y]_{\mathfrak{m}} .
$$
Let $P(x, y) = \Lambda_x(Jy) - J(\Lambda_x y)$. We say that $(\mathfrak{g}, \mathfrak{h}, \mathfrak{m}, g, J)$ is a *nearly Kähler pair* if $P(x, x) = 0$ for all $x$, and $P \ne 0$.

For a homogeneous space $G/H$ with an invariant metric and an invariant almost complex structure, $\mathfrak{m}$ is the tangent space at the base point, $\Lambda$ gives the Levi-Civita connection, and $P(x, y) = (\nabla_x J) y$. The condition $P \ne 0$ says that the space is not Kähler. Two pairs are *isomorphic up to scale* if there is an isomorphism $\mathfrak{g} \to \mathfrak{g}'$ of Lie algebras that maps $\mathfrak{h}$ to $\mathfrak{h}'$, and for which the induced map $\mathfrak{g}/\mathfrak{h} \to \mathfrak{g}'/\mathfrak{h}'$, that is $\mathfrak{m} \to \mathfrak{m}'$, commutes with the complex structures and multiplies the scalar product by a positive number. (The isomorphism need not map $\mathfrak{m}$ to $\mathfrak{m}'$ inside the Lie algebras.)

*For every nearly Kähler pair of dimension six:*

1. *The dimension of $\mathfrak{h}$ is $0$, $1$, $2$, $3$, $4$ or $8$.*

2. *If $\dim \mathfrak{h} \le 1$, then $\mathfrak{h}$ has a complement $\mathfrak{m}'$ that is a subalgebra, and there is an isomorphism $\mathfrak{m}' \cong \mathfrak{so}(3) \oplus \mathfrak{so}(3)$, with $\mathfrak{so}(3) = \mathbb{R}^3$ and the vector product as bracket, in which*
$$
  J(x, y) = \tfrac{1}{\sqrt{3}} (x - 2y,\; 2x - y) , \qquad
  g\big((x, y), (x', y')\big) = m\, (2\, x \cdot x' - x \cdot y' - y \cdot x' + 2\, y \cdot y')
$$
*for a number $m > 0$. Here $J$ and $g$ are carried to $\mathfrak{m}'$ by $\mathfrak{m} \cong \mathfrak{g}/\mathfrak{h} \cong \mathfrak{m}'$.*

3. *If $\dim \mathfrak{h} \ge 2$, then every other nearly Kähler pair of dimension six with an isotropy algebra of the same dimension is isomorphic to the given one, up to scale.*

4. *If $\dim \mathfrak{h} \ge 2$, then $\mathfrak{g}$ is given by the table, and each row occurs. The second column says how $\mathfrak{h}$ acts on $\mathfrak{m} \cong \mathbb{C}^3$ in a suitable unitary basis.*

| $\dim \mathfrak{h}$ | action of $\mathfrak{h}$ on $\mathbb{C}^3$ | $\mathfrak{g}$ |
|---|---|---|
| $2$ | diagonal matrices in $\mathfrak{su}(3)$ | $\mathfrak{su}(3)$ |
| $3$ | real matrices in $\mathfrak{su}(3)$, that is $\mathfrak{so}(3)$ | $\mathfrak{so}(3) \oplus \mathfrak{so}(3) \oplus \mathfrak{so}(3)$ |
| $4$ | matrices in $\mathfrak{su}(3)$ that preserve the third coordinate line | $\mathfrak{sp}(2)$ |
| $8$ | $\mathfrak{su}(3)$ | $\mathfrak{g}_2$, the compact form |

**Earlier work.** This is the algebraic content of Lemma 5.1 of Butruille \cite{butruille2010}, and the uniqueness in it is part of his Theorem 1; the first proof is in \cite{butruille2005}. The four pairs of the table are the compact examples of dimension six that are not Kähler among the $3$-symmetric spaces of Wolf and Gray \cite{wolf-gray1968}. Butruille starts from a homogeneous space. He uses that a nearly Kähler space of dimension six is an Einstein space of positive curvature, by Gray \cite{gray1976}. So it is compact with a finite fundamental group, by the theorem of Myers, and then the list of the compact Lie algebras and the homotopy sequence of $G/H$ leave few cases. The proof here does not assume that a group is compact and does not use that list. It works with the pair only.

The table in his lemma lists candidates, and it has two more rows, both for $S^3 \times S^3$: $\mathbb{R}^2 \oplus \mathfrak{su}(2)^2$ with $\dim \mathfrak{h} = 2$, and $\mathbb{R} \oplus \mathfrak{su}(2)^3$ with $\dim \mathfrak{h} = 4$. By items 3 and 4 they do not occur if $\mathfrak{h}$ acts faithfully. This does not change his theorem.
