*In the setting of the [categorical Lagrangian](#def:categorical-lagrangian), write the [categorical Dirac operator](#def:categorical-dirac-operator) as $\mathcal{D}_\nabla = q^{-1}\nabla + \hbar_q\,v$ with $v = \iota_\xi\nabla$ and $\hbar_q = 1 - q^{-1}$ the [quantum Planck constant](#def:quantum-planck-constant). Grouping by degree in $v$, $\mathcal{L}_q = \mathcal{L}_2 + \mathcal{L}_1 + \mathcal{L}_0$ in $\mathrm{End}_{\mathbf{C}}(A)$ with*

$$
\begin{aligned}
  \mathcal{L}_2 &= \hbar_q^2\, v^2, \\
  \mathcal{L}_1 &= q^{-1}\hbar_q\,(\nabla v + v \nabla) + \hbar_q\,\bigl(\psi^* \otimes v\psi\bigr), \\
  \mathcal{L}_0 &= q^{-2}\,\nabla^2 + q^{-1}\,\bigl(\psi^* \otimes \nabla\psi\bigr),
\end{aligned}
$$

*and the Legendre transform along $v$, $\mathcal{H}_{\mathrm{vel}} = 2\,\mathcal{L}_2 + \mathcal{L}_1 - \mathcal{L}_q$, equals $\mathcal{L}_2 - \mathcal{L}_0$.*

**Proof.** Expand $\mathcal{D}_\nabla^2 = q^{-2}\nabla^2 + q^{-1}\hbar_q(\nabla v + v\nabla) + \hbar_q^2 v^2$, keeping the order of $\nabla$ and $v$, and $\psi^* \otimes \mathcal{D}_\nabla\psi = q^{-1}(\psi^* \otimes \nabla\psi) + \hbar_q(\psi^* \otimes v\psi)$ by linearity of $\otimes$ in each variable. Collecting the terms by their number of factors $v$ gives the split. Then $2\mathcal{L}_2 + \mathcal{L}_1 - (\mathcal{L}_2 + \mathcal{L}_1 + \mathcal{L}_0) = \mathcal{L}_2 - \mathcal{L}_0$. $\square$

Only addition, composition and the scalars $q^{-1}$, $\hbar_q$ are used: no division by $2$, no commutation of $\nabla$ with $v$, and no trace. The degree-one terms, the gyroscopic anticommutator and the matter coupling along $v$, cancel in $\mathcal{H}_{\mathrm{vel}}$. The [categorical Hamiltonian](#def:categorical-hamiltonian) is the phase-space form of this transform after an action trace.
