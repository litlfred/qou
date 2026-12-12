# Per-closure gap ratio of the shell term at N, Z = 28, 50, 82, 126 (preregistered, committed before the run)

Bean qou-jn4w (§5.1 row 3). Scope (a) test. Nothing is wired. AME2020 is the scoring boundary, never an input.

## Literature first
Mayer 1949 and Haxel–Jensen–Suess 1949 (closures come from the spin-orbit term); Strutinsky 1967 (shell correction on the residual after a smooth part); Möller–Nix FRDM (closure gaps scored after a macroscopic fit); Bohr–Mottelson vol. 2 on shell gaps and deformation. Corpus: `docs/audits/2026-12-07-shell-sign-test.md` (KR(C) beats zero near magic numbers; joint scale s* = 1.41 overall but 0.17 on magic ±2 and 2.03 off-magic, so one scale factor does not fit; the next lever named is the shape, not a factor), `2026-12-06-spin-orbit-*` and PR 12145 negatives (knot volume, half C, tensor 2C). Not re-tested here: knot assignment, C/2, 2C, deformation.

## What is untested
The sign test scores RMS over the whole magic ±2 set, which mixes closures. The open items named in the audit are the N = 50/82 gaps (D20) and the N = 126 overshoot (D22), and the s* split says the scale differs by subset. A per-closure ratio has not been published. Question: is the model/AME ratio at each closure one number, or does it move with the closure (a surface or deformation signature)?

## Definition (frozen)
Rows: A >= 16, the `binding_error_budget/rows_cache.json` baseline of the sign test. Shell-free model B0 = Bwit − shell. Smooth part fitted by the sign test's D1 basis on the off-magic set O only (d(Z) >= 3 and d(N) >= 3), so closure rows cannot be absorbed. Target t_i = (B_AME − B0)_i minus the smooth fit. Model m_i = KR(C) dB (C = −(q0 − 1), gamma 1.2 hbar omega, range lambda_pi/2, as in the sign test).
For a closure value c in {28, 50, 82, 126} and species X in {N, Z}, the set S = rows with X = c exactly and the other species not itself within 2 of a magic number (so no double closures). rho_{X,c} = sum_S t_i / sum_S m_i (ratio of mean AME gain to mean model gain at the closure). rho = 1 means the model has the closure gap right; rho < 1 means the model overshoots.
Counts n_S are reported; a closure with n_S < 8 is reported but not scored.

## Predictions (stated before the run)
- G1: rho_{N,50} and rho_{N,82} lie in [0.6, 0.9] (D22: the term carries these drops at 1.3 to 1.4 x AME).
- G2: rho_{N,126} < rho_{N,82} (the N = 126 overshoot is larger).
- G3: max/min of the scored N-closure rho over {28, 50, 82, 126} exceeds 1.3, i.e. there is no single scale at the closures.
- G4: for each closure the Z value is within 30 % of the N value (the same shell rule acts on both species; a larger split would point to Coulomb, not shell).
Decision rule (stated now): if G3 holds, the open item is closure-dependent (a surface or deformation lever) and the single factor s* = 1.4 stays unrecommended; if G3 fails (a single ratio within 1.3), then the global factor is the lever and a derivation of it is the next question. No factor is adopted either way.

## Scope
Diagnostic only; rho values are never fed back. No Lean, no Conditional row, no number moves.
