The volume is read off from a tiling, so the work is to show that the two octahedra tile. Poincaré's polyhedron theorem reduces this to finitely many checks on faces, edges and cusps. All the vertices and all the matrices have entries in $\mathbb{Z}[i]$, so every check except the one on angles is exact arithmetic with Gaussian integers.

**Step 1: the representation.** The generator $\sigma_j$ replaces the pair $(x_j, x_{j+1})$ by $(x_j x_{j+1} x_j^{-1}, x_j)$, and $\sigma_j^{-1}$ undoes this. These formulas make sense for a triple of elements of any group and commute with homomorphisms. So a triple in a group $H$ satisfies the relations $\beta(x_j) = x_j$ exactly when the braid, acting on triples in $H$, returns it to itself. Applying the six crossings of $\beta$ to $(A, B, C)$ gives $(A, B, C)$ again. So the representation exists; that it is injective is Step 6.

**Step 2: the tetrahedra.** Over the unit square with corners $0, 1, 1+i, i$ stands the ideal octahedron whose other two vertices are $\infty$ and the centre $\tfrac{1+i}{2}$. The axis from $\infty$ to the centre cuts it into four tetrahedra, one over each side of the square. With $P_1$ the centre and $P_2, P_3$ consecutive corners, $P_3 - P_1 = i\,(P_2 - P_1)$, since a quarter turn about the centre moves each corner to the next. So each tetrahedron has shape $i$: its dihedral angle along the axis is $\pi/2$, and the angles at the other edges are $\pi/2, \pi/4, \pi/4$ in the pattern in which opposite edges agree. The translate by $-1$ is cut in the same way, which gives eight tetrahedra.

**Step 3: the face pairings.** Within an octahedron the four tetrahedra are glued to their neighbours by the identity. The two octahedra share the face over the side from $0$ to $i$, again by the identity. The remaining faces are paired by $A$, $B$, $C$ and the conjugates and commutators

$$
A^{-1}CA, \qquad CBC^{-1}, \qquad CBC^{-1}B^{-1},
$$

and their inverses. Each of these carries the three vertices of its face to the three vertices of the partner face, and puts the two tetrahedra on opposite sides of it. Since $A$, $B$ and $C$ occur among the pairings and every pairing is a word in them, the pairings generate exactly $\Gamma$.

**Step 4: edges and cusps.** Going around an edge, one crosses faces until one returns to the starting tetrahedron. The product of the pairings met on the way is the identity matrix, not only up to sign, for each of the eight edges. The angles met are multiples of $\pi/4$: an axis collects four angles $\pi/2$, and every other edge collects either eight angles $\pi/4$, or two angles $\pi/2$ and four angles $\pi/4$. The sum is $2\pi$ every time. At the cusps, choose for each ideal vertex its vector in $\mathbb{Z}[i]^2$. A pairing carries one such vector to a unit multiple $c\,v$ of another, with $c \in \{\pm 1, \pm i\}$, and there are signs $\psi = \pm 1$ on the vertices with $c^2\,\psi(\text{target}) = \psi(\text{source})$. So along every closed path of face crossings around a cusp the product of the $c$'s squares to $1$. The holonomy there is therefore parabolic or trivial, and the structure is complete.

**Step 5: the volume.** These are the hypotheses of Poincaré's polyhedron theorem \cite{ratcliffe}. Its conclusion is item 2: the eight tetrahedra overlap only in sets of volume zero, and their union is a fundamental domain of $\Gamma$. By [additivity](#prop:thurston-volume-additivity) the volume of $\mathbb{H}^3/\Gamma$ is the sum of eight equal terms $D(i)$. Because $i = e^{i\pi/2}$ lies on the unit circle, the [Kummer–Bloch–Wigner identity](#thm:kummer-bloch-wigner-identity) gives $D(i) = \mathrm{Cl}_2(\pi/2) = \sum_{k \ge 0} (-1)^k/(2k+1)^2 = G$, which is item 3.

**Step 6: injectivity.** By the [presentation of an ideal gluing](#prop:ideal-gluing-presentation) it is enough to lift the pairings to the Borromean group so that the side and cycle relations hold there. Write $a, b, c$ for $x_0, x_1, x_2$ and lift each pairing by the same word in $a, b, c$. The side relations are identities between words. Each of the eight edges gives two cycle relations, one for each sense of turning. Twelve of the sixteen are identities between words, and the other four say that

$$
b \text{ commutes with } c^{-1}a^{-1}ca, \qquad a \text{ commutes with } bcb^{-1}c^{-1}.
$$

The first is the relation $\beta(x_1) = x_1$. The relation $\beta(x_0) = x_0$ says that $a$ commutes with $b\,(a^{-1}ca)\,b^{-1}a^{-1}c^{-1}$, and the first statement turns this element into $bcb^{-1}c^{-1}a^{-1}$, so it gives the second. Finally, all eight tetrahedra are joined by faces that carry the identity, and $a$, $b$, $c$ are themselves pairings, so every element of the group is the holonomy of a closed walk. ∎
