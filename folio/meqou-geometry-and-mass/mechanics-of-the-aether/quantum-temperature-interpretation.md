Classical statistical mechanics defines temperature implicitly through the Boltzmann distribution $\rho \propto e^{-\beta H}$, where $\beta = 1/(k_B T)$ enforces energy conservation. In the QOU, $\beta_q$ has a direct operational meaning: it is the number of steps in one Reeb circuit. Temperature is the share of a circuit covered in one step of the quantum :refterm[aether]{#meqou-annexes:aether}, not a statistical average over kinetic energies.

**Surface character of temperature.**
The entropy $S_q(U)$ integrates strictly over the surface $\partial U$, guided by two principles.

First, the non-abelian Stokes theorem converts the bulk curvature integral to a boundary holonomy. The flatness conditions render this integral independent of the bounding surface choice. Entropy constitutes pure boundary datum.

Second, the :refterm[Frobenius pairing]{#meqou-foundations:frobenius-pairing} is non-degenerate, so the categorical trace detects every nonzero endomorphism of $U$. Non-degeneracy alone does not bound the number of distinguishable states in $U$ by data on $\partial U$; no such bound is proved here, and the reading of $\partial U$ as controlling the state count is a heuristic, not a holographic theorem. Temperature, as the energy derivative of entropy, inherits whatever boundary character the entropy has from the first principle.

**:refterm[Classical limit]{#meqou-foundations:classical-limit-functor}.**
As $q \to 1$, $T_q \to 0$ and $\beta_q \to \infty$, sending $S_q(U) \to S_{\mathrm{classical}}(U)$. The non-abelian Stokes integral degenerates to the classical Gauss law. The Frobenius trace becomes the ordinary matrix trace. The :refterm[Boltzmann constant]{#boltzmann-constant} emerges as $k_B = \hbar_q / T_{\mathrm{phys}}$ in the correspondence limit, where physical temperature $T_{\mathrm{phys}}$ is measured in SI units.
