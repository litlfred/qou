**Thurston volume additivity**

Let the complement of a hyperbolic knot be given an ideal triangulation. Number the vertices of each tetrahedron so that it has the orientation of the complement, and lift it to $\mathbb{H}^3$. The ends of each lifted tetrahedron converge to four points on the sphere at infinity. The *shape* $z_i$ is that of the ideal tetrahedron on these four points, and it determines this straightened tetrahedron up to isometry; if two of the points coincide, put $z_i = 0$ and $D(0) = 0$. If no two coincide in any tetrahedron, the shapes solve the gluing and completeness equations. Those equations can have other solutions, which come from other representations of the knot group and have a different sum: the shapes of the knot $5_2$ are polynomials in a root of a cubic, and the real root of this cubic gives a solution whose sum is zero. (Whether every cusped hyperbolic 3-manifold has a geometric ideal triangulation, one with every $\operatorname{Im} z_i > 0$, is open.)

*The hyperbolic volume of the knot complement $S^3 \setminus \mathcal{K}$ is the signed sum of its tetrahedral volumes, a negatively oriented tetrahedron counting negatively:*

$$
  V(\mathcal{K})
  \;=\;
  \sum_{i = 1}^N D(z_i),
$$

*where $D(z_i)$ is the Bloch-Wigner dilogarithm evaluated at the shape parameter. Flat tetrahedra ($z_i \in \mathbb{R}$) contribute zero volume.*

Among such triangulations the signed sum does not depend on the one chosen \cite{neumann-zagier1985}. More generally, let $\rho\colon \pi_1(M) \to \mathrm{Isom}^+(\mathbb{H}^3)$ be a representation of a cusped orientable 3-manifold $M$, hyperbolic or not, such that the image of each cusp group fixes a point at infinity. Choose such a point for each cusp of the universal cover, compatibly with $\rho$, and straighten an ideal triangulation of $M$ to ideal tetrahedra with vertices at these points. *The signed sum of their volumes is the same for every ideal triangulation of $M$ with the same orientation, and for every choice of the points.* It is the *volume of $\rho$*. Francaviglia defines this volume as an integral and proves that it is this sum \cite{francaviglia2003}.

**Diagrams and torus knots**

A knot diagram also induces an ideal triangulation of the complement, but the number of tetrahedra is not the number of crossings: the standard diagram triangulation places an ideal octahedron, cut into four or five tetrahedra, at each crossing, and a minimal triangulation can be smaller. The figure-eight knot has four crossings and its complement is two ideal tetrahedra. Whatever triangulation is used, the volume is the sum of $D$ over its tetrahedra, as above.

Real shapes give a zero sum. The vanishing of the volume of a torus knot complement has a different source: [torus links are not hyperbolic](#prop:torus-links-not-hyperbolic), and [the simplicial volume of $S^3 \setminus T(p, q)$ is zero](#prop:torus-link-simplicial-volume-zero).

**Extremality**

The Bloch-Wigner function reaches its maximum at the regular shape $z = e^{i\pi/3}$, yielding the Lobachevsky constant $v_3 \approx 1.01494$. The figure-eight knot $4_1$ comprises exactly two such tetrahedra, so $V(4_1) = 2 v_3 \approx 2.02988$. Among orientable cusped hyperbolic 3-manifolds this is the minimum volume, a theorem of Cao and Meyerhoff.

**Reading.** In the model, the value $V(4_1)$ is used to calibrate the quantum of action $\hbar_q^2$ and so to fix the aether deformation parameter $q_0$. This is a calibration choice, not a consequence of the proposition.
