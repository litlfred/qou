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

## Result (run 2026-12-12 after the preregistration commit 45b9cc1; witness beta-asymmetry-shape.witness.json)
Pearson r of the missing-Q predictor g = f(D) - f(D') with -e over all 1009 transitions (Spearman in brackets; fitted amplitude c in MeV; ratio of c to the corpus amplitude where one exists):
| Shape | all (1009) | A >= 91 (643) | A < 91 (366) | c, ratio to corpus (all) |
|---|---|---|---|---|
| lin D/A | 0.158 (0.008) | -0.040 | 0.256 | 100.3, none |
| ratio2 D^2/A^2 | 0.324 (0.221) | 0.224 | 0.456 | 191.6, none |
| quad D^2/A | **0.606** (0.615) | 0.438 | 0.719 | 7.69, 0.585 |
| S2 D^2/(A(1+kA^-1/3)) | 0.536 (0.543) | 0.407 | 0.702 | 10.99, 0.836 |
| A16 D(D+2)/(A(1+kA^-1/3)) | 0.588 (0.586) | 0.418 | 0.725 | 10.42, 0.396 |
| Prediction | Measured | Verdict |
|---|---|---|
| SH1 quad beats lin | 0.606 vs 0.158 | confirmed |
| SH2 surface factor helps (S2 over quad) | 0.536 vs 0.606 | FALSIFIED (the factor lowers the correlation over all and for A >= 91; at A < 91 the two are equal within 0.02) |
| SH3 D(D+2) beats D^2 with the surface factor (A16 over S2) | 0.588 vs 0.536 | confirmed (the linear-in-D half adds) |
| SH4 best Pearson above 0.6 | quad 0.606 | confirmed (marginal) |
| SH5 amplitude of the best shape with a corpus amplitude within a factor 2 | quad 0.585 (S2 0.836, A16 0.396) | confirmed for quad and S2; A16 is 2.5 times below its corpus amplitude |
Reading (scope a, diagnostic): the error against asymmetry is quadratic in D, not linear: Pearson 0.61 for D^2/A against 0.16 for D/A and 0.32 for (D/A)^2, so the lattice of candidate shapes narrows to the D^2 family at fixed A. Within that family the production surface factor 1/(1 + kappa A^(-1/3)) does not improve the shape correlation over the plain D^2/A (it lowers it, 0.54 vs 0.61, over the whole chart and at A >= 91; equal at A < 91), while the D(D+2) form recovers part of the loss (0.59). The derived S2 amplitude comes out at 0.84 of the corpus a_kin over all (1.03 at A < 91, 0.76 at A >= 91), i.e. the missing term has roughly the size of the corpus kinetic symmetry half, again consistent with part 4's finding that S2 at full strength is the right order of magnitude (119 % of the shortfall). Caveats stated in advance of reading them: the fitted amplitudes are through the origin, so they absorb the level offset as well as the slope (a shape with a positive mean, such as lin, gets a large R^2 from the level alone: R^2 through origin 0.36 for lin against 0.75 for quad, so R^2 is not used as the shape criterion; Pearson is); the A >= 91 correlation is lower than at A < 91 for every shape, so heavy-nucleus scatter is not asymmetry-shaped. Nothing wired.
