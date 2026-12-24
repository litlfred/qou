# bondL writhe sign vs the production bond log-form (bean qou-fi1p)

**Result (scope (a), consistency audit; nothing wired, no Lean changed).** The finding in qou-fi1p reproduces exactly. `QOU.MassTheory.DeuteronKernel.bondL(q,t) = -ln(z - h t) - (t - 1/2) ln(1 - h)` (`DeuteronTwoBodyKernel.lean`, `bondLR`) carries the writhe term with the opposite sign to the production bond form `L_XY = -ln(z + d_XY) - (e_XY/2) ln(1 - h)` (`mass_binding_dashboard._bond_type_L`, pp: d = 0, e = +1; nn: d = -h, e = -1) and to `InterfaceScalar`'s quoted 0.76532 MeV.

| form | alpha (L_nn - L_pp), MeV |
|---|---|
| production / InterfaceScalar | 0.765320192 |
| bondL as written (t = 1 for nn) | 2.728826288 (3.566x) |
| bondL with writhe sign flipped | 0.765320192 (difference 0 at 40 dps) |

Mapping: t = 1 is nn (d = -h t) and its writhe exponent is e = -1, so the writhe term must enter as `+(t - 1/2) ln(1 - h)`; Lean has `-(t - 1/2) ln(1 - h)`.

**Why this is a flag, not a fix.** `bondLR_strictMono` and `BondChannelTzParity` are proved against the current sign (they use `L(1 - h) < 0`). With the flipped sign the bond energy is still strictly increasing in t on [0,1] numerically (minimum dL/dt = 0.1067), but that proof would need redoing: `h/(z - h t) + ln(1 - h) > 0`. Changing a Lean statement changes content, so the owner decides.

Probe: `computations/probes/fi1p_writhe_sign/` (preregistered P1-P4, all hold). Literature: none applies; this is an internal sign convention, fixed by `writhe_factor_unique_up_to_sign`, which is why the sign cannot be tuned and must be consistent.

Options for the owner: (1) flip the sign in `bondLR` and re-prove the monotonicity and parity lemmas; (2) keep Lean and document that its t is the opposite orientation (t = 1 is pp); (3) leave it, since no production number consumes `bondL`.
