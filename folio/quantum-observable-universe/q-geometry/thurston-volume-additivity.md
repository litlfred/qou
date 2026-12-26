**Thurston volume additivity**

Let the complement of a hyperbolic knot, $S^3 \setminus \mathcal{K} = \mathbb{H}^3/\Gamma$, be cut into ideal tetrahedra with vertices on the sphere at infinity, a single complex shape $z_i$ determining each straightened tetrahedron up to isometry. A tetrahedron with $\operatorname{Im} z_i > 0$ is positively oriented, one with $\operatorname{Im} z_i < 0$ is negatively oriented and occupies the tetrahedron of shape $\bar z_i$, and one with $z_i \in \mathbb{R}$ is flat. Suppose that the tetrahedra, counted with sign $+1$, $-1$ or $0$ according to their orientation, cover a fundamental domain of $\Gamma$ exactly once outside a set of volume zero. A geometric triangulation, one with every $\operatorname{Im} z_i > 0$, is the case in which every sign is $+1$. (Whether every cusped hyperbolic 3-manifold has a geometric ideal triangulation is open.)

*The hyperbolic volume of the knot complement is the signed sum of its tetrahedral volumes:*

$$
  V(\mathcal{K})
  \;=\;
  \sum_{i = 1}^N D(z_i),
$$

*where $D$ is the Bloch-Wigner dilogarithm. A negatively oriented tetrahedron counts negatively, because $D(\bar z) = -D(z)$, and a flat tetrahedron contributes zero. In particular any two such triangulations of the same complement have the same sum.*

**Diagrams and torus knots**

A knot diagram also induces an ideal triangulation of the complement, but the number of tetrahedra is not the number of crossings: the standard diagram triangulation places an ideal octahedron, cut into four or five tetrahedra, at each crossing, and a minimal triangulation can be smaller. The figure-eight knot has four crossings and its complement is two ideal tetrahedra. Whatever triangulation is used, the volume is the sum of $D$ over its tetrahedra, as above.

Real shapes give a zero sum. The vanishing of the volume of a torus knot complement has a different source: [torus links are not hyperbolic](#prop:torus-links-not-hyperbolic), and [the simplicial volume of $S^3 \setminus T(p, q)$ is zero](#prop:torus-link-simplicial-volume-zero).

**Extremality**

The Bloch-Wigner function reaches its maximum at the regular shape $z = e^{i\pi/3}$, yielding the Lobachevsky constant $v_3 \approx 1.01494$. The figure-eight knot $4_1$ comprises exactly two such tetrahedra, so $V(4_1) = 2 v_3 \approx 2.02988$.

**Cited results beside the statement.** Two theorems from the literature complete the picture, and neither is part of the proposition. A triangulation whose shapes solve the gluing and completeness equations covers a fundamental domain with degree one, so it is of the kind assumed above; more generally, for any representation $\rho\colon \pi_1(M) \to \mathrm{Isom}^+(\mathbb{H}^3)$ of a cusped orientable 3-manifold the volume of $\rho$ is well defined and equals the signed sum over any straightened ideal triangulation \cite{neumann-zagier1985} \cite[§2]{francaviglia2003}. Among orientable cusped hyperbolic 3-manifolds, $V(4_1) = 2v_3$ is the minimum volume, a theorem of Cao and Meyerhoff.

**Reading.** In the model, the value $V(4_1)$ is used to calibrate the quantum of action $\hbar_q^2$ and so to fix the aether deformation parameter $q_0$. This is a calibration choice, not a consequence of the proposition.
