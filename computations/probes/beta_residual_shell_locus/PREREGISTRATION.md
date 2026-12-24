# Where does the composite beta- residual sit? Shell-closure locus test (2026-12-05)

Bean qou-jn4w (shell), epic qou-2tzh. Diagnostic only: nothing fitted, wired, or scored. AME2020 is the comparison side.
Written before any number was computed.

Question: after production binding + Pauli ladder + T=1 pairing (ACCURACY row, median 42.9 %), is the remaining
Q-value residual r = Q_AME - Q_model concentrated at transitions whose parent or daughter has N or Z within 2 of a
magic number (2, 8, 20, 28, 50, 82, 126)?

Test T1 (concentration): let f = fraction of the 1009 transitions that are "near-magic" and s = their share of the
sum of r^2. PASS (shell locus) iff s >= 2 f (or s >= 0.5 with f < 0.25). FAIL otherwise: the residual is spread
smooth in (N, Z) and a shell term alone cannot be the leading missing piece.
Test T2 (sign): among near-magic transitions where the daughter N or Z crosses INTO a closure (daughter N=N-1 or
Z+1 equals a magic number), the mean r should be positive (model underbinds the closed-shell daughter, so the
model Q is too small). PASS iff mean r > 0 with |mean|/std-error > 3.
Test T3 (smooth remainder): after removing per-(A band, parity) means, rms r reported. No pass condition; records the
smooth part.
No coefficient is chosen; nothing here enters any model.
