The proposition is conditional, and the proof has a clear division of labour. The two assumptions supply the shape of the formula: an additive split of $1/\alpha_{EM}$ into a tree term and a zero-mode term, with $[10]_q$ as the coefficient of $T_{3,5}$. What the proof supplies is the value of each term. The tree term comes from the electromagnetic coupling projection, and the zero-mode term is a ratio of two invariants of Bring's surface, one topological and one metric, evaluated in closed form. Neither assumption is derived here.

*The tree term.* By the [electromagnetic coupling projection](#prop:em-coupling-projection), the bare coupling satisfies $[9]_q[10]_q\,\alpha = q^{-1}$, where $9$ and $10$ are the crossing numbers of $T_{2,9}$ and $T_{3,5}$ and the $[10]_q$ coefficient is the second assumption. Multiplying by $q/\alpha$ gives the bare inverse coupling $q\,[9]_q[10]_q$.

*The numerator of the zero-mode term is the first Betti number.* The surface $M_{\text{Bring}}$ is closed, orientable and of genus $g = 4$ ([Bring's surface](#def:brings-surface); the genus is the one shared with the force carriers by [force-carrier uniqueness](#prop:force-carrier-bring-uniqueness)). A closed orientable genus-$g$ surface has a cell structure with one vertex, $2g$ edges and one face whose boundary word $\prod_i a_i b_i a_i^{-1} b_i^{-1}$ has zero total exponent in each edge. All cellular boundary maps vanish, so $H^1(M;\mathbb{R}) \cong \mathbb{R}^{2g}$ and $b_1 = 2g = 8$. By Hodge's theorem $H^1$ is the space of harmonic $1$-forms, which is why $b_1$ counts the zero modes.

*The denominator is the area, fixed by Gauss–Bonnet.* Bring's surface carries a hyperbolic metric of constant curvature $-1$, inherited from the $(2,4,5)$ triangle tiling of the hyperbolic plane \cite{riera-rodriguez-1992}. Gauss–Bonnet, $\int_M K\,dA = 2\pi\chi(M)$ with $K = -1$ and $\chi = 2 - 2g$, gives

$$
  \mathrm{Area}(M_{\text{Bring}}) \;=\; -2\pi\chi \;=\; 4\pi(g-1) \;=\; 12\pi .
$$

The tiling confirms this count directly. A hyperbolic triangle has area equal to its angle defect \cite[Theorems 7.13.1 and 10.4.3]{beardon1983}, \cite[Theorem 3.5.5]{ratcliffe}, which for angles $\pi/2, \pi/4, \pi/5$ is $\pi - \pi/2 - \pi/4 - \pi/5 = \pi/20$, and the $240$ triangles of the tiling give $240 \cdot \pi/20 = 12\pi$. The same tiling also recounts the numerator: its $240$ faces, $360$ edges and $114$ vertices give $\chi = 114 - 360 + 240 = -6$, so $b_1 = 2 - \chi = 8 = 2g$ again, and both terms of the ratio are read off one finite combinatorial object.

*The ratio.* Dividing,

$$
  \frac{b_1}{\mathrm{Area}} \;=\; \frac{2g}{4\pi(g-1)} \;=\; \frac{8}{12\pi} \;=\; \frac{2}{3\pi}.
$$

The genus enters twice: as $2g$ in the count of harmonic forms and as $g - 1 = 3$ in the area. The second identification expresses the same number through the sphere volumes $\mathrm{Vol}(S^2) = 4\pi$ and $\mathrm{Vol}(S^3) = 2\pi^2$, and it holds by direct arithmetic: $4\pi/(3 \cdot 2\pi^2) = 2/(3\pi)$.

*Assembly.* The first assumption states that the zero-mode density $b_1/\mathrm{Area}$ of Bring's surface is added to the tree term, with corrections of order $\alpha$. Substituting the two values computed above gives

$$
  \frac{1}{\alpha_{EM}} \;=\; q\,[9]_q[10]_q + \frac{2}{3\pi} + \mathcal{O}(\alpha).
$$

The substitution is the only step that uses the first assumption, and it treats the remainder as an unspecified quantity carried through unchanged; the value of the tree term is likewise taken from the projection above. The argument controls the zero-mode term exactly. It says nothing about the size of the $\mathcal{O}(\alpha)$ remainder beyond what the first assumption asserts. $\square$
