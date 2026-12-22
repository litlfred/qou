# zf1b O1 preregistration: hydrogen np fine-structure splitting (committed before the run)

Scope (a). Bean qou-zf1b, observable O1 (np 2P3/2 minus 2P1/2 splitting, n = 2..12).
Not a QOU derivation: the Dirac level formula is imported as standard theory, exactly as in the zf2a ladder; the
QOU derivation of that formula stays the open part of the bean. This is a benchmark of the imported formula with corpus
constants (alpha, R_inf, m_p/m_e from `qou_substrate.codata`), no fitted input.

Prediction: Dirac energy E_nj = mc2 [ (1 + (alpha/(n - d))^2)^(-1/2) - 1 ], d = j + 1/2 - sqrt((j+1/2)^2 - alpha^2),
splitting S_n = E(n,3/2) - E(n,1/2), converted to cm^-1 with mc2/hc = 2 R_inf / alpha^2, times the reduced-mass factor 1/(1 + m_e/m_p).
Data: NIST ASD H I upper levels of the Lyman lines, `computations/data/nist-asd-h1/h1-lines.tsv` (Ek, 2P* 3/2 minus 1/2).

Pass bars, fixed now:
- P1: |S_n(Dirac) - S_n(NIST)| / S_n(NIST) < 0.5 % for n = 2..6.
- P2: n^3 S_n constant within 2 % over n = 3..9 in both Dirac and NIST (the n^-3 law).
- No sign is preregistered for the residual; it is recorded (QED corrections such as the anomalous moment are not modelled).
A failure is reported as a failure; the bars are not changed after the run.
