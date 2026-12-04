**Conjecture.** In ${}^8\mathrm{Be} \to 2\alpha$ the two α clusters are fully preformed: the preformation factor $S_{\alpha\alpha}$ is $1$, so the width is the Gamow–Gurney–Condon WKB width alone (`width_eq_wkb`).

The row also uses the measured $Q_\alpha$ (AME2020). That is a measured input, not a conjecture, and stays labelled as such.

Lean: class `AlphaPreformationUnity` in [`ConditionalRowConjectures.lean`](../lean/QOU/Observations/ConditionalRowConjectures.lean).
**Conjecture.** The width of an α-cluster decay channel is $\Gamma = S\,\Gamma_{\mathrm{WKB}}$ with formation probability $S = 1$; for ${}^8\mathrm{Be}\to\alpha\alpha$, $S_{\alpha\alpha} = 1$.
**Conjecture (restated by the owner, 2026-12-04, as a bound).** The width of an α-cluster decay channel is $\Gamma = S\,\Gamma_{\mathrm{WKB}}$ with formation probability $0 \le S \le 1$; $S = 1$ is its largest value, used for ${}^8\mathrm{Be}\to\alpha\alpha$.

Under the bound, $\Gamma \le \Gamma_{\mathrm{WKB}}$ (proved). A width above the WKB width therefore refutes the WKB inputs (touching radius, barrier, assault rate), not $S$: the ${}^8\mathrm{Be}$ width is about $7.7$ times the WKB width at the $r_0^{\mathrm{FCC}}$ touching radius, so that radius is what fails. The quasi-spin formation rule $S = \kappa\,W_p W_n$ (with $\kappa$ open) is a refinement inside the bound that predicts only $\kappa$-free ratios, not a rival. The cluster model of Buck, Merchant and Perez also takes $S = 1$ for even-even emitters.

Lean: class `AlphaPreformationUnity`, theorems `AlphaPreformationUnity.width_le`, `width_le_wkb` and `no_preformation_of_width_gt` in [`NuclearBindingConjectures.lean`](../lean/QOU/Nuclear/NuclearBindingConjectures.lean).

A second Lean form of this conjecture (`QOU.Observations.ConditionalRowConjectures`) was moved to the Recycle Bin by the owner's card tap of 2026-12-04 ("Keep tapped forms, bin the others").
