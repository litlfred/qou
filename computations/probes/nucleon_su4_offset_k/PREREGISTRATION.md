# Preregistration: is any corpus object the shared offset K of the deuteron-backward solve? (comparison, scope (a))

Target window (from PR 12097 audit): K in [1.72, 1.85] MeV (K = g*w0 - B_s). This window comes from the deuteron
and the N-14 gap, so any match is selection against data; the question is only whether a corpus object lands in it with
more than chance probability.

Candidate constants (fixed before evaluation, all already in the corpus): E0 = 4.22748 (ruled), m_e = 0.510999, bond-unit
Morse D(hbar c/d) = 2.32, Morse hbar-omega/2 = 13.865, Q_beta cells 0.444700 (z_D), 0.651856 (scored), 0.879891 (z=q),
0.783646 (retired Form A), epsilon = hbar c/a = 279.14 / 100 is excluded (no justification), E0*w_bar = E0*0.005713.
Factors (fixed): 1, 1/2, 1/3, 1/4, 1/8, h0, h0^2, q0, 1/q0, h0/2 (h0 = q0 - 1/q0 = 0.20906).
Trial count N = 10 constants x 10 factors = 100 (two constants may be dropped if undefined at run time; state final N).
Hit = candidate within the window. Null: expected hits under a log-uniform null over the candidates' own spread =
N * (log window width)/(log spread). Prediction: observed hits <= null + 2 sqrt(null) means no corpus object is singled out.
Result is NOT a derivation; one matching object would still be a premise (post hoc). Nothing wired.
