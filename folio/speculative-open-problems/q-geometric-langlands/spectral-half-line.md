The spectral coordinate mapping $\alpha_i = q^{\rho_i}$ translates the [Hasse--Weil bound](#quantum-observable-universe:thm:hasse-weil-bound) into a restriction on the Reeb spectrum. Here $|\alpha_i|^2 = q$ and $|q^{\rho_i}| = q^{\mathrm{Re}(\rho_i)}$. Equating exponents yields:

$$
\mathrm{Re}(\rho_i) = \frac{1}{2} \qquad \text{for all } \rho_i \in \mathrm{Spec}(\xi_q), \quad i = 1, \ldots, 8.
$$

All eight spectral exponents lie on the line $\mathrm{Re}(\rho_i) = 1/2$. This expresses the finite-field Weil bound in logarithmic spectral coordinates; reading those exponents as eigenvalues $\mathrm{Spec}(\xi_q)$ of a Reeb derivation is an interpretive identification rather than an established theorem (see the closing paragraph). In an explicit-formula expansion, each mode has amplitude $|X^{\rho_i}/[\rho_i]_q| = X^{1/2}/|[\rho_i]_q|$, giving square-root scaling.

The Hasse--Weil bound is the deep input here, and it is worth separating out what the *shallow* half of the Weil package already forces. The functional equation alone pairs the Frobenius eigenvalues by $\alpha \mapsto q/\alpha$; in the spectral coordinate this is $\rho \mapsto 1 - \rho$, so the eight real parts form a multiset symmetric about $1/2$ without yet lying on it. Summing that symmetry over the pairing gives

$$
\sum_{i=1}^{8} \mathrm{Re}(\rho_i) = 4 = g,
$$

the genus of Bring's curve, since the $8 = 2g$ eigenvalues pair off into $g$ reflected pairs each contributing $1$.

This is a weaker statement than the critical line --- real parts $\{0.3, 0.7\}$ satisfy it and violate the line --- but it is weaker in a useful direction. It is a single real number, it is the trace of the Reeb derivation on the eight fundamental modes, and it does not depend on the Castelnuovo--Severi inequality. The identification of $\mathrm{Spec}(\xi_q)$ with the Frobenius exponents is not established; this supplies a necessary condition against which a candidate $\xi_q$ can be tested before any of the harder machinery is invoked.
