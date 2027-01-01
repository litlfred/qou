# Preregistration: the pairing table at each nucleus's own mass number

Written before any run with the new rule. Diagnostic only; nothing is wired.

**Why.** The production pairing table (`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`) solves the
gap equations at one reference mass number, `a_ref = 150` (N52), and multiplies the result by the
smooth gap of each nucleus. The gap of a nucleus is defined at its own `A`, so the reference is an
approximation of the table and not a parameter of the model (Lean
`QOU/Nuclear/PairingTableOwnMass.lean`).

**Rule.** Solve the same equations, with the same levels, window, smoothing and pairing strength, at
`a = Z + N` of the nucleus where the value is used. Nothing else changes. There is no alternative to
compare with, so nothing is picked by its score.

**Decision.** The rule is right or wrong by its definition, not by the miss. A worse score does not
count against it. The scores are reported to show what would move.

**Check.** With `a = 150` for every nucleus the patched script must reproduce the production values.

**Precision.** The patched solves use 30 digits and a stopping tolerance of 1e-15; the check above
bounds the effect.

**Expected size.** The earlier sweep of the reference from 100 to 200 moved the medians by less than
0.1 points (binding), 0.1 points (beta) and 0.1 points (alpha), and the six half-lives by 0.03 dex.
Own-`A` values run from light nuclei to 270, so I expect:

- P1: binding median moves by less than 0.01 points.
- P2: the beta median (1009) moves by less than 0.15 points.
- P3: the alpha median (1051) moves by less than 0.30 points.
- P4: the median of the six half-lives moves by less than 0.05 dex.

**Literature.** Lipkin, Ann. Phys. 9 (1960) 272, and Nogami, Phys. Rev. 134 (1964) B313, solve for
each nucleus; neither has a reference mass number.

**Note, 2027-01-01.** Both changes were wired into the producer after these runs, so the patching script here applies only
to the producer as it stood at commit f2bdac9e74.
