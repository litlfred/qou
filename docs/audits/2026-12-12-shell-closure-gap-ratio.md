# Per-closure gap ratio of the KR(C) shell term at N, Z = 28, 50, 82, 126 (scope a, 2026-12-12)

Bean qou-jn4w, ACCURACY.md §5.1 row 3. Preregistration committed before the run: `computations/probes/shell_closure_gap_ratio/PREREGISTRATION.md` (outcome appended there). Nothing wired, no number moves, no Lean change.

## Literature first
Mayer 1949; Haxel–Jensen–Suess 1949 (closures from spin-orbit); Strutinsky 1967 (shell correction on a smooth residual); Möller–Nix FRDM; Bohr–Mottelson vol. 2. Corpus: `2026-12-07-shell-sign-test.md` (KR(C) beats zero on magic ±2 overall; s* = 1.41 all rows but 0.17 on M and 2.03 off-magic), `2026-12-05-shell-closure-knot-volume.md`, `2026-12-06-spin-orbit-*`.

## Question
The sign test scored all closures together. Is the model-to-AME ratio the same number at each closure?

## Result (A >= 16; rho = mean AME gain / mean KR(C) gain over rows with X = c exactly and the other species >= 3 from every magic number)
| closure | n | AME gain (MeV) | KR(C) gain (MeV) | rho |
|---|---|---|---|---|
| N = 28 | 5 | 8.57 | -3.14 | -2.73 (unscored, n < 8) |
| N = 50 | 17 | 2.12 | 1.60 | 1.32 |
| N = 82 | 19 | 11.65 | 3.23 | 3.61 |
| N = 126 | 9 | 28.18 | 5.78 | 4.87 |
| Z = 28 | 17 | 8.28 | -1.14 | -7.25 |
| Z = 50 | 27 | -3.06 | 1.04 | -2.94 |
| Z = 82 | 33 | 6.36 | 2.04 | 3.11 |
| Z = 126 | 0 | | | |

## Predictions: G1 to G4 all failed (details in the preregistration)
- The preregistered expectation (from D22) was that the term overshoots the closure gains at 1.3 to 1.4 x. It does the opposite on this measure: at N = 82 and 126 the model carries 1/3.6 and 1/4.9 of the target.
- **KR(C) has the wrong sign at 28** (model gain -3.1 MeV at N = 28, -1.1 MeV at Z = 28) while the target is +8.6 and +8.3 MeV. The term does not close 28 at all on this baseline.
- **Z = 50 target is negative** (-3.06 MeV), against a positive model gain, so tin is not a simple closure gain on this baseline.
- The ratio is not one scale: on the three scored N closures rho runs 1.32, 3.61, 4.87 (spread 3.7).

## What this does and does not say
Scope (a). The target is the residual after a smooth fit on off-magic rows, so it holds all of pairing, deformation and the Coulomb shape as well as shell; it is an upper bound on what a shell term must supply, and the ratios mix shell with other missing physics. This is consistent with the sign-test split (s* 0.17 on M) only if the closure rows are dominated by non-shell residual. It also means the s* = 1.4 is not a closure-scale fact: no global factor corrects the closures, which agrees with the sign-test audit's advice not to chase one, and adds that the closure gains are far from the model's at 82 and 126 and of the wrong sign at 28.

## Not tested
A closure-dependent surface or deformation term (D18) with a derived stiffness (the unrun deformation arm); the Coulomb shape near Z magic (PR #12890 baseline); whether the closure rows' target is dominated by pairing. None was run: each needs a derived object that is not in the corpus.

Reproduce: `PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python python3 computations/probes/shell_closure_gap_ratio/closure_gap_probe.py` (python-flint needed).

## Addendum: does the corpus supply a deformation stiffness? (record, no run)
Literature: Bohr–Mottelson vol. 2 (deformation energy as the sum of a liquid-drop surface and Coulomb term plus the Strutinsky shell term), Nilsson 1955 (deformed oscillator, anisotropy η), Strutinsky 1967.
Corpus search (`git grep -i stiffness` on `origin/main`, then the two audits that name it): `2026-12-05-bond-stiffness-at-d.md` (PR 12063 family, bean qou-mbfv) already settles it. The strand-pair bond V(r) = −ε e^{−2r/λ̄} is an **anti-spring** (V′ > 0, V″ < 0 everywhere, preregistered S1 held), so it has no restoring curvature and a stiffness is only a formal magnitude. A real ħω needs three objects the corpus lacks: a repulsive partner, the energy unit ε (the U-1 problem), and the mass ratio m_N/m_π; the formal magnitude (28 to 35 MeV for A = 3) is within 20 % of 41 A^{−1/3} but is premise-dependent (the two unit choices differ by 18 %). `2026-12-06-binding-gaps-status.md` lists "a derived deformation stiffness" as an open item and names the same missing objects. The q-deformed Casimir arm of PR 13724 (Addendum 3) does not supply a stiffness either: it multiplies a coupling by [T][T+1]/T(T+1) and has no length scale.
Verdict: no corpus object supplies the stiffness; the deformation arm of the sign test would need the three missing objects first, so it is not run. This also leaves the closure ratios of the table above unexplained by anything derivable today. Scope (a); nothing wired.

## Addendum: precision review
The probe's averaging now uses mpmath. The shell-model library it calls (`shell_sign_test`, numpy `eigvalsh`) is float64 internally, so the SBAR and decay-parameter values are cast to float at that boundary only; the nuclide binding energies themselves enter as float64 from the cached table. Re-run result is identical to the recorded one (G1 to G4 all False). The G3 deviation from the preregistered scoring rule stays as disclosed.
