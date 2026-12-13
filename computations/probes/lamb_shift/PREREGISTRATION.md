# Lamb shift 1s, Welton-style estimate: preregistration (before first run)

Status: diagnostic, Conditional. Nothing here enters a formal proof; no measured value is an input to a derivation. Data enter only at the comparison boundary.

Question: how much of the 1s level shift that the Dirac arm misses is reproduced by the undergraduate Welton picture (zero-point jitter of the electron position), with cutoffs chosen BEFORE seeing the score?

Arms (fixed now, no tuning):
- W0: DeltaE = (4 alpha (Z alpha)^4 / (3 pi n^3)) m c^2 * L, with L = ln(1/(Z alpha)^2). Upper cutoff m c^2, lower cutoff (Z alpha)^2 m c^2.
- W1: W0 with L = ln(2/(Z alpha)^2), lower cutoff the Rydberg (Z alpha)^2 m c^2 / 2.
- B: Bethe leading formula, L = ln(1/(Z alpha)^2) - ln k0(n,0) + 19/30 (self-energy plus vacuum polarisation constant). ln k0(1s)=2.984128556, ln k0(2s)=2.811769893 (Drake and Swainson 1990). Literature value, not derived here; included only as the reference the Welton arms are compared with.
Targets: (a) H 1S-2S excess of Dirac-with-reduced-mass over CODATA 2022, 7.1e9 Hz (hydrogen thread); (b) C VI 1s: 196 cm^-1 (Dirac above NIST theory, constant in n=2..6 to 0.2 cm^-1); (c) O VIII, same method, if the hydrogen-thread number is available.
Prediction: W0 and W1 undershoot or overshoot by tens of percent (the cutoff is a fit in disguise, so any single-arm agreement is not evidence); B lands within about 5 percent for C VI (higher-order terms A50, A60 are missing) and within 1 percent for H 1S-2S. Report negatives.
Not claimed: any QOU derivation. This tests only whether a one-parameter-free cutoff picture is enough.
