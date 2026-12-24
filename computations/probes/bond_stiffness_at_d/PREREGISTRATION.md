# Preregistration: stiffness of the strand-pair bond at d, mass premise explicit (bean qou-mbfv, follows PR 12063)
Committed before code. Scope (a). Nothing wired. Literature (comparison text): Bohr-Mottelson hbar omega0 = 41 A^(-1/3) MeV; Nolen-Schiffer and Auerbach for Coulomb displacement; the Yukawa pion-exchange potential -g e^(-m r)/r (Yukawa 1935); breathing-mode/vibrational stiffness K_inf ~ 230 MeV is a bulk, not bond, quantity.
## Premises (named)
- B1 (corpus): strand-pair bond amplitude A(r) = exp(-2r/lambda) (CrossingStrandBondRangeHypothesis, k = 2, decay constant e^-1 per range).
- B2: bond energy V(r) = -eps A(r), eps > 0 an energy unit. The unit is NOT derived (the U-1 problem); two named choices: eps = m_pi c^2, eps = hbar c / d.
- B3 (mass premise, not derived; absolute mass excised): reduced mass mu = m_N/2 with m_N/m_pi = 6.72 taken as a comparison value only.
- d = 3/2 lambda (asserted) and d* = 1.4746 lambda (PR 12063).
## Predictions
- S1: V is monotone, V'(r) > 0 and V''(r) < 0 everywhere: the bond alone is an anti-spring; a real hbar omega needs a repulsive partner not in the corpus. (Analytic; checked numerically.)
- S2: Using the formal magnitude |V''(d)|, hbar omega_formal = sqrt(hbar^2 |V''|/mu) for eps = m_pi c^2 lies within a factor 1.5 of 41 A^(-1/3) at A = 3 (28.4 MeV). Blind estimate ~34 MeV.
- S3: The result is premise-dependent: switching eps to hbar c/d changes it by more than 30 %, so no unique bond hbar omega follows.
- S4: Isotropic zero-point spread sigma0 = sqrt(hbar/(2 mu omega)) from S2 is below lambda/2, i.e. cannot by itself reach the s-wave bracket; and by PR 12053 any isotropic spread lowers the A = 3 Coulomb split, so it moves it away from AME.
## Disposition
S1 and S3 holding means: no derived stiffness; report as negative with the missing objects named (repulsive partner, energy unit, mass ratio).
