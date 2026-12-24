# Preregistration 6: averaging the 27 weight over the output braidings of 8x8 (qou-r6r0; owner hint, coordinator 2026-12-05 20:18Z)

Committed before running. Disclosure: the symmetric-channel averages below were estimated roughly (about 24) before this file; the test is cheap and exact.
Question: if the pair closure is averaged over the fusion outputs of 8x8 instead of taking the 27 alone, does the level 29.7 survive?
Trials (exactly 3), q-dimensions at q0 from rep.witness.json (1, 8, 10, 10bar, 27 = 1, 8.264, 10.669, 10.669, 29.430), 8 appears twice in 8x8:
 A1: dimension-weighted average over the symmetric outputs {1, 8, 27}: sum d^2 / sum d.
 A2: the same over all outputs of 8x8 (1, 8, 8, 10, 10bar, 27).
 A3: classically weighted average of the q-dimension over {1, 8, 27} (weights 1, 8, 27).
Window [28.5, 31.0]. Predictions: none lands in the window (averaging includes lower channels), so the level, if any, rests on selecting the 27 channel.
Shape: a constant average cannot supply an A-dependence; the shape would need an A-dependent weighting that the corpus has not defined, and none is invented here.
Also derived exactly (sympy, no data): Racah seniority gives the odd-even difference G*Omega/2 independent of the filling n, so partial filling cannot be the source of the shape either.
