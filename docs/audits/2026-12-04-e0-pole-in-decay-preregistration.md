# E₀ follow-up: does the pole belong to the decay amplitude? (preregistration, 2026-12-04)

Issue #11264. Prompted by the owner (13:17Z): *"Need reason for this. Electron does not interact"*.
The ruled electron word σ₀σ₁σ₀ is reduced: it undergoes no Hecke rewrite, and its trace τ_e has
no factor h = q − q⁻¹, so it is non-zero at q = 1. The proposal: the unit comes from the free
electron, and E₀'s pole 1/(q(q−1)) is really a property of the decay process. Committed before
any of T4a–T4d was computed.

Scored Q_β (owner ruling 2026-11-20, `per_observable_100x_status.py`):
ε(q) = ε_flavour(V³) = (q² − 1) P(q) / (q⁴ (q² + 1)³),
P = q¹² − 3q¹⁰ + 3q⁸ − 5q⁶ + 3q⁴ − 3q² + 1, and Q_β = |ε| · E₀.

- **T4a.** Order of vanishing of ε at q = 1. Prediction: exactly 1 (the factor q − 1 of q² − 1;
  P(1) ≠ 0).
- **T4b.** Q_β/m_e = |ε|/(q(q−1)) at q → 1. Prediction: finite and non-zero (the pole cancels the
  zero); value a rational number.
- **T4c.** Which units Λ = m_e/w(q) make Q_β/m_e finite and non-zero at q = 1? Prediction: exactly
  those with w of order 1 at q = 1, i.e. w = (q − 1) g(q) with g regular, g(1) ≠ 0. E₀ is g = q.
  So the classical-limit requirement forces the ORDER of the pole but not g: one choice remains.
- **T4d.** Free-electron unit Λ_e = m_e/τ_e (linear chart, `E0ScaleChart.tauE_chart_exists`).
  Q_β = m_e |ε|/τ_e → 0 at q = 1. At q₀, compared with CODATA Q_β = 0.78233 MeV (comparison only).
  Prediction: a much larger miss than the E₀ row (−58 %), because ε is of order (q₀ − 1).

Labels: T4a–T4c are exact algebra (Derived). Which classical limit is right (Q_β → 0, or finite)
is a modelling choice and is reported as such, not decided here.
