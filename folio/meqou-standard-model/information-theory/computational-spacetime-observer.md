**The step count relative to the observer, and causal acyclicity.**
The [clock](#meqou-foundations:def:categorical-time) of the category needs no observer. The step count does: the separation in steps between two configurations counts the discrete crossing applications required to advance the state space from one configuration to the next. Because each crossing strictly increments the writhe degree on braid words and on the braid group $B_n$ ([crossing-application chains](#meqou-foundations:lem:crossing-application-chains)), the precedence relation is well-founded and admits no closed causal loops ([no closed causal chains](#meqou-foundations:rem:no-goedel-closed-chains)), ruling out fixed-level self-referential causal cycles before any continuum metric is introduced.

**Categorical dynamics**

At the scale of single steps, geometric coordinates give way to a purely categorical framing of the observer and the time step. Let the observable universe $M$ be an object in a category $\mathbf{C}$ with a terminal object $\mathrm{pt}$.

**Point morphisms and particles.** A geometric "point" is a morphism $p : \mathrm{pt} \to M$. A particle is not a point but a section over points: a morphism $s : M \to E$ into a bundle $E \to M$ whose composition with the projection is the identity. The state of the particle at a point is the composition of $p$ with $s$.

**Functorial evolution.** Dynamical evolution is modeled as an endofunctor on the category, or equivalently as an endomorphism $\mathrm{TimeStep} : M \to M$. The "flowed" state of a point under one Planck step is the composition

$$
  p \;\mapsto\; p \circ \mathrm{TimeStep} .
$$

**The unification dictionary**

The framework models single-tick evolution as a generic endofunctor. By analogy with coherence theorems for braided monoidal categories, a functorial time step preserving the QOU invariants corresponds to the fundamental braiding action; this uniqueness is a heuristic identification here, not a proved theorem. Under that identification, four conceptual domains describe the same discrete Planck step:

| Conceptual domain | Mechanism / object | Evolution action |
| --- | --- | --- |
| **Category theory** | Point morphism $p : \mathrm{pt} \to M$ | Endofunctor $F$, flow $p \circ F$ |
| **Algebraic / knot theory** | State-space braiding | $R$-matrix operator $\check{R}$, Markov trace |
| **Conformal field theory** | Exceptional divisor $\mathcal{S}_p$ | Vertex operator $Y(a, z)$, OPE singularity |
| **Information theory** | Step count | Discrete Planck operation, evaluation step |

Read this dictionary as a proposed correspondence: the computational time-step functor acting on point morphisms would be instantiated by the $R$-matrix operator on the state space, which in turn evaluates as a vertex-operator insertion on Bring's surface.

**Bring's surface and computational distance**

The first two coordinates $x_0, x_1$ of [Bring's surface](#meqou-foundations:def:brings-surface) are its pair coordinates, and the other three are its color coordinates ([the split](#meqou-geometry-and-mass:rem:brings-qou-4tuple)). The pair coordinates label points of the base; they are neither positions nor times. Distance is read off from step counts instead.

**Relative distance as computational cost.**
On this reading, physical distance is relative computational time: the separation between two events is the number of discrete lattice applications of the $R$-matrix (dependent on the local aether deformation parameter $q$) required to connect their state spaces. While this computational distance is relative to the observer, it remains consistent across observers: the algebraic consistency of the state space (the Yang--Baxter equations on the $R$-matrix) makes the computational distance agree across observers, so macroscopic symmetries such as Lorentz covariance would emerge as information-theoretic agreement. This recovery of Lorentz covariance is an interpretive expectation, not a derivation.

**The aether deformation parameter and the mass ratio**

In the trace-based mass channel, composite and elementary masses are governed by Markov-trace invariants of their braid and link representations against the scaling energy $\mathfrak{E}_0$,

$$
  \mathfrak{m}(K) \;\approx\; \mathrm{tr}_M(K, q) \cdot \mathfrak{E}_0 .
$$

In dimensionless ratios between states, the overall energy unit cancels, tying the local aether deformation parameter $q$ directly to observable mass ratios ([epistemic status of the calibrations](#meqou-empirics:rem:epistemic-status-of-calibrations)). In the local ambient patch of the universe, the parameter value $q_0$ is determined algebraically from the proton-to-electron mass ratio through the Borromean trace relation

$$
  2\,\frac{\mathrm{Vol}(4_1)}{\hbar_q^2}\,F_{\mathrm{Bor}}(q) - 12 \;=\; \frac{\mathfrak{m}_{\mathfrak{p}}}{\mathfrak{m}_e} ,
$$

where $\hbar_q = 1 - q^{-1}$, $F_{\mathrm{Bor}}(q)$ is the closed-form Borromean trace factor, and the integer topological subtraction $12$ is fixed by the constituent strand accounting rather than adjusted as a free parameter, while charged-lepton generation ratios are evaluated on the three-strand and two-component link ladder.

This algebraic lock suggests a physical reading of the aether modulus $q$: rather than an unobservable background constant, $q$ is reflected directly in dimensionless baryon-to-lepton mass ratios. Promoting $q$ to a local field $q(p)$ that responds to extreme local curvature or gauge interactions would manifest observationally as a coordinated shift in $\mathfrak{m}_{\mathfrak{p}}(p)/\mathfrak{m}_e(p)$ across the spacetime lattice. Both the local-field promotion of $q$ and any resulting spatial drift remain open conjectures about the algebraic mass lock.
