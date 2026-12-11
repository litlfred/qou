**Time relative to the observer.**
In the QOU formalism, time is not an absolute background parameter but is relative to the observer. The "time" experienced by an observer is the **computational time** required to evaluate the state space leading to or following from that point. This discrete sequence of Planck operations acts as the metric of temporal distance; the underlying definition is [information-theoretic time](#def:information-theoretic-time).

## Categorical dynamics

At the Planck length, geometric coordinates give way to a purely categorical framing of the observer and the time step. Let the observable universe $M$ be an object in a category $\mathbf{C}$ with a terminal object $\mathrm{pt}$.

**Point morphisms and particles.** A geometric "point" is a morphism $p : \mathrm{pt} \to M$. A particle is not a point but a section over points: a morphism $s : M \to E$ into a bundle $E \to M$ whose composition with the projection is the identity. The state of the particle at a point is the composition of $p$ with $s$.

**Functorial evolution.** Dynamical evolution is modeled as an endofunctor on the category, or equivalently as an endomorphism $\mathrm{TimeStep} : M \to M$. The "flowed" state of a point under one Planck time step is the composition

$$
  p \;\mapsto\; p \circ \mathrm{TimeStep} .
$$

## The unification dictionary

The framework treats time-step evolution as a generic endofunctor. One expects — by analogy with the coherence theorems for braided monoidal categories — that a functorial time step preserving the QOU invariants is naturally isomorphic to the fundamental braiding action; this uniqueness is a heuristic identification here, not a proved statement. Under that identification, four conceptual domains would describe the same underlying mechanism of the discrete computational Planck step:

| Conceptual domain | Mechanism / object | Evolution action |
| --- | --- | --- |
| **Category theory** | Point morphism $p : \mathrm{pt} \to M$ | Endofunctor $F$, flow $p \circ F$ |
| **Algebraic / knot theory** | State-space braiding | $R$-matrix operator $\check{R}$, Markov trace |
| **Conformal field theory** | Exceptional divisor $\mathcal{S}_p$ | Vertex operator $Y(a, z)$, OPE singularity |
| **Information theory** | Computational spacetime | Discrete Planck operation, evaluation step |

Read this dictionary as a proposed correspondence: the computational time-step functor acting on point morphisms would be instantiated by the $R$-matrix operator on the state space, which in turn evaluates as a vertex-operator insertion on Bring's surface.

## Bring's surface and the emergence of spacetime

The relationship between time, algebraic distance, and computational cost is carried by the first two coordinates of [Bring's surface](#def:brings-surface). Bring's surface has $2$ complex dimensions; under the action of the natural involution these supply the $4$ real dimensions interpreted as physical spacetime. The first two coordinates of Bring's surface map into the computational spacetime metric.

**Relative distance as computational cost.**
On this reading, physical distance is relative computational time: the separation between two events is the number of discrete lattice applications of the $R$-matrix (dependent on the local aether deformation parameter $q$) required to connect their state spaces. While this computational distance is relative to the observer, it remains consistent across observers: the algebraic consistency of the state space (the Yang--Baxter equations on the $R$-matrix) makes the computational distance agree across observers, so macroscopic symmetries such as Lorentz covariance would emerge as information-theoretic agreement. This recovery of Lorentz covariance is an interpretive expectation, not a derivation.

## The aether deformation parameter and the mass ratio

In the trace-based mass channel, composite and elementary masses are governed by Markov-trace invariants of their braid and link representations against the scaling energy $\mathfrak{E}_0$,

$$
  \mathfrak{m}(K) \;\approx\; \mathrm{tr}_M(K, q) \cdot \mathfrak{E}_0 .
$$

In dimensionless ratios between states, the overall energy unit cancels, tying the aether deformation parameter $q$ directly to observable mass ratios ([epistemic status of the calibrations](#rem:epistemic-status-of-calibrations)). In the active calibration, $q_0$ is locked primarily by the proton-to-electron mass ratio through the Borromean binding identity

$$
  2\,\frac{\mathrm{Vol}(4_1)}{\hbar_q^2}\,F_{\mathrm{Bor}}(q) - 12 \;=\; \frac{\mathfrak{m}_{\mathfrak{p}}}{\mathfrak{m}_e} ,
$$

where $\hbar_q = 1 - q^{-1}$ $F_{\mathrm{Bor}}(q)$ is the closed-form Borromean binding factor and the offset $12$ is a fitted input, not yet derived, while charged-lepton generation ratios are evaluated on the three-strand / two-component link ladder (with the standalone muon period-coupling relation held pending rederivation from $\sigma_0^4\sigma_1^{-1}$).

This algebraic lock suggests a physical reading of the aether modulus $q$: rather than an unobservable background constant, $q$ is reflected directly in dimensionless baryon-to-lepton mass ratios. Promoting $q$ to a local field $q(p)$ that responds to extreme local curvature or gauge interactions would manifest observationally as a coordinated shift in $\mathfrak{m}_{\mathfrak{p}}(p)/\mathfrak{m}_e(p)$ across the spacetime lattice. Both the local-field promotion of $q$ and any resulting spatial drift remain open conjectures about the algebraic mass lock.
