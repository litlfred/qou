*Let $y_1$ be the root of $X^3 - 2X^2 + 3X - 1$ with $\operatorname{Im} y_1 > 0$, and set
$\mathrm{V}_{5_2} := 3\,D(y_1)$, where $D(z) = \Lambda(\theta_1) + \Lambda(\theta_2) + \Lambda(\theta_3)$
is the Bloch–Wigner function written through the three dihedral angles
$\theta_1 = \arg z$, $\theta_2 = \arg\bigl(1/(1-z)\bigr)$, $\theta_3 = \arg(1 - 1/z)$ of the ideal
tetrahedron of shape $z$. Then:*

1. *(angle and dilogarithm forms)*
   $$
   \mathrm{V}_{5_2}
   = 3\bigl(\Lambda(\theta_1) + \Lambda(\theta_2) + \Lambda(\theta_3)\bigr)
   = 3\bigl(\operatorname{Im}\mathrm{Li}_2(y_1) + \log|y_1|\,\arg(1 - y_1)\bigr),
   $$
   *where $\mathrm{Li}_2$ is the analytic continuation of the dilogarithm to the upper half plane;*
2. *the angles satisfy $\theta_1 + \theta_2 + \theta_3 = \pi$ and the law of sines
   $|y_1| = \sin\theta_2 / \sin\theta_3$;*
3. *the triangulation $T$ made of three ideal tetrahedra with shapes $y_1$, $1/(1-y_1)$, $y_1$ has
   volume $\mathrm{V}_{5_2}$;*
4. *at $z = y_1$, $z' = 1/(1-z)$, $z'' = 1 - 1/z$, the three equations below hold; they are the
   three edge rows of $T$'s gluing data, with the middle tetrahedron relabelled:*
   $$
   z^2 z' (z'')^4 = 1, \qquad z^2 (z')^2 (z'')^2 = 1, \qquad z^2 (z')^3 = 1 .
   $$

*Proof.* Item 1: the first form is the definition. The second is the
[Kummer–Bloch–Wigner identity](#thm:kummer-bloch-wigner-identity) at $y_1$, which lies in the
upper half plane, and the continued function is the one used. Item 2: the angles of any shape in the upper half plane
sum to $\pi$, and the second statement is the
[ideal-tetrahedron law of sines](#thm:ideal-tetrahedron-law-of-sines). Item 3: the middle shape
$1/(1-y_1)$ is the relabelling of $y_1$, which permutes the three angles cyclically and leaves the
volume unchanged ([relabelling invariance](#prop:ideal-tetrahedron-relabelling-invariance)); so
$T$ has volume $3\,D(y_1)$. Item 4: clearing denominators, the first and third equations are the
:refterm[polynomial]{#polynomial} $y^3 - 2y^2 + 3y - 1$ times a unit, so they hold at the root
$y_1$; the second is $(z z' z'')^2 = (-1)^2$ and holds for every shape. $\square$

The defining cubic is equivalent to $y^2 = (1-y)^3$. Item 4 therefore says that the geometric gluing
condition is this algebraic equation. Since $|y_1| > 1$ ([shape bounds](#lem:five-two-shape-bounds)),
the :refterm[power series]{#power-series} of $\mathrm{Li}_2$ does not converge at $y_1$, which is why
item 1 uses the continued function.
The formalisation proves the edge equations at $y_1$; it does not state the converse.

The shapes and the three edge rows are those SnapPy reports for the $5_2$ complement
\cite{culler2024}. They are used as the definition of $T$, and every statement above is then proved
from the cubic, with no numerical input. Evaluated to 79 digits, $\mathrm{V}_{5_2}$ agrees with
SnapPy's recorded volume $2.82812208833\ldots$; that agreement checks the definition and is not part
of the proposition.

The proposition does not say that $T$ triangulates $S^3 \setminus 5_2$. Let $\Gamma$ be the image of
Riley's parabolic representation of the $5_2$ knot group at the root $u = 1 - y_1$ of
$u^3 - u^2 + 2u - 1$ \cite{riley1972}. In Riley's coordinates three placed ideal tetrahedra of shape
$y_1$ form an explicit ideal triangulation, and its face pairings, which generate $\Gamma$, its edge
cycles and its cusp condition are proved. The identification of the volume of $\mathbb{H}^3/\Gamma$
with $\mathrm{V}_{5_2}$ is conditional only on Poincaré's polyhedron theorem \cite{ratcliffe}. That $\Gamma$ is the holonomy of the
complete hyperbolic structure on $S^3 \setminus 5_2$, so that $\mathrm{V}_{5_2}$ is its hyperbolic
volume, is Thurston's hyperbolisation together with Mostow rigidity \cite{thurston1978}, with the
volume formula of Neumann and Zagier \cite{neumann-zagier1985}; it is cited. The volume conjecture for $5_2$ \cite{ohtsuki2016} is not
formalised.
