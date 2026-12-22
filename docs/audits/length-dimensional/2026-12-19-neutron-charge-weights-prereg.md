# Preregistration: neutron mean-square radius from quark-letter charges on the three cusps (scope a)

Written before the probe ran. Comparison only: r_p^2 = 0.8409^2 = 0.7071 fm^2, r_n^2 = -0.1155 fm^2, ratio r_n^2/r_p^2 = -0.1634 (error about 1.5%).
Rule fixed now: <r^2> = sum over the three cusps i of Q_i a_i, with Q_u = +2/3, Q_d = -1/3 (corpus quark letters), proton cusps (u,u,d), neutron (u,d,d), and a_i the cusp weight of letter i.
Case A (symmetric cusps): SnapPy gives the same shape 2i and the same cusp volume at all three Borromean cusps, so a_u = a_d. Prediction: r_n^2 = 0 exactly, ratio 0, which fails the negative sign.
Case B (letter-dependent weight, a_d/a_u = x): ratio = (2/3 - 2x/3)/(2/3 - x/3). Solving the target needs x = 1.0754 (computed from the formula, not from the corpus).
Family for x, fixed before looking at the result: q^(k/6) for k = 1..6, q^2, [3]_q/3: 8 values (q = proton pin). Hit: ratio within 3% of -0.1634 (i.e. x within about 0.4% of 1.0754).
Null: x log-uniform in [1, 2], mean hits per family of 8.
A hit is evidence only with a stated reason that a d cusp weighs q^(k/6) of a u cusp (none exists in the corpus; this is a selection family).
