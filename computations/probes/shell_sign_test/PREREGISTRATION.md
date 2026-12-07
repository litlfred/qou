# Shell sign test: does any shell rule beat zero near the magic numbers? (preregistered)

Beans qou-jn4w, qou-frso. Recommended first attack of `docs/audits/2026-12-06-binding-gaps-status.md` §6.5 and
`docs/audits/2026-12-05-binding-error-budget.md` (shell row). Committed before the run. Comparison only: AME2020 is the
scoring boundary, never an input to a shell rule. Nothing is wired.

## Data
`computations/probes/binding_error_budget/rows_cache.json` (2542 AME2020 nuclides, production contact budget, corpus
Coulomb). Rows with A >= 16 only (the production shell term is zero below). `B0 = Bwit - shell` is the shell-free model.

## Score
Residual of an arm X with shell energy dB_X (MeV, added to binding): r_X = B0 + dB_X - B_AME.
Detrend every arm the same way, by least squares on the D1 smooth basis already used in the shell thread
(`shell_coulomb_attribution_probe.smooth_basis`: A, A^(2/3), (N-Z)^2/A, Z(Z-1)/A^(1/3)), refit per arm, so a smooth part
of a shell rule is absorbed and only its shape is scored. Sets:
- M (magic +-2): min(d(Z), d(N)) <= 2, d(x) = distance to {8, 20, 28, 50, 82, 126}.
- O (off-magic): d(Z) >= 3 and d(N) >= 3.
**Beats zero** means RMS over M of the detrended r_X is below that of ZERO (dB = 0), by more than 2 %. Also reported:
RMS over O and over all rows, and the joint scale s* of dB_X with the smooth basis (diagnostic only, never adopted).

## Arms (all frozen before the run; no arm is tuned on the score)
1. ZERO: dB = 0.
2. PROD: the production shell column.
3. KR(C): D19 k = 2 Kruppa shell energy of the corpus folded well, l.s coefficient C = -(q0 - 1), gamma = 1.2 hbar omega
   (`shell_energy_scale_probe.shell_dB`, range lambda_pi / 2).
4. KR(C/2): same with C/2 (the N43 half).
5. KR(0): same with no spin-orbit.

## Predictions
- S1: PROD does not beat zero on M (the budget audit reports +1.0 %).
- S2: KR(C) beats zero on M (D22: it carries the N = 50/82/126 drops at 1.3-1.4 x AME, so its shape is right).
- S3: KR(0) does not beat zero on M (no 28/50/82 closures without l.s).
- S4: KR(C/2) beats zero on M by less than KR(C) (D20: halving C kills the 50/82 gaps).
- S5: diagnostic s* of KR(C) lies in [0.5, 0.9] (the term is too large, D13/D22).

## Decision rule (stated now)
If no frozen arm beats zero on M, recommend to the owner (card) that the shell term become a free-datum Conditional row
and the 1/2 hunt stop. If KR(C) beats zero on M without making O worse by more than 2 %, recommend it as the shell rule
candidate, Conditional on its named premises, and the open item becomes its scale (s*), not its shape.

## Addendum R (2026-12-07, after the main run, before this run): is s* ≈ 1.4 a detrend artefact?
Main run: s*(KR(C)) = 1.40, s*(PROD) = 1.37 on the four-term basis. Re-score every arm with the extended comparison-side
basis D1 + A^(1/3) (curvature) + |N − Z|/A (Wigner) + pairing sign δ/√A (δ = +1 even-even, −1 odd-odd, 0 odd A). Same sets,
same 2 % rule. These terms are comparison-side only; none enters a shell rule.
- R1: s*(KR(C)) stays in [1.1, 1.5] (I expect part, not all, of the excess to be absorbed).
- R2: KR(C) still beats zero on M.
- R3: KR(C/2) and KR(0) still do not.

## Addendum D (2026-12-07, owner card "Scale of the shell term", then "Do all"; before this run): does deformation carry the scale?
Exploratory split after addendum R: s*(KR(C)) is 0.17 on M and 2.03 on O, so one global scale is not the object. The
derived candidate for the mid-shell difference is the quadrupole-deformed well of D18 (`deformed_well_probe.Well`, corpus C,
range λ̄_π/2, γ = 1.2 ħω), selected at zero stiffness (`DeformedShellSelectionHypothesis`): dB_DEF = −min_β (dE_Z + dE_N)
over the D18 β grid. No new constant. Scored exactly as the main run with the extended basis of addendum R.
- D1: DEF beats KR(C) on O by more than 2 %.
- D2: DEF is not worse than KR(C) on M by more than 2 % (closed shells stay spherical).
- D3: |s*(DEF) − 1| < |s*(KR(C)) − 1| on all rows.
If D1 and D3 fail, the scale has no derived source in the deformation either, and the shell term stays at KR(C) shape with
its scale an open premise. A stiffness is not introduced (it would be a fit).

## Addendum T (2026-12-07, owner "Do all": map C to a Dirac tensor coupling; before this run)
Lean `QOU/Nuclear/ReebTensorSpinOrbitReading.lean`: if the spatial–Reeb cross term (weight q − 1) is a Moshinsky tensor
coupling at the well's own frequency, f = (q − 1) ω, the leading-order reduction (Thomas-half audit, c = −f σ·L) gives the
l·s coefficient C_T = −2 (q − 1), twice the corpus premise. Arm KR(C_T), C_T = −2 (q0 − 1), scored as the main run with the
extended basis of addendum R.
- T1: KR(C_T) is worse than KR(C) on M (C_T lies at the upper edge of the closure window, 0.215).
- T2: KR(C_T) still beats zero on M (the strong spin-orbit keeps 28/50/82).
