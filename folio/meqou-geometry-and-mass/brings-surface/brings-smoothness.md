Bring's surface $\mathcal{S}$ ([Bring's surface](#meqou-foundations:def:brings-surface)) is a *smooth* algebraic variety. The three power-sum constraints intersect transversely in $\mathbb{P}^4$, so it has no singular points. The six topological defects identified in [color bundles](#rem:color-bundles), where the discriminant $\Delta(z)$ vanishes and two color sheets $X_i,X_j$ collide, are singularities of the *projection* $\pi\colon\mathcal{S}\to\mathbb{P}^1(\mathbb{C})$, not of the surface itself.

**Resolution in the $x_j$ coordinates.**
At a branch point $z=z_c$ where $x_2=x_3$, define the local color coordinate $\delta=x_2-x_3$. In a neighbourhood of the defect, the weak ratio satisfies

$$
  z-z_c \sim \delta^2.
$$

While the projection map develops a ramification cusp, $\delta$ passes smoothly through zero, carrying the geometry from one sheet to the other. The curve is smooth there, so blowing it up at the branch point changes nothing, and no external resolution is required. The sphere $\mathcal{S}_c$ attached to the branch point comes from blowing up the plane with coordinates $(X, z)$ that contains the [colour cubic](#prop:color-elliptic).

**Resolution in the $w_k$ coordinates.**
The DFT mixes all five $x_j$ into every resolvent $w_k$ ([Lagrange resolvent transform](#meqou-foundations:prop:lagrange-resolvent-transform)). Thus no single $w_k$ vanishes at a branch point. The Briggs--Klein chart ([Briggs--Klein chart](#def:briggs-klein-chart)) remains smooth throughout $0<r<\infty$. The radial parameter $r=\lvert w_1\rvert^2$ is regular on $\mathcal{S}$, and the $C_5$ orbits $w_k\mapsto\zeta^k w_k$ foliate the surface without fixed points. The infinite torsion and eigenvalue crossings visible in the base $\mathbb{P}^1(\mathbb{C})$ are artefacts of projecting away the internal degrees of freedom that the $w_k$ retain.

**Spectral note (literature).** On compact hyperbolic surfaces with large automorphism groups, the decomposition of each Laplacian eigenspace into irreducible representations of the full automorphism group constrains eigenvalue multiplicities. For the Bolza surface (genus $2$, automorphism group $GL_2(\mathbb{Z}_3)\rtimes\mathbb{Z}_2$) this method gives multiplicity $3$ for $\lambda_1$, conditional on a stated conjecture supported numerically, and multiplicity $4$ for $\lambda_2$; the Klein quartic (genus $3$) is treated the same way \cite[Abstract, Ch. 3--4]{cook2021}. The method applies in principle to Bring's surface with its automorphism group $S_5$. This paper makes no claim about the Laplacian spectrum of Bring's surface, so the citation records an available technique, not a closed gap.
