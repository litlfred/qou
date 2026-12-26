**Thurston volume additivity**

Let the complement of a hyperbolic knot be given an ideal triangulation by tetrahedra with vertices on the sphere at infinity, whose shapes $z_i$ solve the gluing and completeness equations; a single complex shape $z_i$ determines each straightened tetrahedron up to isometry. (Whether every cusped hyperbolic 3-manifold has a geometric ideal triangulation, one with every $\operatorname{Im} z_i > 0$, is open.)

*The hyperbolic volume of the knot complement $S^3 \setminus \mathcal{K}$ is the signed sum of its tetrahedral volumes, a negatively oriented tetrahedron counting negatively:*

$$
  V(\mathcal{K})
  \;=\;
  \sum_{i = 1}^N D(z_i),
$$

*where $D(z_i)$ is the Bloch-Wigner dilogarithm evaluated at the shape parameter. Flat tetrahedra ($z_i \in \mathbb{R}$) contribute zero volume.*

Among such triangulations the signed sum does not depend on the one chosen \cite{neumann-zagier1985}. More generally, for any representation $\rho\colon \pi_1(M) \to \mathrm{Isom}^+(\mathbb{H}^3)$ of a cusped orientable 3-manifold $M$, the volume of $\rho$ is well defined and equals the volume obtained by straightening any ideal triangulation of $M$ \cite[§2]{francaviglia2003}.

**Diagrams and torus knots**

A knot diagram also induces an ideal triangulation of the complement, but the number of tetrahedra is not the number of crossings: the standard diagram triangulation places an ideal octahedron, cut into four or five tetrahedra, at each crossing, and a minimal triangulation can be smaller. The figure-eight knot has four crossings and its complement is two ideal tetrahedra. Whatever triangulation is used, the volume is the sum of $D$ over its tetrahedra, as above.

Real shapes give a zero sum. The vanishing of the volume of a torus knot complement has a different source: [torus links are not hyperbolic](#prop:torus-links-not-hyperbolic), and [the simplicial volume of $S^3 \setminus T(p, q)$ is zero](#prop:torus-link-simplicial-volume-zero).

**Extremality**

The Bloch-Wigner function reaches its maximum at the regular shape $z = e^{i\pi/3}$, yielding the Lobachevsky constant $v_3 \approx 1.01494$. The figure-eight knot $4_1$ comprises exactly two such tetrahedra, so $V(4_1) = 2 v_3 \approx 2.02988$. Among orientable cusped hyperbolic 3-manifolds this is the minimum volume, a theorem of Cao and Meyerhoff.

**Reading.** In the model, the value $V(4_1)$ is used to calibrate the quantum of action $\hbar_q^2$ and so to fix the aether deformation parameter $q_0$. This is a calibration choice, not a consequence of the proposition.
