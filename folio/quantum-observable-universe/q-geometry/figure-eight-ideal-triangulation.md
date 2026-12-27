*Let $w = e^{i\pi/3}$, so $w^3 = -1$ and $w^2 - w + 1 = 0$, and let $T$ be the
ideal triangulation made of two copies of the ideal tetrahedron of shape $w$. Then the first
dihedral angle of each tetrahedron is $\pi/3$; the two edge equations of the figure-eight
gluing,*

$$
w^4\Bigl(\frac{1}{1-w}\Bigr)^{2} = 1,
\qquad
\Bigl(\frac{1}{1-w}\,\bigl(1 - \tfrac{1}{w}\bigr)^{2}\Bigr)^{2} = 1,
$$

*hold; and the volume of $T$ is $2\,\mathrm{Cl}_2(\pi/3) = \mathrm{Vol}(4_1)$.*

*Proof.* Both edge equations are :refterm[polynomial]{#polynomial} identities modulo $w^2 - w + 1$, so they reduce to
the minimal polynomial $w^2 - w + 1$ of the shape over $\mathbb{Q}$, whose splitting field is
$\mathbb{Q}(\sqrt{-3})$. The other two dihedral angles are also $\pi/3$, since
$1/(1-w) = w$ and $1 - 1/w = w$ for this $w$; that is a one-line computation. The shape lies on the unit
circle, where the [Kummer–Bloch–Wigner identity](#thm:kummer-bloch-wigner-identity) gives the
volume of one tetrahedron as $\mathrm{Cl}_2(\arg w) = \mathrm{Cl}_2(\pi/3)$ with no radial
argument; there are two tetrahedra. $\square$

So the volume constant $2\,\mathrm{Cl}_2(\pi/3)$ fixed in the
[Habiro reading of $\langle 4_1 \rangle_N$](#prop:figure-eight-kashaev-habiro-reading), the value
of this triangulation, and the limit in
[the volume conjecture for $4_1$](#thm:volume-conjecture-figure-eight-borromean) are one object.
The shapes and edge equations are those of Thurston's triangulation of the figure-eight complement
\cite{thurston1978}; the volume of the regular ideal tetrahedron is [$\mathrm{Cl}_2(\pi/3)$](#thm:ideal-tetrahedron-volume).

The proposition does not say that $T$ triangulates $S^3 \setminus 4_1$. Let $\Gamma$ be the image of
Riley's parabolic representation of the figure-eight knot group \cite{riley1972}. In Riley's
coordinates the regular ideal tetrahedra $T_1 = (\infty, -\omega, 0, 1)$ and
$T_2 = (\infty, -1, 0, \omega)$, given by their ideal vertices with $\omega = w^2 = e^{2\pi i/3}$, form an
explicit ideal triangulation, and its face pairings, which generate $\Gamma$, its two edge cycles and
its cusp condition are proved. By Poincaré's polyhedron theorem \cite{ratcliffe}, which is proved here for
ideal tetrahedra, the tetrahedra tile $\mathbb{H}^3$ under $\Gamma$, so the volume of
$\mathbb{H}^3/\Gamma$ is $2\,\mathrm{Cl}_2(\pi/3)$. This is proved too. That $\Gamma$ is the holonomy of the complete
hyperbolic structure on $S^3 \setminus 4_1$, so that this is the volume of the complement, is
Thurston's hyperbolisation together with Mostow rigidity; it is cited. That $\Gamma$ is isomorphic to the
knot group is proved: [Riley's representation is injective](#prop:ideal-gluing-presentation).
