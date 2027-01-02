*Let $\Delta\theta_{\mathrm{H_2S}} \approx +2.1^\circ$ denote the opening of the H--S--H bond angle above the pure-$p$ base $\theta_0 = 90^\circ$. This residual is conjectured to equal the $q$-deformed Chern--Simons holonomy (the monodromy phase around the singular fibre $\zeta_\ell$) of the chiral $3p_z$ lone-pair braid $\beta_{3p_z}$ evaluated on the chirality cell $V_{(2,1)}$, the standard Wedderburn block of signed content zero (equivalently, the $q$-Dirac kernel $D_q^2(\lambda)=0$):*

$$
  \Delta\theta_{\mathrm{H_2S}}
  \;=\;
  \arg \mathrm{Res}_{q=\zeta_\ell}\!\Bigl[\,\Phi_q \cdot
        \mathrm{tr}_{M,(2,1)}\bigl(\beta_{3p_z}\bigr)\Bigr].
$$

*Equivalently, $\Delta\theta$ is the bar-anti-symmetric ($P_{\mathrm{skew}}$, odd-in-$h$) part of the chiral lone pair's $S^3$ braid holonomy. This is the chiral channel the framework otherwise projects away. It vanishes for the bar-symmetric (self-dual, palindromic) lone pairs of $\mathrm{H_2O}$, which is why $\mathrm{H_2O}$ carries no chiral holonomy term beyond its bar-symmetric $sp^3$ rehybridization.*

**Concrete realisation**

A third-row (pure-$p$) atom retains a small residual $s$-character $f_s = (1/\sqrt5)/(n-1)^2$ that opens the $90^\circ$ base toward sp$^3$:

$$
  \theta(n) \;=\; 90^\circ \;+\; \frac{1}{\sqrt5}\cdot
    \frac{\arccos(-\tfrac13) - 90^\circ}{(n-1)^2}.
$$

| | $n$ | predicted | observed |
|---|---|---|---|
| $\mathrm{H_2S}$ | $3$ | $92.18^\circ$ | $92.1^\circ$ |
| $\mathrm{H_2Se}$ | $4$ | $90.97^\circ$ | $91.0^\circ$ |
| $\mathrm{H_2Te}$ | $5$ | $90.54^\circ$ | $90.0^\circ$ |

Both $\mathrm{H_2S}$ and $\mathrm{H_2Se}$ match the observation within $0.1^\circ$. The coefficient is the Bring (quintic) constant $1/\sqrt5$, the $S^3$-embedding chiral curvature surfacing as the quintic $\sqrt5$ of Bring's surface. The size dependence is inverse-square in the $s$–$p$ gap. The concrete content of the conjecture is that the chiral residue is the $1/\sqrt5$ Bring curvature, inverse-square in central-atom size. This is a Bring-grounded near-match constrained by two data points. The exact $\zeta_\ell$ monodromy remains the formal target.

Independently of this open $\zeta_\ell$ holonomy identification, [the coupled core--valence Koszul hybridization theorem](#thm:core-valence-koszul-hybridization-and-bond-angles) and [the row-$2$ Coulson--Bent rehybridization theorem](#thm:row2-coulson-bent-and-bcs-alpha-preformation) derive a parameter-free algebraic bond-angle curve across Rows $2$--$5$ without the two-point $1/\sqrt5$ ansatz: spin-$1$ Schur projection fixes the inner-$p$ barrier $\kappa_p(n, q) = (n - 2)[3]_q$ (excluding filled inner $d$-shells), strict Pauling--Coulson monotonicity governs the heavy-hydride opening above $90^\circ$ as $n$ increases, and heteroleptic $K_4$ trace conservation supplies the $3 : 4$ second-row closing of $\mathrm{NH_3}$ and $\mathrm{H_2O}$ ([compared across twelve hydrides in Volume III](#meqou-empirics:rem:core-valence-koszul-hybridization-and-bond-angles-comparison)). What remains open in the conjecture above is specifically whether the $\zeta_5$ Chern--Simons monodromy on $V_{(2,1)}$ reproduces the third-row chiral phase.

The value $\sqrt5$ is [the quadratic Gauss sum of $\mathbb{Z}_5$](#meqou-geometry-and-mass:lem:quintic-gauss-sum-sqrt5), and its geometry is [the trefoil and cinquefoil on $\Sigma_4$](#meqou-geometry-and-mass:prop:bring-trefoil-cinquefoil-channel): the chiral channel is the trefoil $T_{2,3}$ (Seifert genus $1$) and the $\zeta_5$ is the cinquefoil $T_{2,5}$ (genus $2$). These are distinct torus knots sharing Bring's $\Sigma_4$ (genus $4$) and linked by $\mathrm{Aut}(B) = S_5$.

**Bring curve versus hyperelliptic quintic.** Distinguish the global *Bring curve* (a genus-4 curve in $\mathbb{CP}^4$ whose $S_5$ characters fix the $2 \times 2$ Picard-Fuchs matrix and depth-2 recurrence for the mass tower) from the *hyperelliptic quintic* $\mathcal{X}_5 \colon y^2 = x^5 - 1$. The latter is a separate curve of genus $2$, whose symmetry of order $5$ has the same characters. It is not embedded in Bring's surface. The chiral normalisation specifically relies on this symmetry.

The $\sqrt5$ is supplied by the $\mathbb{Z}_5$-orbit quadratic Gauss sum $\bigl(\sum_k \zeta_5^{k^2}\bigr)^2 = 5$ carried by the first Lagrange resolvent $w_1$, which has the same weight under $\mathbb{Z}_5$ as the coordinate $x$ of the hyperelliptic quintic $\mathcal{X}_5$. That structural scaffold is established. Evaluating the exact analytic Picard-Lefschetz monodromy of the $\zeta_5$-residue on the homology of $y^2 = x^5 - 1$ to formally return precisely $1/\sqrt5$ and the $+2.1^\circ$ phase remains open.
