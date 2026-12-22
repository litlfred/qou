<!-- claude-projects-attribution: {"github_login":"litlfred/qou"} -->
# Reduced-mass correction to hydrogen oscillator strengths: preregistration (bean qou-zf1b)

Scope (a). Follows the findings doc of the same day (18 of 18 shell f within 0.056 percent, offset nearly constant at about -0.05 percent).

## Derivation of the scaling (no fitted input)
f = (2 m_e/(3 hbar^2)) dE |<r>|^2 (g factors as before), with m_e the electron mass in the definition of f and r the electron coordinate relative to the nucleus, which is the dipole coordinate exactly. For a nucleus of mass M, mu = m_e M/(m_e+M): dE scales as mu/m_e and the Bohr radius as m_e/mu, so |<r>|^2 scales as (m_e/mu)^2 and f scales as (mu/m_e)(m_e/mu)^2 = m_e/mu = 1 + m_e/M. The shell value is multiplied by that one factor (the same for every line). Note: it is NOT f proportional to mu/m_e; the radius scaling inverts it, and the sign is the opposite of the coordinator's shorthand. The sign agrees with the observed offset (prediction below NIST).

## Input
m_p/m_e = 1836.152673426, the live `qou_substrate.constants` value (CODATA 2022, the corpus pin; not fitted to this test). Factor = 1 + 1/1836.152673426 = 1.000544617.

## Prediction and criteria
Corrected predictions = table value times the factor. P1: the maximum absolute error over the 18 shells drops below 0.02 percent (from 0.0551 percent). P2: the spread of the errors (max - min) is unchanged to within 0.005 percent (a constant factor cannot change it). P3 failure rule: if P1 fails, the offset is not reduced mass, and I report that. Nothing wired.
