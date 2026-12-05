# Preregistration: non-centred (s-wave) spread of the A=3 pair separation

Follows PR 12053 (isotropic spread about a fixed nominal separation cannot raise the value). Here the
mean-SQUARE separation is held fixed at the rigid-triangle value, <r^2> = d^2, d = 3/2 lambda_pi, and the
relative vector is spread as a centred isotropic Gaussian (s-wave, sigma^2 = d^2/3) instead of being
displaced about d. This is the other end of the family: rigid triangle (localised) vs fully delocalised.

Literature: the q-Hankel density production uses at A<=4 (coulomb_energy.py, f = 0.520011, bean qou-usft) is
a smooth s-wave density; for such a density the pair energy is 2 f alpha hbar c / r_rms (f is the
self-energy shape factor). Jensen: <1/r> >= 1/sqrt(<r^2>), so delocalising at fixed <r^2> can only raise the
value relative to a point-charge rigid pair? (point arm: ratio sqrt(6/pi) = 1.382 exactly).

Predictions made before running:
P1 (point charges, exact): E_swave = sqrt(6/pi) * alpha hbar c / d = 1.382 x rigid = 0.9385 MeV, i.e. ABOVE AME 0.763755.
P2: the rigid value (0.6790 point, 0.5945 smeared a = lambda_pi/2) lies BELOW AME, so AME is bracketed by the two
    end members of the localisation family in the point arm.
P3: the smeared arm, same s-wave spread, is reported without a prediction of which side of AME it lands.
Nothing is chosen: no interpolation parameter is fitted; the family is a bracket, not a model.
Scope (a): bracketing diagnostic, no derivation of the localisation. Nothing wired. AME comparison only.
Arithmetic: mpmath.
