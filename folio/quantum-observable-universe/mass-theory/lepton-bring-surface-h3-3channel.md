*For any single-generator torus-knot candidate $K_\ell = \sigma_1^{2m+1}$ in the two-strand lepton torus-knot tower ($T(2,3), T(2,5), T(2,7)$, compared against the primary three-strand link ladder $2^2_1, 4^2_1, 5^2_1$), the additive Wedderburn volume $\hat V_\ell^{\mathrm{full}}$ evaluates via the $H_3$ 3-channel Plancherel-weighted character sum:*

$$
  \hat V_\ell^{\mathrm{full}}
  \;=\;
  W_{\mathrm{sym}} \cdot q^{2m+1}
  \;+\;
  W_{\mathrm{std}} \cdot (a_{2m+1}\, h + 2\, b_{2m+1})
  \;+\;
  W_{\mathrm{alt}} \cdot (-q^{-1})^{2m+1},
$$

*where $W_\lambda$ are the $H_3$ Plancherel weights, $(a_{2m+1}, b_{2m+1})$ are the Hecke recursion coefficients of $\sigma_1^{2m+1} = a_{2m+1}\sigma_1 + b_{2m+1}$, and $h = q - q^{-1}$.*

The three terms are the characters of $\sigma_1^{2m+1}$ on the three $H_3$ blocks. In Young's seminormal basis ([hoefsmit1974](#cite:hoefsmit1974)) $\sigma_1$ acts diagonally, by $q$ on a tableau with $1, 2$ in one row and by $-q^{-1}$ with $1, 2$ in one column; the block $(2,1)$ has one tableau of each kind, so its character is $q^{2m+1} + (-q^{-1})^{2m+1}$, and since both eigenvalues are roots of $x^2 = hx + 1$ this equals $a_{2m+1} h + 2 b_{2m+1}$ (Lean `chi_std_pow`).

The framework embeds nucleons on the Bring surface via 3 quark color tubes. The lepton embedding utilizes the 3 $H_3$ Wedderburn channels. Both configurations project 3-fold :refterm[aether]{#aether} representations into single observables. The $H_3$ evaluation satisfies the cohomological discipline linking 3 calibration inputs to 3 Wedderburn channels.

Evaluating the :refterm[electron]{#electron-knot} $\sigma_1^3$ gives $\hat V_e^{\mathrm{full}} \approx 0.524$ at the proton pin $q_0$. The tau candidate $T(2,7)$ gives $\hat V \approx 1.314 > q_0$, breaching the $\mathrm{Li}_2^q$ convergence radius and diverging. The lepton mass evaluation requires the Higgs coupling resolution.
