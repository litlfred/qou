*The volume constant of the [figure-eight triangulation](#prop:figure-eight-ideal-triangulation)
is strictly smaller than the [$5_2$ volume constant](#prop:five-two-volume-constant):*

$$
2\,\mathrm{Cl}_2(\pi/3) \;<\; \mathrm{V}_{5_2} = 3\,D(y_1).
$$

*Proof.* Let $a_i = \theta_i$ be the dihedral angles of the $5_2$ tetrahedron and put
$(u, v, w) = (a_1 - \pi/3,\, a_2 - \pi/3,\, a_3 - \pi/3)$. Then $u + v + w = 0$, and the direction is
nonzero because $a_3 < \pi/4 < \pi/3$ ([angle bound](#lem:five-two-angles-exceed-two-ninths-pi)). Along the line
$$
f(s) = \Lambda(\pi/3 + s u) + \Lambda(\pi/3 + s v) + \Lambda(\pi/3 + s w),
$$
$f$ is strictly concave wherever all three angles are positive
([Rivin concavity](#thm:rivin-concavity-one-tetrahedron)). Three values are known:
$f(0) = 3\Lambda(\pi/3) = \mathrm{Cl}_2(\pi/3)$; $3 f(1) = \mathrm{V}_{5_2}$; and at $s = 3$ the
angles are $3a_i - 2\pi/3$, which are positive because every $a_i > 2\pi/9$
([angle bound](#lem:five-two-angles-exceed-two-ninths-pi)) and sum to $\pi$, so $f(3) \ge 0$.
Since $1 = \tfrac23 \cdot 0 + \tfrac13 \cdot 3$, strict concavity gives
$f(1) > \tfrac23 f(0) + \tfrac13 f(3) \ge \tfrac23\,\mathrm{Cl}_2(\pi/3)$, and multiplying by $3$
gives the claim. $\square$

The far point $s = 3$ is the smallest one the chord can use, since the weight needs $s \ge 3$, and it
lies in the domain of $f$ exactly when every $a_i > 2\pi/9$. No value of $\Lambda$ at an angle other than
$\pi/3$ is computed; $\mathrm{Cl}_2(\pi/3)$ is the only transcendental constant that appears, and it
appears on both sides.

This is an inequality between two defined real numbers. For each knot, an explicit ideal
triangulation in Riley's coordinates, with its face pairings, edge cycles and cusp condition, is
proved for Riley's holonomy group $\Gamma$ \cite{riley1972}. Poincaré's polyhedron theorem
\cite{ratcliffe}, which is proved here for ideal tetrahedra, then identifies each number with the volume
of $\mathbb{H}^3/\Gamma$. So the inequality between these two volumes is proved. The first is
[the hyperbolic volume of $S^3 \setminus 4_1$](#thm:figure-eight-complement). That the second is the hyperbolic volume of $S^3 \setminus 5_2$ is
cited \cite{thurston1978}; with that identification the
proposition recovers the classical fact that the figure-eight complement has the smaller volume.
