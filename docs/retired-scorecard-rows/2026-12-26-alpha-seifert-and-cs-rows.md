# Retired scorecard rows: Seifert and legacy Chern–Simons 1/α (2026-12-26)

Moved out of ACCURACY.md Table 3.3a and the Category 3 counts on owner tap "All four now"
(decision card in the project chat, 2026-12-26, item 4: "Move the Seifert and Chern-Simons
rows out of the main table"). Both were labelled Unclassified, are retired backups, and are not
the canonical form (Form C, owner card 2026-12-15). The values are still computed by
`computations/master_atlas_jacobian_80dps.py` (`alpha_em_inv_cs_seifert`, `alpha_em_inv_cs`)
and stay in its witness; only the scorecard rows are retired. Restore by reverting the PR that
added this file.

The rows as last rendered (ACCURACY.md at main c86e9601bd, Table 3.3a):

| Observable / Test | Predicted Value $\pm\,\sigma_{\mathrm{pred}}$ | Prediction uncertainty $\sigma_{\mathrm{pred}}$/predicted | Experimental Reference | Measurement uncertainty $\sigma_{\mathrm{exp}}$/measured | Relative error | Pull ($\sigma_{\mathrm{exp}}$) | Status & Scope |
|---|---:|---:|---:|---:|---:|---:|---|
| Fine-structure $\alpha_{\mathrm{EM}}^{-1}$ ($8\times 8$ Seifert $\kappa_{\mathrm{Seifert}}$) | `137.035995815 ± 7.80e-10` | `5.69 × 10⁻¹⁰ %` | `137.035999177 ± 2.1e-8` | `1.5 × 10⁻⁸ %` | `-2.453 × 10⁻⁶ %` | `-160.1σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** [4] |
| Fine-structure $\alpha_{\mathrm{EM}}^{-1}$ (legacy Witten $2\times 2$ CS) | `137.035935094 ± 7.80e-10` | `5.69 × 10⁻¹⁰ %` | `137.035999177 ± 2.1e-8` | `1.5 × 10⁻⁸ %` | `-4.6764 × 10⁻⁵ %` | `-3051.6σ` | **[Unclassified](folio/quantum-observable-universe/notation/glossary-estimate-status.md)** [5] |

Notes:

[4] homological $b_1(\Sigma_4)=8$ Seifert pairing (`19.1x` closer than Witten $2\times 2$)  
[5] legacy $2\times 2$ Chern–Simons baseline (`-4.68 × 10⁻⁵ %` gap vs Form B)  
