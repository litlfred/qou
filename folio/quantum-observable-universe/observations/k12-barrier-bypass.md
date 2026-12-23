The Hoefsmit matrix-evaluation programme ([the Wedderburn-weighted nuclear shell-structure conjecture](#conj:magic-numbers-from-q), [Hoefsmit seminormal-form evaluation](../braids-and-knots/hoefsmit-seminormal-form.md)) verifies the magic-number ladder at small partition sizes $k = 3, \dots, 10$ by direct computation of Wedderburn weights from seminormal-form matrices. At $k \geq 12$ the number of partitions $|\{\lambda \vdash k\}|$ — and hence the dimension of the Hecke algebra block-decomposition — grows combinatorially. This blocks the matrix-evaluation approach from confirming saturation at $\{50, 82, 126\}$.

The homological formulation analytically bypasses this barrier. The homological-condensation conjecture ([Proposition (homological shell condensation): BB-stratified $E_\infty^{p,>0}(n) = 0$ at magic $n$](../mass-archimedean-realisation/homological-shell-condensation.md)) predicts the saturated-shell pattern by a structural argument about the Białynicki-Birula stratification. The argument does not depend on the partition size, so it applies at $n = 50, 82, 126$ once the conjecture holds.

**Scope of the matrix-evaluation programme's verification**

The matrix-evaluation programme produces, for each $n \leq 10$ and each $\lambda \vdash n$:

* The seminormal-form matrices for $\sigma_1, \dots, \sigma_{n-1}$ acting on $V_\lambda$.
* The full-twist eigenvalue $q^{2c(\lambda)}$ via direct multiplication.
* The BB-stratified spectral-sequence entries $E_\infty^{p, q}(n)$ by computing the :refterm[descent]{#descent}-graded jet algebra at level $n$ and reading off cohomology.

At $n \in \{2, 8\}$ (and partial coverage of $n = 20$ via branching-rule extrapolation from $n = 10$) the matrix-evaluation results agree with the predictions of the homological framework. $E_\infty^{p, q}(n) = 0$ for $q > 0$. The full-twist acts as the identity on the saturated $\Phi_n$. Empirical computational verification holds at the small magic numbers.

**Limits of the matrix-evaluation programme**

At $n = 12$, the partition count exceeds memory budgets for exact-rational seminormal-form computation. At $n \geq 50$, the combinatorial explosion is unrecoverable on present hardware. Matrix-evaluation confirmation of the higher-magic ladder $\{50, 82, 126\}$ would remain out of reach even with more hardware, because the method itself is mismatched to the target. The seminormal form is a per-partition object. The saturated-shell content is a structural object.

**Contribution of the homological framework**

The higher-magic conjecture is a structural statement about combinatorial objects. For each $n \in \mathfrak{M}$, the existence of a self-conjugate partition $\lambda \vdash n$, which then has $c(\lambda) = 0$, is a finite combinatorial statement and needs no matrix computation. What remains conjectural is the structural identification of these partitions with the categorical mass support.

**Empirical-verification reframing**

The historical empirical scorecard ([the Wedderburn-weighted nuclear shell-structure conjecture](#conj:magic-numbers-from-q)) records agreement deltas $+33.2, +20.4, +4.4$ between framework predictions and CODATA \cite{codata2022} at $\{2, 8, 20\}$. Under the homological formulation, these deltas serve as empirical computational verifications of the homological prediction at small magic numbers. They confirm that the homological framework reproduces the matrix-evaluation results where both are available, and that the structural part of the conjecture aligns with observation.

The higher-magic deltas are now predictions of the homological framework alone. Their empirical comparison against CODATA at $\{50, 82, 126\}$ serves as a forward test rather than a back-fit. This remark interprets the conjecture that [some functional of the Wedderburn-weighted Hoefsmit character data at $q_0$ carries nuclear shell structure](#conj:magic-numbers-from-q) only. It makes no new logical claim; it documents the change of evidential status established by the homological formulation.
