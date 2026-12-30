The [chirality barrier](#meqou-empirics:rem:time-reversal-energy-barrier) dictates infinite energy for chirality reversal in the observable sector. The [cosmological limits](#meqou-foundations:ex:cosmological-limits) specify two regimes lacking this topological protection.

**At the Big Bang ($q \to \infty$).**

The Frobenius form degenerates: $\int_A(f^\dagger f) \sim q^{-1} \to 0$. The [Heisenberg commutator](#meqou-foundations:rem:heisenberg-commutator) $[\hat{X}, \hat{P}]_q \to J$ is maximal. Observables become maximally non-commutative. The positive-definiteness axiom vanishes.

Here, $q$ acquires an imaginary part $\theta \neq 0$. The [complex aether interpretation](#meqou-foundations:rem:complex-aether-interpretation) allows continuous fiber chirality rotation. The [exceptional divisor](#meqou-foundations:def:exceptional-divisor) $\mathcal{S}_p$ supports phase rotation $\mathcal{X}_\varphi$ between trefoils and their mirrors. Chirality flips occur in the fibers.

This meets Sakharov's conditions:
1. Frobenius degeneration enables baryon number violation.
2. The deformation magnitude $r = \lvert q\rvert$ supplies CP violation. **Not the phase:** the framework's matter-antimatter discriminant is $\delta_{\mathrm{CP}} = (r^2-1)/(r^2+1)$ for every $\theta$, so $\theta$ is absent from it (see [CP violation evidence](#meqou-empirics:sec:cp-violation-evidence)). In this regime that strengthens the condition rather than weakening it: as $q \to \infty$ the discriminant tends to $1$, its maximum, whereas the phase-based reading would have needed an imperfect projection to leave a residual $\theta_{\mathrm{res}}$.
3. The Big Bang provides non-equilibrium.

Condition 2 being satisfied *maximally* does not close baryogenesis; it sharpens what remains. The framework's asymmetry at the :refterm[aether]{#meqou-annexes:aether} anchor already exceeds the observed baryon-to-photon ratio by $\approx 1.7\times10^{8}$, so the open object is a suppression, not a further source of asymmetry (again [CP violation evidence](#meqou-empirics:sec:cp-violation-evidence)).

**At heat death ($q \to 1$).**

The Hopf algebra becomes cocommutative. The [quantum Planck constant](#meqou-foundations:def:aether-parameter) vanishes. The Descartes color tubes collapse to a single $\mathrm{U}(1)$ phase tube ([$\mathrm{U}(1)$-equivariant reduction](#meqou-foundations:prop:u1-equivariant-reduction)). The crossing-energy asymmetry $q - q^{-1} \to 0$ disappears. At $q = 1$ the :refterm[electron]{#electron-knot} and muon words $\sigma_0\sigma_1\sigma_0$ and $\sigma_0^4\sigma_1^{-1}$ ([symmetry-preserving lepton generators](#rem:symmetry-preserving-leptons)) both become swaps of two strands in $S_3$, which no conjugation-invariant function separates. Their closed links stay different, and the leading-order mass ratio $\mathrm{Vol}(4_1)/\hbar_q^2$ of the [calibration inputs](#rem:calibration-inputs) diverges.

**Categorical picture (conjectural).**

This requires a category of QOU degenerations $\mathbf{QOU}_{\mathrm{deg}}$ with morphisms preserving structure while selectively degrading axioms:

- The **initial object** represents the Big Bang ($q = \infty$, degenerate Frobenius form).
- The **terminal object** is [Bring's surface](#meqou-geometry-and-mass:thm:descartes) ($q = 1$); the theorem proves terminality among universes over $\mathcal{O}_q(\mathrm{SU}(2))$ up to gauge equivalence, for $q^2 - 1$ invertible, and the Bring QOU exists when every $q^n - 1$ is a unit ([Bring's surface as a QOU](#meqou-geometry-and-mass:rem:brings-is-qou-passage)), so it does not cover $q = 1$.
- The **observable era** is the full subcategory with $1 < q < \infty$.

**The :refterm[aeon boundary]{#aeon-boundary}.**

The $1 < q < \infty$ regime enforces chirality conservation:

1. **Big Bang**: Frobenius degeneration lifts the observability constraint. Chirality flips occur freely.
2. **Observable era**: Chirality is frozen.
3. **Heat death**: The $q \to 1$ limit erases chirality distinctions.

In a cyclic universe, exceptional divisors reset topology at the aeon boundary. The conjecture is that this transition is a morphism from the terminal object of one $\mathbf{QOU}_{\mathrm{deg}}$ to the initial object of the next.
