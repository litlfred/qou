Classical kinetic pressure arises from billiard-ball momentum transfer at a boundary. This classical derivation assumes point particles, elastic reflection, and a passive wall. All three assumptions fail in the QOU.

First, particles are knots, not points. The configuration $K$ is a braid closure inside the :refterm[Reeb bundle]{#meqou-foundations:reeb-bundle} $S^3 \to \mathcal{S}_p$. 

Second, the boundary takes part in the Hecke algebra. Momentum transfer at $\partial U$ goes through the :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing}. A morphism $K$ approaching $\partial U$ pairs directly with the boundary datum via $\langle K|_{\partial U}\,,\, \partial U \rangle_A$, yielding a scalar in $\mathrm{End}_{\mathbf{C}}(\emptystrand)$.

Third, the $q$-anomaly from $d_q^2 \neq 0$ is proposed to make the momentum transfer inelastic, with each interaction with the boundary shifting the action by $\delta \mathfrak{S}_q \propto \hbar_q^2$. This shift is not derived, and by [the site-count power law](#meqou-standard-model:prop:site-count-power-law) a constant correction of this kind cannot come from counting sites. If it holds, it gives a finite-size correction to the pressure.

On that hypothesis, the [boundary pressure](#rem:quantum-pressure-remark) has no classical analogue and vanishes as $q \to 1$ (where $\hbar_q \to 0$). For the free knot gas, whose partition function is constructed, the correction is zero and the equation of state is the quantum ideal gas law. 

Operationally, :refterm[quantum pressure]{#quantum-pressure} measures the rate at which the partition function scales under dilation of $U$. Expanding $U$ by $\delta V_q$ admits new knot configurations into $\mathrm{Conf}(U)$. As the Reeb bundle gains volume, geometrically longer braids become available. The pressure quantifies the structural information cost, measured in units of $T_q$, per unit volume of these newly available configurations.
