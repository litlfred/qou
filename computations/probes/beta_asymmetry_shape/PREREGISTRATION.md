# Shape of the beta Q error against asymmetry: linear, D^2, or the production A16 form? (preregistered 2026-12-12, before any run)

Question (coordinator): the error is the isospin-slope shape; is it closer to linear in D, to D^2, or to the production arm D(D+2)/A / (1 + kappa A^(-1/3)) (ACCURACY.md A16)? Diagnostic only; model and witnesses untouched; nothing wired. Zero free parameters except one overall amplitude per shape, used only for the amplitude-free correlations and the variance explained; the amplitudes are reported against the corpus amplitude, never wired.

Setup (fixed now). The 1009 transitions, signed error e = Q_model - Q_AME as in the earlier probes. Parent D = |N - Z|, daughter D' = |N - Z - 2| (beta-minus moves Z up and N down by one). A is conserved. A symmetry-type energy E = -c f(D, A) enters Q as dQ = E(daughter) - E(parent) = c (f(D) - f(D')) ; a missing symmetry term shows up as a negative error, so the predictor for -e is g = f(D) - f(D'). Shapes f:
- lin: D / A
- ratio2: D^2 / A^2
- quad: D^2 / A
- S2: D^2 / (A (1 + kappa A^(-1/3)))  [corpus derived half, ACCURACY A16 S2]
- A16: D (D + 2) / (A (1 + kappa A^(-1/3)))  [production arm, corpus amplitude 2 a_kin]
with kappa = 9/(4 q0) at the proton-pinned q0 and a_kin = (1/6)(3 pi^2/4)^(2/3) m_pi^2 / m_p = 13.143 MeV. Corpus amplitudes: S2 and quad: a_kin; A16: 2 a_kin; lin, ratio2: none.
Statistics per shape, over all transitions and over A >= 91 and A < 91: Pearson r(-e, g), Spearman rho(-e, g), variance explained R^2 of -e by c g through the origin (c least squares), and the amplitude ratio c / c_corpus where defined.
Predictions (thresholds fixed now):
- SH1 Quadratic over linear: Pearson r of quad exceeds r of lin, over all transitions.
- SH2 Surface factor helps: r of S2 exceeds r of quad.
- SH3 D(D+2) form: r of A16 exceeds r of S2 (the linear-in-D half adds).
- SH4 Strength of the best shape: the best Pearson over the five shapes is above 0.6.
- SH5 Amplitude: for the best shape among S2, quad, A16 (those with a corpus amplitude) the fitted amplitude c is within a factor 2 of the corpus amplitude (ratio between 0.5 and 2). The part-4 result (S2 adds 119 % of the shortfall at the corpus amplitude) suggests the ratio is below 1.
Falsified items are listed as falsified. A level constant is not applied; the shapes carry no offset so any level error stays in the residual.
