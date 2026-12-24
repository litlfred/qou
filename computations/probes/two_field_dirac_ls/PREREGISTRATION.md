# Preregistration: two separate fields, well versus Reeb l.s coupling (qou-jn4w). Pushed before running.

Source of the structure (corpus, not fitted): QOU.MassTheory.FramingSpinOrbitDiracScale. The categorical
Dirac operator D = q^-1 nabla + (1 - q^-1) i_xi nabla has square weights (q^-2, q^-1(1-q^-1), (1-q^-1)^2)
for the spatial curvature, the spatial-Reeb cross term and the Reeb square. The cross term is the l.s
source; the well (harmonic or folded Yukawa) is a separate field with frequency w (omega).

Rule fixed now: the Reeb coupling uses the same length scale as the well, so the cross term
b = (1 - q^-1) w (with hbar = m = 1 units of the well) and a = q^-1. By the exact identity
D^2 = a^2 p^2 + b^2 m^2 r^2 + m^2 - a b m beta (3 + 2 sigma.L) (verified, sympy), the l.s
coefficient is C = -2 a b. Nilsson C = -2 kappa hbar omega, so:
  K1 (raw weights):             kappa = a (1 - a) = q^-2 (q - 1).
  K2 (kinetic-normalized, i.e. divide D^2 by a^2, as the Lean file normalizes): kappa = (1 - a)/a = q - 1.
Trials: 2 (K1, K2). Each reports kappa to 20 digits, membership in the Nilsson window 0.05 to 0.08,
and the factor to the corpus premise kappa = (q0 - 1)/2 (C = -(q0 - 1)). Equality to the premise to
1e-20 would derive it; otherwise the factor is the thing that remains underived.
Scope: a/b only. The window is read from the literature, not tuned. Nothing wired.
RMF kappa and mu from nucl-th/0502014: values are in figure 6 only (not in the page text); not used.
