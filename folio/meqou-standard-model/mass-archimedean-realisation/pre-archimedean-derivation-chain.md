A particle mass is derived from the :refterm[categorical action]{#meqou-foundations:categorical-action} of a :refterm[quantum observable universe]{#meqou-foundations:quantum-observable-universe}. Every intermediate quantity belongs to $\mathbb{Q}(q)$, with no analytic limits or empirical constants entering until the final Archimedean specialisation.

Three weak-sector inputs calibrate the framework: the :refterm[electron]{#electron-knot} mass $m_e$ fixes the unit, the :refterm[neutron]{#categorical-neutron} beta-sector bar-skew channel fixes $q_0$, and the pion mass fixes the orthogonal :refterm[meson]{#categorical-meson} scale. All other observables (nucleon masses, binding energies, and decay Q-values) are evaluated algebraically at $q_0$.

Steps 1--8 construct the categorical trace inside the Iwahori--Hecke algebra; Steps 9--11 extract physical values.

**Step 1: The categorical action**
A quantum observable universe supplies a braided category $\mathbf{C}$ acting on a state bundle, producing a :refterm[braid group]{#meqou-foundations:braid-group} representation $\rho_n$ whose $R$-matrix generates the strand crossings.

**Step 2: Holonomy to Hecke relation**
Yekutieli's surface integration maps the braided category to an Iwahori--Hecke algebra $H_n(q)$, where $R$-matrix flatness yields the quadratic relation $\sigma_i^2 = (q - q^{-1})\sigma_i + 1$. Splitting its eigenvalues into $\cosh(\ln q)$ and $\sinh(\ln q)$ separates binding from decay.

**Step 3: Knots and the unique trace**
Every :refterm[hadron]{#hadron} corresponds to a knot closure whose invariant is fixed unambiguously by Jones's uniqueness theorem for the Markov trace $\mathrm{tr}_M$, so mass, binding, and decay all arise from evaluating this single algebraic functional.

**Step 4: Operator selection**
The genus-four state space admits six independent crossing operators supplied by the Gröbner--Shirshov normal-form basis of $H_3(q)$, whose Wedderburn summands mirror the automorphism Prym decomposition of the curve.

**Step 5: Wedderburn blocks**
Semisimplicity decomposes $H_n(q)$ into Wedderburn matrix blocks indexed by partitions, turning the trace into a finite block-by-block sum. Matrix traces are evaluated in Hoefsmit's seminormal representations while the Wenzl branching rule supplies the central weights $y_\lambda(q)$.

**Step 6: The Frobenius integral and chirality**
The Markov trace is the Frobenius integral on the symmetric algebra $H_n(q)$, so its absolute value gives the categorical mass and the Kauffman framing formula supplies the ribbon twist matching a knot's chirality to its phase.

**Step 7: Normal forms and finite slices**
Gröbner--Shirshov rewriting reduces braid words to canonical normal forms; because the associated spectral sequence collapses at $E_2$, evaluations terminate at finite jet-order slices without infinite-series divergence.

**Step 8: Jet order**
Slice traversal tracks the jet order, and convergence verifies that the finite-slice evaluation agrees with the semiclassical $q \to 1$ limit.

**Step 9: Mass evaluation**
The Archimedean realisation evaluates the rational trace at $q_0$ and multiplies by $m_e$ to convert the symbolic invariant into a physical mass. The real part of the categorical volume yields the binding energy, while the imaginary part determines the decay Q-value.

**Step 10: Canonical knot identification**
A semidefinite program selects the canonical Hecke element by minimizing the Frobenius residual over Gröbner--Shirshov normal forms to identify the ground state, while its dual shadow prices determine which Wedderburn blocks saturate the binding-energy constraints.

**Step 11: Decay widths and binding**
A flavor-crossing change $\mathfrak{d} \to \mathfrak{u}$ produces the beta-decay Q-value as a difference of traces, and binding energy arises analogously from the difference between free and bound configurations.
