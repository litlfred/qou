# Shell sign test: the full spin-orbit shell term beats zero near the magic numbers; the half and the no-spin-orbit term do not (scope a)

**Date:** 2026-12-07 · **Issue:** qou#12947 · **Beans:** qou-jn4w, qou-frso (named choice N43) · **Preregistration:**
`computations/probes/shell_sign_test/PREREGISTRATION.md` (commit a844b8821, before the run) · **Probe and witness:** same
directory. Nothing is wired, no paper text changes. AME2020 is the scoring boundary only; it is not an input to any shell rule.

## Literature first
Strutinsky (1967) splits the binding into a smooth part and a shell correction, which is why the score below detrends
every arm the same way before comparing. Möller and Nix (FRDM) score the shell correction on the residual after a smooth
macroscopic fit, as here. Mayer (1949) and Haxel, Jensen and Suess (1949): without a spin-orbit term the oscillator closes
at 40, 70, 112, not at 28, 50, 82, 126. Corpus: `2026-12-06-binding-gaps-status.md` §6.5 asks for this test;
`2026-12-05-binding-error-budget.md` reported the production term at +1.0 % on raw (not detrended) error.

## Result (A ≥ 16, 2486 nuclides; M = within 2 of {8, 20, 28, 50, 82, 126} in Z or N, 916 nuclides; O = at least 3 from every magic number in both, 1568)

Detrended RMS of B_model − B_AME, MeV (smooth basis A, A^(2/3), (N−Z)²/A, Z(Z−1)/A^(1/3), refit per arm):

| arm | RMS on M | RMS on O | RMS all | beats zero on M (> 2 %) | s* (diagnostic) |
|---|---|---|---|---|---|
| ZERO (no shell term) | 12.93 | 11.87 | 12.28 | — | — |
| PROD (production folded-Yukawa) | 12.17 | 10.87 | 11.37 | **yes**, −5.9 % | 1.37 |
| KR(C), C = −(q₀ − 1) | **12.10** | **10.86** | **11.34** | **yes**, −6.4 % | 1.40 |
| KR(C/2), the N43 half | 13.56 | 12.18 | 12.71 | no, +4.9 % | 0.12 |
| KR(0), no spin-orbit | 15.83 | 13.84 | 14.60 | no, +22 % | −0.40 |

## Predictions against outcome
- S1 (PROD does not beat zero on M): **failed.** On the detrended score it beats zero by 5.9 %. The +1.0 % quoted in the
  budget audit is a raw-error number, where the shell term is mixed with the 48 MeV smooth bias.
- S2 (KR(C) beats zero on M): held.
- S3 (KR(0) does not): held, and it is 22 % worse than no term at all.
- S4 (the half beats zero, less than full C): **failed.** The half is worse than no shell term.
- S5 (s* of KR(C) in [0.5, 0.9]): **failed, wrong direction.** The joint fit wants the term 1.4 × larger, as D16 found on the
  contact-dependent budget (s* 1.37). D13's "about 2 × too large" was on a different baseline and is not confirmed here.

## What this settles
1. The decision rule chose the second branch: a derived-shape shell term beats zero near the magic numbers without making
   the off-magic set worse (it improves it by 8.5 %). So the shell term should **not** be demoted to a free-datum row on
   the grounds the gap-status audit gave.
2. The spin-orbit coefficient that works is the full C = −(q₀ − 1). Halving it is worse than no shell term, and dropping
   it is much worse. Together with D20 (the half kills the N = 50/82 gaps) this closes the N43 half as a candidate for the
   shell term. It does not derive C = −(q₀ − 1): that value stays a premise (qou-frso).
3. The open item for the shell term is now its **scale** (s* ≈ 1.4), not its shape, plus the N = 126 overshoot (D22).

## Addendum R (preregistered): the 1.4 is not a detrend artefact
Extended comparison-side basis (D1 + A^(1/3) + |N − Z|/A + pairing sign/√A), witness `shell-sign-test-extended.witness.json`.
RMS on M: zero 12.61, production 11.99, KR(C) 11.91, KR(C/2) 13.27, KR(0) 15.59; s*(KR(C)) = 1.41. R1, R2, R3 all held.

## Exploratory, not preregistered: the scale is not one number
`sstar_split_exploratory.py`, KR(C), extended basis refit on each subset: s* = 1.41 on all rows, **0.17 on M** (magic ±2),
**2.03 on O** (off-magic), 1.52 at A > 40, 0.21 at A ≤ 40. The joint 1.4 is an average of very different subsets, mostly
driven by mid-shell nuclei, where the spherical term misses deformation (D18). So a single derived scale factor would not
fix the term, and chasing one is not recommended; the next lever is the shape away from closures (the deformed well of D18,
which needs a derived stiffness). Exploratory, so it decides nothing by itself.

## Addendum T (preregistered): the Dirac tensor mapping of C (owner "Do all")
Lean `QOU/Nuclear/ReebTensorSpinOrbitReading.lean` (sorry-free, `scripts/lean-verify.sh`): if the spatial–Reeb cross
term of weight q − 1 is a Moshinsky tensor coupling at the well's own frequency (class `ReebTensorCouplingReading`,
f = (q − 1) ω) and the tensor reduces as the Thomas-half audit found (class `TensorSpinOrbitReduction`, c = −f σ·L), then
`lsCoefficient_eq`: C = −2 (q − 1); `not_radialSpinOrbit`: that is never the corpus −(q − 1) for q ≠ 1;
`corpus_C_iff_half_frequency`: the corpus value holds exactly when the tensor runs at half the well frequency. So the natural
mapping does not derive C; it doubles it.

Scored (witness `shell-sign-test-tensor.witness.json`, extended basis): RMS on M zero 12.61, KR(C) 11.91, **KR(2C) 12.83**.
T1 held (2C is worse than C); T2 failed (2C is also worse than no shell term). Together with the half (13.27), the sign
test brackets the coefficient: both C/2 and 2C lose to zero and only C = −(q0 − 1) wins. That is a selection by the data,
not a derivation; it says the missing factor 1/2 in the tensor frequency is real if the tensor reading is right.

## Addendum D (preregistered, not run to completion)
The zero-stiffness deformed-well arm (`deformation_arm.py`) needs about 7 hours on this machine (one well per A over 13
β values; the first heavy A took 25 minutes), so I stopped it. The D18 witness
(`shell_coulomb_attribution/shell-coulomb-attribution-deformed-well.witness.json`, M3, F1 baseline) already scores the same
arm: heavy RMS 9.73 → 10.08 and joint s* 0.99 → 1.57, i.e. deformation at zero stiffness moves the scale away from 1. So
D1 and D3 would most likely fail; that is a reading of an existing witness, not this preregistered run. The derived
object still missing is the deformation stiffness, not a scale factor.

## Caveats
- Baseline is the 2026-12-05 table (`binding_error_budget/rows_cache.json`, corpus Coulomb). PR #12890 (site-sum Coulomb)
  changes the Coulomb column; the detrend absorbs a smooth change, but an orbit-filling Coulomb shape near Z magic is not
  absorbed. Re-run on that baseline when it merges.
- s* is a diagnostic only and is not adopted; adopting it would be a fit.
- The magic sets include Z, N = 8 at A ≥ 16 only.

## Checks
mpmath throughout (`set_compute_dps(30)`), no float64 in the scoring path (the Kruppa levels are the existing shell-thread
machinery). Witness `computations/probes/shell_sign_test/shell-sign-test.witness.json` records the five predictions as
assertions (S1, S4, S5 fail, as reported).
