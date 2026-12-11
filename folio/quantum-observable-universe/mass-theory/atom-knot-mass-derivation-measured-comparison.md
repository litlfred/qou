**Measured comparison.** The [end-to-end mass derivation](#conj:atom-knot-mass-derivation) is compared here with the measured binding energies of AME 2020 \cite{ame2020}; these are inputs, not results. The predictions $B_{\mathrm{pred}}$ are the values recorded by the derivation pipeline at $q_0$, which itself uses the measured value of the scale $m_e$.

| atom | $B_{\mathrm{pred}}$ (MeV) | $B_{\mathrm{AME}}$ (MeV) | residual |
|---|---|---|---|
| $^2$H | $2.2488$ | $2.2246$ | $+1.09\%$ |
| $^3$H | $8.4686$ | $8.4818$ | $-0.16\%$ |
| $^3$He | $7.4889$ | $7.7180$ | $-2.97\%$ |
| $^4$He | $29.9557$ | $28.2957$ | $+5.87\%$ |
| $^8$Be | $62.3383$ | $56.4995$ | $+10.33\%$ |
| $^{12}$C | $97.1480$ | $92.1617$ | $+5.41\%$ |
| $^{16}$O | $134.3846$ | $127.6193$ | $+5.30\%$ |
| $^{20}$Ne | $174.0483$ | $160.6449$ | $+8.34\%$ |
| $^{24}$Mg | $216.1389$ | $198.2569$ | $+9.02\%$ |
| $^{40}$Ca | $408.7713$ | $342.0521$ | $+19.51\%$ |

The residuals grow with $A$, from about $1\%$ for the lightest nuclei to about $20\%$ for $^{40}$Ca, and all but tritium and $^3$He are overpredictions. No tolerance is asserted: an earlier bound $\lvert B_{\mathrm{pred}} - B_{\mathrm{AME}}\rvert \le B_{\mathrm{AME}}/4$ was sized to the largest miss ($^{40}$Ca) and was dropped as a fit (owner, 2026-11-20). Until 2026-12-11 the Lean sibling carried these ten certificates, with the AME value as a field, and proved $B_{\mathrm{pred}} \ge 0$ for each by `norm_num`; it now states the formula over symbols only.
