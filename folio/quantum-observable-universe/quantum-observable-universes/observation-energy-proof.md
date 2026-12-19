The proposition has three parts of different kinds. The first is an exact identity about the function $\hbar_q = 1 - q^{-1}$, which the statement takes as the measure of the quantum energy; the second is a first-order expansion of the action, which uses the $C^{1,1}$ hypothesis on how the action depends on $q$; the third says that the quantum data leave the classical energy free. Throughout, an [observation](#def:observation) with positive perturbation moves the aether deformation parameter from $q$ to $q + \delta q$ with $q > 0$ and $\delta q > 0$.

**(1) The quantum energy increases.** Subtracting the two values of $\hbar$, the constant terms cancel and

$$
  \hbar_{q+\delta q} - \hbar_q = q^{-1} - (q + \delta q)^{-1} = \frac{(q + \delta q) - q}{q(q + \delta q)} = \frac{\delta q}{q(q + \delta q)} .
$$

The numerator and both factors of the denominator are positive, so the difference is positive. Equivalently, $\hbar_q$ is strictly increasing on $q > 0$, with derivative $q^{-2}$. Any positive perturbation of the aether therefore raises $\hbar_q$, by an amount that shrinks like $\delta q / q^2$ deep in the quantum regime.

**(2) The action deforms to first order.** The [categorical action](#def:categorical-action) $\mathfrak{S}_q = \mathrm{tr}(\Phi)$ depends on $q$ through the Lagrangian endomorphism $\Phi$. The displayed expansion is Taylor's theorem at $q$, and the $C^{1,1}$ hypothesis is what makes the remainder second order. Write the increment as a chord slope, $\mathfrak{S}_{q+\delta} - \mathfrak{S}_q = \delta \cdot m(\delta)$. Since a $C^{1,1}$ function is the integral of its derivative, $m(\delta)$ is the average of $\partial\mathfrak{S}/\partial q$ over the segment from $q$ to $q + \delta$, and if that derivative is Lipschitz with constant $L$ there, then $m(\delta)$ differs from $\partial\mathfrak{S}_q/\partial q$ by at most $L|\delta|$. The remainder $\mathfrak{S}_{q+\delta} - \mathfrak{S}_q - \delta\,\partial\mathfrak{S}_q/\partial q$ equals $\delta$ times this difference of slopes, so it is bounded by $L\,\delta^2$ for $|\delta| \leq \delta q$, which is the $O((\delta q)^2)$ term.

**(3) The classical energy has no fixed sign.** Part (1) uses only $q$ and $\delta q$, and part (2) only the function $q \mapsto \mathfrak{S}_q$. The classical energy is further data that this information does not constrain: with the same $q$, $\delta q$, $\hbar$ and $\mathfrak{S}$, a classical energy that increases with $q$ and one that decreases with $q$ are both compatible. So the quantum data force the quantum energy up but do not determine whether the classical energy rises or falls.

Part (2) uses the $C^{1,1}$ hypothesis only through its consequence, the chord-slope bound $|m(\delta) - \partial\mathfrak{S}_q/\partial q| \leq L|\delta|$ for $|\delta| \leq \delta q$, and that bound needs differentiability only on the segment $[q - \delta q, q + \delta q]$, by the mean-value inequality. Part (1) uses only $q > 0$ and $\delta q > 0$. $\square$
