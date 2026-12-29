The three $q$-deformed kinematic quantities, $q$-momentum ([q-momentum](#def:q-momentum)), $q$-angular momentum ([q-angular momentum](#def:q-angular-momentum)) and $q$-energy ([q-energy](#def:q-energy)), form a **$q$-deformed Noether dictionary**. Each arises from a symmetry of the categorical action $\mathfrak{S}_q$ ([categorical action](#meqou-foundations:def:categorical-action)) through the [variational equations](#meqou-foundations:prop:variational-equations), as in Noether's theorem.

| Symmetry | Generator | Conserved quantity ($q = 1$) | $q$-Deformed quantity | Source |
|----------|-----------|-------|---------|--------|
| Time translation ([clock](#meqou-foundations:def:categorical-time)) | Reeb flow $\xi_R$, after transcription | Energy $E$ | $\mathfrak{E}_q(K)$ | Categorical action $\mathfrak{S}_q$ |
| Spatial translation | Braid stabilisation | Momentum $p$ | $p_q(\beta)$ (writhe) | Markov II shift |
| Rotation | $\mathrm{SU}(2)$ action | Angular momentum $J^2$ | $J_q^2 = [j]_q[j+1]_q$ | $\mathrm{SU}_q(2)$ Casimir |
| Gauge | :refterm[Quantum gauge group]{#meqou-foundations:quantum-gauge-group} $G_q$ | Charge | :refterm[Coulomb charge]{#meqou-standard-model:coulomb-charge} $Q(K)$ | Tannaka–Krein reconstruction |

**:refterm[Classical limit]{#meqou-foundations:classical-limit-functor}.** At $q = 1$, the $q$-deformations collapse: $\hbar_q \to 0$, $[n]_q \to n$, and each $q$-quantity reduces to its classical counterpart. Noether's theorem holds exactly, and the [variational equations](#meqou-foundations:prop:variational-equations) yield the categorical transport equation and the discrete Ampère law.

**$q$-Anomaly.** At $q \neq 1$, the correspondence **deforms** rather than breaks. The key mechanism is $d_q^2 \neq 0$ ([non-vanishing of $d_q^2$](#meqou-foundations:prop:categorical-dq-squared)): the $q$-differential does not square to zero. The classical chain of "symmetry $\Rightarrow$ closed current $\Rightarrow$ conserved charge" acquires a correction term at each step.

1. **Energy** is not naively conserved in transitions. The $Q$-value of a nuclear decay differs from the sum of product kinetic energies by a $q$-anomaly $\delta_q \propto \hbar_q^2$. A shift in the effective :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} absorbs the "missing" energy. The conserved quantity is the **full categorical action** evaluated at the shifted $q$.
2. **Momentum** acquires an anomalous correction $\delta p_q \propto \hbar_q$ from the non-commutativity of the Iwahori--Hecke algebra.
3. **Angular momentum** remains exactly conserved (the $\mathrm{SU}_q(2)$ Casimir commutes with the coproduct), but its eigenvalues are $q$-deformed: $[j]_q[j+1]_q \neq j(j+1)$.

Noether's theorem **survives the $q$-deformation**, but the conserved quantities become categorical. They live in the Hecke algebra $H_n(R, q)$, not in classical phase space. The archimedean (numerical) values obtained via the fibre functor $\tau$ carry $q$-corrections; their physical readings are given in Volume II.
