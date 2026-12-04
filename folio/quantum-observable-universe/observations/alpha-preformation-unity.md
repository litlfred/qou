**Conjecture.** In ${}^8\mathrm{Be} \to 2\alpha$ the two α clusters are fully preformed: the preformation factor $S_{\alpha\alpha}$ is $1$, so the width is the Gamow–Gurney–Condon WKB width alone (`width_eq_wkb`).

The row also uses the measured $Q_\alpha$ (AME2020). That is a measured input, not a conjecture, and stays labelled as such.

Lean: class `AlphaPreformationUnity` in [`ConditionalRowConjectures.lean`](../lean/QOU/Observations/ConditionalRowConjectures.lean).
**Conjecture.** The width of an α-cluster decay channel is $\Gamma = S\,\Gamma_{\mathrm{WKB}}$ with formation probability $S = 1$; for ${}^8\mathrm{Be}\to\alpha\alpha$, $S_{\alpha\alpha} = 1$.

$S$ is a formation probability, so $0 \le S \le 1$, and $S = 1$ is its largest value. Any $S \le 1$ gives $\Gamma \le \Gamma_{\mathrm{WKB}}$ (proved), so a width above the WKB width refutes the WKB inputs (touching radius, barrier, assault rate), not $S$. The cluster model of Buck, Merchant and Perez also takes $S = 1$ for even-even emitters. This conjecture must agree with the quasi-spin formation law $S = \kappa\,W_p W_n$ studied for heavy emitters, which has $\kappa$ open.

Lean: class `AlphaPreformationUnity`, theorems `AlphaPreformationUnity.width_eq_wkb`, `width_le_wkb` and `no_preformation_of_width_gt` in [`NuclearBindingConjectures.lean`](../lean/QOU/Nuclear/NuclearBindingConjectures.lean).
