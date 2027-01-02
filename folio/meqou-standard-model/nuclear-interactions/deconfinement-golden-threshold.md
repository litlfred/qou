The quark-gluon plasma (QGP) deconfinement transition corresponds to the **golden-ratio point** of the Descartes elliptic curve ([golden ratio threshold](#rem:golden-ratio-degeneration)). Hadrons dissolve into free quarks and gluons.

**Deconfinement mechanism.**
Color confinement in QOU is enforced by the $S_3$-invariance of the Skein module on :refterm[Bring's surface]{#meqou-foundations:brings-surface} ([chromaticity](#rem:q-chromaticity)). Only $S_3$-invariant combinations of knots in the three color tubes are conjectured to yield positive $\tau$-evaluation. This $S_3$-invariance is a property of the **smooth elliptic fiber** $\mathcal{E}_q$. The fiber relates the three color tubes.

At $q_{\mathrm{gold}} = 1/\varphi^2 \approx 0.382$, the constant Weierstrass coefficient $r$ of the elliptic fiber vanishes and changes sign. The fiber stays smooth: it is $y^2 = x^3 + x$, with $j = 1728$ and an extra symmetry of order $4$ that fixes the real root and exchanges the two complex roots. At this point:
1. The $S_3$ symmetry that enforces color neutrality **breaks**.
2. The $q$-chromaticity gamut **expands to fill the entire triangle**.
3. On this picture, individual quarks acquire **positive probability**. They are no longer confined.

This is deconfinement. It is a phase transition at the point where the coefficient $r$ of the fiber that enforces confinement changes sign.

**First-order character.**
The QGP transition in QCD lattice simulations is first-order for three or more light quark flavors. In QOU, the first-order character is visible algebraically.
1. **Sign change of $r$.** The discriminant of $\mathcal{E}_q$ is $-16(4p^3 + 27r^2)$, negative for every $q > 0$ because $p(q) > 0$, so the curve is smooth with one real component on both sides of $q_{\mathrm{gold}}$. What changes at $q_{\mathrm{gold}}$ is the sign of $r$: positive above, zero at $q_{\mathrm{gold}}$, negative below.
2. **Latent heat.** The energy difference between the confined phase and the deconfined phase is finite. In crossing-energy units, the latent heat per baryon is
$$
  \mathcal{L}
   \sim 
  \tfrac{1}{2}(n_+ + n_-)\bigl[(q + q^{-1}) -
  (q_{\mathrm{gold}} + q_{\mathrm{gold}}^{-1})\bigr]
$$
   This is nonzero for $q \neq q_{\mathrm{gold}}$.
3. **Order parameter.** The order parameter is the **$j$-invariant** of the elliptic fiber. $j(q) = 1728 \cdot 4p^3/(4p^3 + 27r^2)$ is finite and continuous for every $q > 0$, since $p > 0$. It reaches its maximum $1728$ exactly at $q_{\mathrm{gold}}$, where $r = 0$, and is smaller on both sides. The Polyakov loop jumps from zero (confined) to nonzero (deconfined) at the transition.

**Effective $q$ at finite temperature.**
The physical :refterm[aether]{#meqou-annexes:aether} has $q = q_0$. Temperature changes the **effective :refterm[crossing energy]{#crossing-energy}** available to disrupt the Borromean structure. At temperature $T$, thermal fluctuations supply energy $\sim k_B T$ per degree of freedom. Deconfinement occurs when thermal energy matches the binding energy of the Borromean word per baryon:

$$
  k_B T_c
   \sim 
  \tfrac{1}{2}(q + q^{-1}) \cdot n_{\mathrm{link}},
$$

where $n_{\mathrm{link}}$ is the number of crossings of the Borromean word. The effective $q$ at which the **chiral structure of the fiber is thermally disrupted** is $q_{\mathrm{gold}}$.

This identifies the QGP transition temperature with the stability margin:

$$
  \frac{k_B T_c}{\Lambda_{\mathrm{QCD}}}
   \sim 
  \frac{q - q_{\mathrm{gold}}}{q}
  = 
  \frac{q_0 - 0.382}{q_0}
   \approx  0.656.
$$

**Golden ratio threshold.**
The QGP phase transition is not at a new scale or coupling constant. It is the same golden ratio that appears at the golden point of the chiral fiber, the Penrose tiling, and the $E_8$ McKay correspondence. Its appearance as the deconfinement boundary is forced by the $S_5$ symmetry of Bring's surface. The minimal polynomial $s^2 + s - 1 = 0$ governs both the chiral fiber structure and the confinement mechanism. When $r$ changes sign, confinement breaks.

**Phase diagram.**
| $q_{\mathrm{eff}}$ | Phase | Fiber | Color | Hadrons |
|---------------------|-------|-------|-------|---------|
| $q > 1$ (low $T$) | Confined hadronic | Smooth, $\Delta < 0$, $r > 0$ | Confined ($S_3$-inv only) | Stable baryons, mesons |
| $q_{\mathrm{gold}} < q < 1$ | Intermediate | Smooth, $\Delta < 0$, $r > 0$ | Partially confined | Unstable resonances |
| $q = q_{\mathrm{gold}}$ | Critical | Smooth, $r = 0$, $j = 1728$ | Deconfining | QGP onset |
| $q < q_{\mathrm{gold}}$ | Deconfined QGP | Smooth, $\Delta < 0$, $r < 0$ | Free quarks | No stable hadrons |
