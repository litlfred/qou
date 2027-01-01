**The volume of an ideal tetrahedron**

*The setting.* Let $\mathbb{H}^3$ be the upper half-space of points $(w, t)$ with $w \in \mathbb{C}$ and $t > 0$, with the volume $dx\,dy\,dt/t^3$ for $w = x + iy$. Assign to the point $(w, t)$ the vector $(|w|^2 + t^2, w, 1)$ in $\mathbb{R} \times \mathbb{C} \times \mathbb{R}$, to an ideal point $v \in \mathbb{C}$ the vector $(|v|^2, v, 1)$, and to $\infty$ the vector $(1, 0, 0)$. The *ideal tetrahedron* with vertices $v_0, \dots, v_3 \in \mathbb{C} \cup \{\infty\}$ is the set of all points whose vector is a combination of the vectors of the $v_i$ with coefficients $\ge 0$. This is the hyperbolic convex hull of the vertices, which may coincide.

The *Lobachevsky function* is
$$
  \Lambda(\theta) = -\int_0^\theta \log\lvert 2\sin u\rvert\,du = \tfrac12\,\mathrm{Cl}_2(2\theta), \qquad \mathrm{Cl}_2(\theta) = \sum_{k \ge 1} \frac{\sin k\theta}{k^2} .
$$
It is odd, it has period $\pi$, and $\Lambda(2\theta) = 2\Lambda(\theta) + 2\Lambda(\theta + \pi/2)$. For $\operatorname{Im} z > 0$ let
$$
  D(z) = \Lambda\Bigl(\arg z\Bigr) + \Lambda\Bigl(\arg \frac{1}{1-z}\Bigr) + \Lambda\Bigl(\arg\Bigl(1 - \frac1z\Bigr)\Bigr),
$$
and let $D(\bar z) = -D(z)$ and $D = 0$ on $\mathbb{R}$. By [Kummer's identity](#thm:kummer-bloch-wigner-identity) this is the Bloch–Wigner function.

1. *(angles) Let three points divide a circle in $\mathbb{C}$ into arcs of the angles $2\alpha$, $2\beta$, $2\gamma$, all positive, so $\alpha + \beta + \gamma = \pi$. The ideal tetrahedron with these three vertices and $\infty$ has the volume $\Lambda(\alpha) + \Lambda(\beta) + \Lambda(\gamma)$.*
2. *(shape) For distinct $u_1, u_2, u_3 \in \mathbb{C}$ the volume of the tetrahedron with the vertices $\infty, u_1, u_2, u_3$ is $\lvert D(z)\rvert$ with $z = \dfrac{u_3 - u_1}{u_2 - u_1}$. For distinct $a, b, c, d \in \mathbb{C}$ the volume of the tetrahedron with these vertices is $\lvert D(z)\rvert$ with $z = \dfrac{(a-c)(b-d)}{(a-b)(c-d)}$. If $\operatorname{Im} z > 0$, then $D(z) > 0$.*
3. *(flat tetrahedra) If the vectors of the four vertices are linearly dependent, the volume is $0$. This is the case when two vertices coincide, or when all four lie on one circle or on one line, where $\infty$ counts as a point of every line.*
4. *(the maximum) Every ideal tetrahedron has at most the volume*
$$
  v_3 = 3\Lambda(\pi/3) = \mathrm{Cl}_2(\pi/3) = D(e^{i\pi/3}).
$$
*If it has this volume, then its vertices are distinct, and $z$ in item 2 is $e^{i\pi/3}$ or $e^{-i\pi/3}$. Conversely, these two values of $z$ give the volume $v_3$: the regular ideal tetrahedron.*

The angles $\alpha$, $\beta$, $\gamma$ are the angles of the triangle in $\mathbb{C}$ that has the three points as its vertices, hence the dihedral angles at the three edges that end at $\infty$. The formula in item 1 goes back to Lobachevsky; in this form it is Milnor's \cite{milnor1982}.

**What this is used for.** The volume of a hyperbolic 3-manifold with an ideal triangulation is [the sum of the volumes of its tetrahedra](#prop:thurston-volume-additivity). So this formula is where the dilogarithm enters the volumes of knot complements.
