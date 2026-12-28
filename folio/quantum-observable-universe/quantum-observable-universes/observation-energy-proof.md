The proposition has three parts of different kinds. The first is an exact identity about the function $\hbar_q = 1 - q^{-1}$, which the statement takes as the measure of the quantum energy; the second is a first-order expansion of the action, which uses the $C^{1,1}$ hypothesis on how the action depends on $q$; the third says that the quantum data leave the classical energy free. Throughout, a [probe increment](#def:probe-increment) with positive perturbation moves the aether deformation parameter from $q$ to $q + \delta q$ with $q > 0$ and $\delta q > 0$.

**(1) The quantum energy increases.** Subtracting the two values of $\hbar$, the constant terms cancel and

$$
  \hbar_{q+\delta q} - \hbar_q = q^{-1} - (q + \delta q)^{-1} = \frac{(q + \delta q) - q}{q(q + \delta q)} = \frac{\delta q}{q(q + \delta q)} .
$$

The numerator and both factors of the denominator are positive, so the difference is positive. Equivalently, $\hbar_q$ is strictly increasing on $q > 0$, with derivative $q^{-2}$. Any positive perturbation of the aether therefore raises $\hbar_q$, by an amount that shrinks like $\delta q / q^2$ deep in the quantum regime.

**(2) The action deforms to first order.** The [categorical action](#def:categorical-action) $\mathfrak{S}_q = \mathrm{tr}(\Phi)$ depends on $q$ through the Lagrangian endomorphism $\Phi$. The displayed expansion is Taylor's theorem at $q$, and the $C^{1,1}$ hypothesis is what makes the remainder second order. For $0 \le \delta \le \delta q$ put $\rho(\delta) = \mathfrak{S}_{q+\delta} - \mathfrak{S}_q - \delta\,\partial\mathfrak{S}_q/\partial q$. Then $\rho(0) = 0$, and $\rho'(\delta) = \partial\mathfrak{S}_{q+\delta}/\partial q - \partial\mathfrak{S}_q/\partial q$ is at most $L\delta$ in absolute value by the Lipschitz hypothesis. The function $\tfrac12L\delta^2$ also starts at $0$ and has derivative $L\delta$. So $|\rho|$ can never overtake it, by the mean-value inequality, and $|\rho(\delta q)| \le \tfrac12 L(\delta q)^2$. For $\mathfrak{S}_q = \tfrac12Lq^2$ every inequality is an equality, so the constant cannot be lowered.

**(3) The classical energy has no fixed sign.** Part (1) uses only $q$ and $\delta q$, and part (2) only the function $q \mapsto \mathfrak{S}_q$. The classical energy is further data that this information does not constrain: with the same $q$, $\delta q$, $\hbar$ and $\mathfrak{S}$, a classical energy that increases with $q$ and one that decreases with $q$ are both compatible. So the quantum data force the quantum energy up but do not determine whether the classical energy rises or falls.

Part (2) needs differentiability only on the segment $[q, q + \delta q]$. Part (1) uses only $q > 0$ and $\delta q > 0$. $\square$
