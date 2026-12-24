# N43: is the weight 1/[2]_q derivable? (frozen before any run, 2026-12-13)

Owner asked (thread "Derive N43 spin-orbit normalisation", 19:08Z): "does 1/[2] work? derivable?"
Candidate weight w = 1/[2]_q = 1/(q + q^-1), so kappa = (q - 1)/[2]_q. Exact identity: 1/[2]_q = q^-2 z_D,
z_D = q^3/(q^2 + 1). At q0 = 1.1099785827513808: w = 0.497290546 (0.54 % below 1/2); listed for illustration only.

Routes, fixed now:
- R1 doublet average: w = 1/(quantum dimension of the spin-1/2 doublet). Counts as derived only if a stated
  principle forces equal weight per state; PR 12216 shows the projector algebra does not, so R1 is expected to fail.
- R2 framed Markov weight: w = framing-corrected one-strand Markov weight q^-2 z_D. Counts as derived only if
  a sorry-free Lean statement shows the spin-orbit (Reeb cross term) weight equals the framed one-strand
  closure weight, using corpus definitions (z_D, the framing factor of the framed-trace column, PR 13873),
  with no target value and no measured input.
Rule: no candidate (1/2, tanh(lambda/2), 1/[2]) is chosen by the 5He or shell comparison. If neither R1 nor R2
closes, record 1/[2] = q^-2 z_D as a named candidate, scope (a).
