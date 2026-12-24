# Preregistration: beta- Q by difference-then-scale (written before the run)

Question (owner, 2026-12-06): is the beta- Q error exaggerated by computing two absolute binding energies and subtracting? Does computing the daughter-minus-parent difference first, then applying one scale factor, behave better?

Exact frame: Q = Qn + B(A,Z+1) - B(A,Z). Model column B_pred_MeV (production), measured AME2020 values are comparison boundaries only. 1009 transitions, same set as composite_beta_error_split.

Algebra note (stated before the run): if one scale factor f multiplies both absolute energies, f*B1 - f*B0 = f*(B1-B0), so "difference then scale" is identical to "scale then difference". The test is therefore NOT the order of operations but whether the errors are common-mode.

Tests (scope (a) unless stated):
- T1 common-mode: per band, correlation of relative errors e0=(Bm-Be)/Be of parent and daughter. Pass for the idea: corr > 0.9 and median |e1-e0| << median |e|.
- T2 amplification: median |dDB|/|dB| vs median B/Q (the exaggeration factor); the difference error is amplified by about B/Q only if dB errors are independent.
- T3 effective scale k = dB_model/dB_exp per band (median and spread). Idea passes if the per-band k has spread < 10 percent (IQR/median) so one scale per band is meaningful.
- T4 diagnostic oracle: Q error with the per-band median k applied to the model difference (k is a fit to data, diagnostic ceiling only, never wired). Decoy: random permutation of k across transitions within band.
- T5 sign: fraction of transitions where model dB and measured dB differ in sign.
Outcome rule: if T3 fails (spread large) no per-difference scale can be a Conditional row. If it passes, a Lean class requires the scale derived, not fitted.
