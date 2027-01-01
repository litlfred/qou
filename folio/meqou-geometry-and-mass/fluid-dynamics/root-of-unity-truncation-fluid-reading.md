*This remark records a reading, not a claim.* It rests on [the $q$-deformed Aubin--Lions lemma](#conj:q-aubin-lions), [the anti-parallel vortex-collision singularity](#conj:ns-counterexample), [the critical exponent of the enstrophy divergence](#conj:critical-exponent), [smoothness through the brane tower](#meqou-foundations:def:blowup-yekutieli), [the vorticity lower bound](#conj:vorticity-lower-bound) and [the regularity breakdown scenario](#conj:regularity-breakdown). Within that conditional anti-parallel vortex-pair model, with core aspect ratio $\kappa(t)$, it reads [the truncation at roots of unity](#prop:root-of-unity-truncation) as saying that any singular behaviour can arise only in the accumulation $\kappa \to \infty$, and that

$$
  \text{limiting collision singularity}
  \iff
  \kappa(t) = O(1).
$$

In the generic regime $q > 1$, conditional [global regularity](#conj:q-ns-wellposedness) models smooth evolution.

**Finite-dimensionality at each root of unity.**

At a fixed root of unity $q = e^{i\pi/\kappa}$, a truncated $q$-NS Galerkin model retains at most $(\kappa-1)/2$ active vortex modes:

- Within generic $q > 1$: modes above $[k]_q > \mathrm{Re}(N)^{1/2}$, for a flow spanning $N$ grains, undergo exponential damping while remaining nonzero.
- At a root of unity: modes with $j > (\kappa-2)/2$ vanish in the quotient category, leaving a finite-dimensional ODE system that is globally smooth by Picard--Lindelöf.

**The $q = 1$ accumulation.**

As $\kappa \to \infty$, $q = e^{i\pi/\kappa} \to 1$ and the cutoff $j_{\max} = (\kappa-2)/2 \to \infty$ unlocks infinitely many modes. Under the conditional hypotheses above, no fixed finite truncation blows up, so any singularity of the limiting family is purely an infinite-mode accumulation effect as $\kappa \to \infty$.

**Connection to the core aspect ratio.**

At a fixed root of unity $q = e^{i\pi/\kappa}$, restricting core-boundary Fourier modes to $j \leq (\kappa-2)/2$ models the core aspect ratio $\kappa(t) = a_\perp/a_\parallel$ by a trigonometric polynomial of degree at most $(\kappa-1)/2$, obeying the Bernstein inequality $|\kappa'(t)| \leq N\|\kappa\|_\infty$. Within this finite-mode ansatz, one obtains a level-dependent upper bound

$$
  \sup_{t < T^*} \kappa(t)
   \leq 
  1 + C \cdot (\kappa - 1)
$$

for a constant $C$ independent of $\kappa$, which diverges linearly as $\kappa \to \infty$ ($q \to 1$).

**The conditional growth-rate question.**

The conditional [vorticity lower bound](#conj:vorticity-lower-bound) requires uniform control $\sup_t \kappa(t) \leq C$ independent of $\kappa$, whereas the finite-mode bound $1 + C(\kappa-1)$ grows with $\kappa$. Within this collision ansatz, three asymptotic regimes are distinguished:

- If $\kappa(t) \leq C_0$ uniformly in $\kappa$: the core cross-section remains of bounded aspect ratio and the conditional lower bound of [the vorticity lower bound](#conj:vorticity-lower-bound) yields singular vorticity growth as $t \to T^{*-}$.
- If $\kappa(t) \sim \kappa$: the core flattens into a sheet at the rate new modes unlock, so the lower bound $\omega \geq c/(T^*-t)$ need not hold and the limiting flow may remain regular.
- If $\kappa(t) \sim \kappa^\beta$ with $0 < \beta < 1$: the ansatz predicts singular concentration only for $\beta < 1/2$.

*Geometric scope of $\kappa(t)$.* The core aspect ratio $\kappa(t)$ measures the cross-sectional core shape only and cannot be identified with a Levi-form condition number $\lambda_{\max}/\lambda_{\min}$. On the three-dimensional flow domain the Levi datum of the vorticity plane field is the single scalar $\xi\cdot\mathrm{curl}\,\xi$ ([core Levi form](#prop:core-levi-form)), so there is no eigenvalue pair and no condition number, and any direct blow-up implication from non-degenerate Levi data is refuted by steady Beltrami solutions ([Levi degeneracy conjecture](#conj:levi-degeneracy)).
