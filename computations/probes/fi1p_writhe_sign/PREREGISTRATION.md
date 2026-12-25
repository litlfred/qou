# Preregistration: writhe sign of DeuteronKernel.bondL (bean qou-fi1p)

Question: does `QOU.MassTheory.DeuteronKernel.bondL` (L = -ln(z - h t) - (t - 1/2) ln(1 - h)) carry the same writhe sign as the production bond log-form `L_XY = -ln(z + d_XY) - (e_XY/2) ln(1 - h)` (nn: d = -h, e = -1; pp: d = 0, e = +1)?

Predictions (fixed before running, mpmath dps 40, proton-pinned q0, convention D):
- P1: alpha (L_nn - L_pp) from the production form = 0.76532 MeV (the value InterfaceScalar quotes).
- P2: the same from bondL (t = 1 nn, t = 0 pp) = 2.7288 MeV, ratio 3.566.
- P3: with the sign of the writhe term flipped in bondL, the two agree to 1e-30.
- P4: the flipped form is still strictly increasing in t on [0,1] (dL/dt > 0).
Scope (a): a consistency audit. AME is not used. Nothing is wired; no Lean is changed.
