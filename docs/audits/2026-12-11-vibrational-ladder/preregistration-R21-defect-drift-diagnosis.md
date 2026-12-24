# Preregistration R21: diagnose the R15/R20 quantum-defect drift (scale versus shape)
LABEL: DIAGNOSTIC ONLY. M3 is built from measured levels (interpolation, still a use of data). No value from R21 feeds any derived route (coordinator 20:51Z).
Carl tap 20:51Z "Diagnose the defect drift". Written before any R21 number is computed. Diagnostic, not a new route.

Relative VQD (anchor-free): for a Morse ladder G(v) = w(v+1/2) - wx(v+1/2)^2 solve
  G(v + delta_v) - G(0) = E_obs(v) - E_obs(0), root nearest v; delta_0 = 0 by construction. Spread = max_v |delta_v|.
Ladders, all Morse:
 (M3) "measured three-level Morse": w and wx fixed EXACTLY by E1-E0 and E2-2E1+E0 of the measured levels
      (two numbers, two unknowns: interpolation, no fit). Its spread over v = 3..6 is the pure SHAPE part: it is zero iff
      the measured ladder is Morse.
 (R15) Wang omega + QOU depth; (R20) a = 1/a0 + QOU depth. Their relative-VQD spread = scale + shape.
Also reported (model-free): the measured third differences D3(v) = E(v+3) - 3E(v+2) + 3E(v+1) - E(v), v = 0..3,
in units of |D2(0)|; Morse gives exactly 0. And the Dunham reading: a cubic term +wy(v+1/2)^3 gives D3 = 6 wy.
Decision rule (fixed now): if the M3 spread is at least half of the R15/R20 relative spreads, the drift is mainly SHAPE
(the Morse family, the braid's claim, is at fault); otherwise mainly SCALE (inputs omega/depth at fault).
Data: Komasa 2011 levels v = 0..6 as in ladder.py, H2 and D2.
Disclosure: I know S = D2(1)/D2(0) = 0.979 (H2) from Addendum A, so I know the measured ladder is not exactly Morse;
I do not know the size of the M3 spread or of D3.
