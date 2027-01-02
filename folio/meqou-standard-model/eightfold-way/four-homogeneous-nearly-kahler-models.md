Four compact, simply connected spaces of dimension six carry a homogeneous strict nearly Kähler structure: the product of two three-spheres, the six-sphere, the complex projective space $\mathbb{CP}^3$ and the space of flags in $\mathbb{C}^3$. This page gives the structures. On each space the invariant structure is unique up to homothety.

*Definitions.* A *strict nearly Kähler six-manifold* $X$ is a connected smooth Hausdorff manifold of dimension six with a Riemannian metric $g$ and a smooth field $J$ of linear maps of the tangent spaces, with $J^2 = -1$, $g(Jv, Jw) = g(v, w)$ and
$$
  (\nabla_v J)\, v = 0 \quad \text{for all tangent vectors } v ,
$$
where $\nabla$ is the Levi-Civita connection, and with $\nabla J \ne 0$ at some point. An *automorphism* is a diffeomorphism that preserves $g$ and $J$. A *homothety* multiplies $g$ by a positive constant and carries $J$ to $J$, or to $-J$ everywhere.

Let $G_2$ be the group of the linear maps of $\mathbb{R}^7$ that preserve the $3$-form
$$
  \varphi = e^{123} + e^{145} + e^{167} + e^{246} - e^{257} - e^{347} - e^{356} ,
$$
and let $u \times v$ be the vector product with $(u \times v) \cdot w = \varphi(u, v, w)$. The stabiliser of $e_1$ in $G_2$ is called $\mathrm{SU}(3)$.

1. *Each row of the table is a strict nearly Kähler six-manifold on which $G$ acts transitively by automorphisms, with stabiliser $H$ at a base point.*

| space | $G$ | $H$ |
|---|---|---|
| $S^3 \times S^3$ | $\mathrm{SU}(2) \times \mathrm{SU}(2)$ | $1$ |
| $S^6$ | $G_2$ | $\mathrm{SU}(3)$ |
| $\mathbb{CP}^3$ | $\mathrm{Sp}(2)$ | $\mathrm{U}(1)\,\mathrm{Sp}(1)$ |
| flags in $\mathbb{C}^3$ | $\mathrm{SU}(3)$ | $\mathrm{U}(1)^2$, the diagonal matrices |

*The structures are as follows.*
- *On $S^3 \times S^3$, at the unit element, with the tangent space $\mathbb{R}^3 \oplus \mathbb{R}^3$:* $J(x, y) = (x - 2y, 2x - y)/\sqrt{3}$ *and* $g((x, y), (x', y')) = 2\, x \cdot x' - x \cdot y' - y \cdot x' + 2\, y \cdot y'$.
- *On the unit sphere $S^6 \subset \mathbb{R}^7$: the round metric, and $J v = x \times v$ for $v$ tangent at $x$.*
- *On $\mathbb{CP}^3$, the space of the complex lines in $\mathbb{H}^2 = \mathbb{C}^4$: the tangent space at the line of the first basis vector is $\mathbb{C} \oplus \mathbb{C}^2$, where the first summand is the direction of the lines in the same quaternionic line. The metric is $|v_0|^2 + 2 (|v_1|^2 + |v_2|^2)$, and $J$ is $i$ on the first summand and $-i$ on the second.*
- *On the flags: the tangent space at the base point is given by the entries $X_{21}$, $X_{31}$, $X_{32}$ below the diagonal of a matrix in $\mathfrak{su}(3)$. The metric is $|X_{21}|^2 + |X_{31}|^2 + |X_{32}|^2$, and $J$ is $i$, $-i$, $i$ on the three entries.*

2. *Every strict nearly Kähler structure on one of these spaces that $G$ preserves is the image of the given one under a homothety of the space to itself.*

In item 2 the homothety is not always the identity map. On $S^3 \times S^3$ a right multiplication by an element of the second factor can carry one left-invariant structure to another.

**Earlier work.** The four spaces and their structures are classical; they are $3$-symmetric spaces of Wolf and Gray \cite{wolf-gray1968}. The structure of $S^6$ is due to Fukami and Ishihara \cite{fukami-ishihara1955}; see also Gray \cite{gray1970}. Item 2 is due to Butruille \cite{butruille2010}: Proposition 2.5 for $S^3 \times S^3$, Propositions 3.2 and 3.3 for $\mathbb{CP}^3$, where he uses work of Muškarov, and for the flags, and the beginning of his Section 4 for $S^6$. For $S^3 \times S^3$ his proof uses differential forms and a basis in which a symmetric matrix is diagonal. The proof here uses polynomial identities.
