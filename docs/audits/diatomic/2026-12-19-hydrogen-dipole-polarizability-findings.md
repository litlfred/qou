<!-- claude-projects-attribution: {"github_login":"litlfred"} -->
# Hydrogen dipole elements and static polarizability: findings (bean qou-zf5a, shared blocker of qou-zf1b)

Scope (a). Preregistration: `2026-12-19-hydrogen-dipole-polarizability-preregistration.md` (committed before the probe ran). Probe: `computations/probes/hydrogen_dipole_polarizability_probe.py`, output `..._polarizability.out.json`. Lean: `QOU/Molecular/HydrogenPolarizabilityDL.lean` (lean-direct exit 0; axioms propext, Classical.choice, Quot.sound only; no sorry).

## Result
| Item | Verdict | Evidence |
|---|---|---|
| D1 general Gordon closed form equals exact integrals, n, n' up to 4 | **FAIL** | 14 of 14 mismatches. My transcription of the general Gordon formula is wrong (an error in the formula as I wrote it, not in the integrals); recorded, not tuned. The specialisation |<np|r|1s>|^2 = 2^8 n^7 (n-1)^(2n-5)/(n+1)^(2n+5) matches the exact integral for n = 2..6. |
| D2 anchor | pass | <2p\|r\|1s> = 128 sqrt(6)/243 exactly. The preregistration's second anchor was left as a placeholder; that was an omission of mine, no value was preset. |
| D3 the first-order equation closes on two Sturmian functions | **pass** | Solving (H0 - E0) S_n = (n-1) S_n/r against the source gives nonzero coefficients only for n = 2, 3 (c2 = -4 sqrt3/3, c3 = sqrt3/6). |
| D4 alpha = 9/2 exactly | **pass** | sympy exact: alpha = 9/2. The Lean theorem proves the two-unknown rational system is uniquely solvable and gives alpha = 9/2. |
| D5 bound-state sum stays at least 10 % below | pass | n up to 50 gives 3.6620, which is 0.8138 of 9/2. The continuum carries the other 18.6 %, which the algebraic route includes with no continuum integral. |

## What this establishes
The Dalgarno-Lewis polarizability of hydrogen is an exact finite rational computation in the Coulomb Sturmian (so(2,1) at fixed l) basis, using only a0 as the length unit. It needs no polarizability input and no sum over states. The Lean theorem is exact arithmetic over the rationals once the radial moments are fixed; the step that the Sturmian ladder diagonalises (H0 - E0) is stated in the file docstring, not proved in Lean, so this is a finite-algebra result and not a formalisation of the so(2,1) action.

## What it does not establish
- Hydrogen only. The corpus still has no polarizability or ionisation energy for other atoms, so the London C6 = (3/2) alpha_A alpha_B I_A I_B/(I_A + I_B) cannot be evaluated for any pair except H-H, where it is a check of the Unsoeld closure, not a prediction.
- The general-(n, l) dipole table from so(4,2) (Barut-Kleinert) is not done: D1 failed on my formula, and the so(4,2) generator route was not built. The hydrogen thread's PR 14119 does not state the dipole operator either.
- No bond-length or molecular consequence yet.

## Owner questions
Should the next step be (a) the general so(4,2) dipole table (closes zf1b's blocker for hydrogenic ions, a larger build), or (b) stop here, since a second atom's polarizability is not derivable in the corpus? Default if unanswered: zf5a rests with H-H only and the bean stays open.

## Addendum: attempt to find the Gordon transcription error (same day)
Bethe-Salpeter section 63 is not in the library, so the printed form could not be checked against its source (searched `library/*/sections` for Gordon and the radial-integral wording; no hit). Diagnostic against the exact integrals, not a fit:
- When the second hypergeometric term vanishes (n' = l, i.e. n' = l and the n-l-1 or n'-l factor zero: cases (2,1,1), (3,1,1), (3,2,2)) the exact value divided by my prefactor times F equals 1 - ((n-n')/(n+n'))^2 = 4nn'/(n+n')^2 in all three cases. So the prefactor as I wrote it is too large by exactly that factor, a power-counting slip in (4nn')^(l+1) and (n+n')^(n+n').
- With that factor included, the off-diagonal cases (3,1,2) and (4,2,3) still disagree: the second term would need coefficients 1/35 and 1/70 where my transcription gives 0.005 and 0.00085. I did not search for a coefficient that fits; the second-term arguments or coefficient are mis-transcribed and need the printed source.
Status: D1 stays FAIL. Next step is to derive the elements from the Sturmian ladder (no closed form needed) rather than transcribe.

## Addendum 2: general dipole elements from a finite Gamma-moment sum, and the Sturmian step in Lean
- `computations/probes/hydrogen_dipole_laguerre_sum_probe.py` builds every radial element <n' l'|r|n l> as a finite sum of products of explicit Laguerre coefficients times the moment m!/a^(m+1), with the normalisation fixed by the same moments (no integrator, no closed-form transcription). All 80 elements with n, n' up to 5 and l' = l +- 1 equal sympy's exact integral (0 mismatches). So the general table is derived algebraically; D1 as originally worded (the Gordon closed form) stays a failure, its replacement passes.
- `QOU/Transcendental/Molecular/SturmianDiagonalStep.lean (moved behind the transcendental boundary; it uses Real.exp and deriv)` proves, for r > 0 and g = (a r + b r^2) e^{-r}, that (H0 - E0) g = (a - 2b + 2b r) e^{-r}, hence (H0 - E0) S_2 = S_2/r and (H0 - E0) S_3 = 2 S_3/r. lean-direct exit 0, no sorry, axioms propext, Classical.choice, Quot.sound only. This closes the step that `HydrogenPolarizabilityDL` previously stated only in prose, for l = 1, n = 2, 3 (the only cases the polarizability uses); the general-n, general-l statement is not proved.
- Still not done: the so(4,2) generator form of r (Barut-Kleinert) as an operator identity.

## Addendum 3: Lean layout after the strangler holds
The Sturmian step is one theorem (`sturmian_step`, real place) in `QOU/Transcendental/Molecular/SturmianDiagonalStep.lean`; the n = 2, 3 ladder relations are exact ring identities in `QOU/Core/SturmianStepAlgebra.lean` (`ladder_n2`, `ladder_n3`, over a commutative ring, division-free). lean-direct exit 0 on both, axioms propext, Classical.choice, Quot.sound only, no sorry. The earlier `step_n2`/`step_n3` statements (with exp and division) are replaced by those identities.
