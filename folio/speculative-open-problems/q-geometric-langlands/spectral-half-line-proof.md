Everything rests on one fact about real powers: for real $q > 0$ and complex $\rho$, the modulus of $q^{\rho}$ sees only the real part of the exponent,

$$
|q^{\rho}| = q^{\mathrm{Re}(\rho)}.
$$

Indeed $q^{\rho} = \exp(\rho \ln q)$ with $\ln q$ real, and $|\exp(w)| = \exp(\mathrm{Re}\,w)$, so $|q^{\rho}| = \exp(\mathrm{Re}(\rho)\ln q) = q^{\mathrm{Re}(\rho)}$. The imaginary part of $\rho$ only rotates $q^{\rho}$ around the circle. This is also why the conclusions are well posed: the identification $\alpha_i = q^{\rho_i}$ fixes $\rho_i$ only up to adding multiples of $2\pi i/\ln q$, and that ambiguity never touches $\mathrm{Re}(\rho_i)$.

For item 1, the Hasse--Weil bound turns the two Weil inputs into the equality $|\alpha_i|^2 = q$, that is $|\alpha_i| = q^{1/2}$. The Reeb identification hypothesis replaces $\alpha_i$ by $q^{\rho_i}$, and the fact above gives $q^{\mathrm{Re}(\rho_i)} = q^{1/2}$. Because $q > 1$, the map $t \mapsto q^t$ on the reals is strictly increasing and so injective: taking logarithms gives $\mathrm{Re}(\rho_i)\ln q = \tfrac{1}{2}\ln q$, and $\ln q \ne 0$ can be cancelled. Hence $\mathrm{Re}(\rho_i) = \tfrac{1}{2}$.

For item 2 only the functional equation is used. It gives a permutation $\sigma$ of the eight indices with $\alpha_{\sigma(i)} = q/\alpha_i$. Through the identification this reads $q^{\rho_{\sigma(i)}} = q/q^{\rho_i}$. Taking moduli, $q^{\mathrm{Re}(\rho_{\sigma(i)})} = q^{1 - \mathrm{Re}(\rho_i)}$, and injectivity of $t \mapsto q^t$ again gives $\mathrm{Re}(\rho_{\sigma(i)}) = 1 - \mathrm{Re}(\rho_i)$. So the pairing $\alpha \mapsto q/\alpha$ acts on the spectral coordinate as the reflection $\rho \mapsto 1 - \rho$ in the line $\mathrm{Re} = \tfrac{1}{2}$. Write $S = \sum_i \mathrm{Re}(\rho_i)$. Since $\sigma$ only reorders the indices, $S = \sum_i \mathrm{Re}(\rho_{\sigma(i)}) = \sum_i \bigl(1 - \mathrm{Re}(\rho_i)\bigr) = 8 - S$, so $S = 4$. The count $8 = 2g$ of eigenvalues is what makes this the genus. The Castelnuovo--Severi inequality never entered, which is why item 2 is a test a candidate $\xi_q$ can face without the deep half of the Weil package.

The hypothesis is used exactly once in each item, to replace $\alpha_i$ by $q^{\rho_i}$; without it the argument says nothing about $\xi_q$. In the Lean formalisation it is the class `HasReebSpectralCoords`, which has no instance (bean `qou-rsid`), and the Weil inputs are the class `IsWeilZeta`; the corollary is `spectral_half_line_package`, assembled from `reeb_spectrum_on_critical_line` and `reeb_spectrum_sum_re`.
