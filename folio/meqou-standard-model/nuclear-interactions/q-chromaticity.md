The three color tubes of the :refterm[Bring's surface]{#meqou-foundations:brings-surface} ([color tube interpretation](#meqou-geometry-and-mass:rem:color-tube-interpretation)) form a categorical basis for the color space. One subgroup $S_3$ of its automorphism group permutes them ([chirality of the trefoil](#meqou-geometry-and-mass:rem:chirality-trefoil)). This basis fails to span all colors with positive coefficients. This geometric restriction constitutes the topological origin of color confinement.

**The chromaticity problem.**

Classical color theory \cite{feynman1963} defines a coordinate system from any three primary colors $(r, g, b)$. No three primaries span the entire space of perceived colors with strictly positive coefficients. The spectral locus forms an irregularly curved region, but three primaries span only a flat triangle. This triangle necessarily excludes parts of the gamut, requiring negative coefficients for complete coverage.

This reflects the intrinsic geometry of the color space rather than a deficient choice of primaries. The spectral locus lies outside any triangular cone.

**The $q$-deformed color space.**

In the Descartes universe, the Skein module $\mathrm{Sk}_q(\mathbf{C})$ constitutes the color space. The three color tubes $(\mathbf{r}_z, \mathbf{g}_z, \mathbf{b}_z) = (x_2/x_1 - z, x_3/x_1 - z, x_4/x_1 - z)$ ([color tube fibers](#meqou-geometry-and-mass:def:color-tube-fibers)) supply the primary directions. Every element of $\mathrm{Sk}_q$ expands as a formal linear combination of knot types with $q$-polynomial coefficients.

The Skein relation

$$
  [L_+] - [L_-]
  = (q - q^{-1}) [L_0],
$$

with $L_+ = \sigma_i$ and $L_- = \sigma_i^{-1}$, enforces **negative coefficients** into the expansion. Solving for the negative crossing gives $[L_-] = [L_+] - (q - q^{-1})[L_0]$, whose smoothing coefficient $-(q - q^{-1})$ is negative for $q > 1$; this is the unavoidable negativity, and it provides the $q$-deformed analogue of chromaticity negativity. At $q = 1$ the smoothing coefficient vanishes, the relation reduces to $[L_+] = [L_-]$, and the negativity vanishes. For $q \neq 1$ a negative Skein coefficient remains mandatory: for $q < 1$ it appears instead in $[L_+] = [L_-] + (q - q^{-1})[L_0]$.

**Three primaries, three trefoils, one $S_3$.**

The automorphism group $S_5$ of Bring's surface contains the subgroup $S_3$ that permutes $x_2, x_3, x_4$ and fixes $x_0, x_1$. It is a quotient of the trefoil knot group $\langle x, y \mid x^2 = y^3 \rangle$. The three color sectors serve as the primaries of the categorical color space:

| Color | Trefoil copy | Color coordinate |
|-------|-------------|-----------------|
| Red | $T_{2,3}^{(r)}$ | $\mathbf{r}_z = x_2/x_1 - z$ |
| Green | $T_{2,3}^{(g)}$ | $\mathbf{g}_z = x_3/x_1 - z$ |
| Blue | $T_{2,3}^{(b)}$ | $\mathbf{b}_z = x_4/x_1 - z$ |

This one $S_3$ permutes the three color sectors. It is read as the color permutation symmetry of QCD.

**Necessity of confinement.**

Just as spectral colors require negative primary coefficients, some Skein elements carry negative coefficients in the color-tube basis.

An individual quark is an unknot strand carrying one crossing letter within a single :refterm[color tube]{#meqou-geometry-and-mass:color-tube-fibers}; the trefoil $T_{2,3}$ is the lepton partner of $\mathfrak{u}$ and $\mathfrak{d}$, not their knot type. This primary color fails to span the full Skein module with positive coefficients. Generic physical processes resolve into Skein sums containing $-(q - q^{-1})$ factors. These terms hold physical meaning only upon evaluation of the complete Skein sum. Isolated evaluation of a single color component yields a meaningless negative probability.

Confinement resolves this negativity. The color permutations are the elements of this $S_3$, and the combinations invariant under it are read as color-neutral. Only these are conjectured to have positive evaluations under the fibre functor:

$$
  \tau \colon \mathrm{Sk}_q(\mathbf{C}) \to \mathbb{R}_{\geq 0}.
$$

It is conjectured that $\tau$ is positive on the $S_3$-invariant submodule. Individual color components risk negative values, exactly as chromaticity coefficients become negative for spectral colors outside the primary triangle.

**The role of $T_{2,9}$.**

The three-fold cover $T_{2,9}$ ([force identification](#rem:force-knot-identification)) is conjectured to enforce this positivity. By interpolating all three color tubes along a single closed curve, $T_{2,9}$ binds the components into an $S_3$-invariant whole. Unbound trefoils permit isolated, potentially negative evaluations. The $T_{2,9}$ binding is conjectured to yield a positive $S_3$-invariant configuration.

Confinement emerges structurally from this torus knot architecture. A physical color-mixing apparatus requires all three primaries to synthesize a visible result. Similarly, $T_{2,9}$ wraps the three primary quarks into a closed, observable system.

**$q$-chromaticity coordinates.**

Following the CIE chromaticity diagram, the $q$-chromaticity coordinates of a Skein element $\psi \in \mathrm{Sk}_q$ normalize the $q$-coefficients $a_r, a_g, a_b$:

$$
  (\hat{c}_r, \hat{c}_g, \hat{c}_b)
  = 
  \frac{(a_r, a_g, a_b)}{a_r + a_g + a_b}.
$$

These coordinates sum to unity, spanning the $q$-simplex chromaticity triangle.

Color-neutral :refterm[hadron]{#hadron} states sit at the centroid $\hat{c}_r = \hat{c}_g = \hat{c}_b = 1/3$. Individual quarks push some coordinates above $1$ and drive others negative. These states fall outside the physical triangle, mirroring spectral colors outside a primary gamut.

The physical gamut containing all strictly positive $\tau$-evaluations forms a $q$-deformed convex region inscribed within the triangle. The $q$-spectral locus bounds this region, formed by the $q$-chromaticity projection of pure knot types. At $q = 1$, the gamut fills the entire triangle, rendering confinement unnecessary. At the physical :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$, the gamut shrinks. It excludes individual colors and admits only confined, near-centroid combinations.
