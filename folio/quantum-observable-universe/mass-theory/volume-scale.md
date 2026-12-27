Let $K$ be a hyperbolic knot or link, let $\mathrm{Vol}(K)$ be the hyperbolic volume of its complement, and let $\hbar_q = 1 - q^{-1}$ be the [quantum Planck constant](#def:quantum-planck-constant) for $q \neq 1$. The **:defterm[volume scale]{#volume-scale}** of $K$ is

$$
  \mathfrak{v}_q(K) = \frac{\mathrm{Vol}(K)}{\hbar_q^{2}} .
$$

A torus knot or link has volume $0$, and its volume scale is $0$.

The volume comes from geometry alone and does not depend on $q$. All of the $q$-dependence is in the factor $\hbar_q^{-2}$, which grows without bound as $q \to 1$. The scale is defined wherever $\hbar_q$ is a unit, and there it is the only solution $s$ of $s\,\hbar_q^{2} = \mathrm{Vol}(K)$.

**Why the square.** The constant $\hbar_q$ is the step of the $q$-difference $\Delta_p F(x) = F(x) - F(px)$, with $p = q^{-1}$, and $\theta_p = \Delta_p/\hbar_q$ is the angular momentum of that calculus. Its square $\theta_p^{2}$ is a second-order operator, so it carries two steps. Summing $\theta_p^{2} F$ over two directions undoes both of them. Each direction gives one factor $1/\hbar_q$. For every continuous $F$ with $F(0) = 0$ and $F(1) = \mathrm{Vol}(K)$, and for $q > 1$, the sum is

$$
  \lim_{N \to \infty} \sum_{a,b<N} \bigl(\theta_p^{2} F\bigr)\bigl(p^{a+b}\bigr) = \mathfrak{v}_q(K) ,
$$

by the telescoping identity of [the cone sum](#prop:cone-sum-figure-eight-volume). For the figure-eight knot, $F$ can be taken to be a volume function itself, twice the Bloch–Wigner function along a ray.

This sum is an area sum turned into a boundary term. It is [the commuting case of the discrete non-abelian Stokes theorem](#rem:cone-nonabelian-stokes), so its non-abelian correction is zero.

**Mirror images.** The scale does not see handedness. A knot and its mirror image have the same volume, by Mostow–Prasad rigidity, and so the same scale. The invariant that sees handedness is the Chern–Simons invariant, which [changes sign under the mirror](#prop:complex-volume-sign-placement). On the side of $q$, replacing $q$ by $q^{-1}$ sends $\hbar_q$ to $-q\,\hbar_q$. The square removes the sign, and what is left is $\mathfrak{v}_{q^{-1}}(K) = q^{-2}\,\mathfrak{v}_q(K)$.

**The vacuum ring.** Let $\delta = q + q^{-1}$ be the loop value. The parameter $q$ is a root of $x^{2} - \delta x + 1$, so it lives in a [quadratic extension of the vacuum ring](#def:aether-parameter), and so does $\hbar_q$. Its square needs the extension only through a factor $q$, because $q\,\hbar_q^{2} = \delta - 2$ ([$q$-integers over the vacuum ring](#prop:q-integers-over-vacuum-ring)). Hence

$$
  (\delta - 2)\,\mathfrak{v}_q(K) = q\,\mathrm{Vol}(K) .
$$

**What it is used for.** The scale is not a readout of the model. Readouts are values in the ground ring ([quantum observable universe](#def:quantum-observable-universe)), and [no element of a ground ring that keeps the classical point $q = 1$ equals it](#prop:volume-scale-not-mass). It is seen only through the calibration relations, where a measured mass ratio is set equal to an expression in $\mathfrak{v}_q(4_1) \approx 206.8$ ([calibration inputs](#rem:calibration-inputs)). Those equalities are inputs, and no result here derives them. In particular the volume scale is not the mass of $K$, which is a trace ([mass identity](#def:mass-identity)).
