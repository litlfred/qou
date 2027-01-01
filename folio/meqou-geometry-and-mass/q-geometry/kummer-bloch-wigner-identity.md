**Kummer's identity for the Bloch-Wigner dilogarithm**

The volume of an ideal tetrahedron admits two expressions: a sum of Lobachevsky values at its three dihedral angles, and a single dilogarithm expression. They agree.

*For every $z$ with $\mathrm{Im} z > 0$,*

$$
  D(z)
  \;=\;
  \mathrm{Im}\mathrm{Li}_2(z) \;+\; \log\lVert z\rVert \cdot \arg(1-z) ,
$$

*where $D(z) = \Lambda(\theta_1) + \Lambda(\theta_2) + \Lambda(\theta_3)$ is the Lobachevsky sum over the tetrahedron's dihedral angles.*

**The idea of the proof**

The two sides are compared along a ray $r \mapsto rz$. Their difference has vanishing derivative, and this vanishing is the law of sines for the ideal tetrahedron, $\lVert z\rVert = \sin\theta_2 / \sin\theta_3$. So the difference is constant on the ray. At $r = 1$ the shape lies on the unit circle, where $\log\lVert z\rVert = 0$ and both sides reduce to the Clausen value $\mathrm{Cl}_2$; the constant is therefore zero.

The unit circle is the one place where the identity is visible directly; the radial derivative transports it everywhere else in the upper half plane.

**What it buys**

The identity is the bridge between the *geometric* description of tetrahedral volume (angles, Lobachevsky sums, and additivity over a triangulation) and the *analytic* one, in which volume is an imaginary part of a dilogarithm and the five-term identity applies. The $5_2$ sum rule lives on the analytic side; the triangulation and gluing equations live on the geometric side; this is the map between them.

**Scope.** The hypothesis $\mathrm{Im}\,z > 0$ is used by the radial-derivative proof so that $\arg(1-z)$ remains smooth and avoids the branch cut along $[1, \infty)$. On real shapes ($z \in \mathbb{R} \setminus \{0, 1\}$), the identity still holds because both sides vanish, by the separate flat-tetrahedron argument.
