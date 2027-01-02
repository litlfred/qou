# The shell energy between closures, from the model's levels instead of a parabola

Written and committed 2027-01-02, before any effect below was computed. Thread "Derive the selected choices". Lean: `QOU/Nuclear/ClosureCurveShellProfile.lean`.

**Question.** The Davies–Nix calculation takes the shell energy between two closures as `line · (1 - 6 f (1 - f))`, with `f` the filled fraction. That parabola is assumed. What does the level scheme of the production calculation give in its place?

**Rules.** Nothing is fitted, scaled or chosen by its effect. Both arms are reported, better or worse. No published row changes.

## What the rulings exclude

- A smoothing with a chosen order and width may not enter a derivation (rulings of 2026-12-15). So the smooth part must come from an exact formula.
- The bond energies already contain the motion of the nucleons (ruling of 2026-12-24). So a level sum may not be added. Below, only its difference from a smooth curve enters, as in the present table. Whether that difference is also inside the bond energies is not settled; this is a reservation on both arms and on the present table.

## The derivation

Levels (production's own, used there for the pairing): oscillator shell `N`, orbital term `D = (q - 1)/(4 q²)`, spin-orbit term `C = ρ (q - 1)/2`, in units of `ħω(A)` with production's `ħω(A) ∝ A^(-1/3)`. All three are assumed readings (named choice N43), not derived.

1. The closures 28, 50, 82, 126, 184, 258 are `M(n) = (n³ + 5 n)/3` for `n = 4, ..., 9` (`closure_count`).
2. The sum of the levels up to a closure is a polynomial in `n` (`closure_energy`), with `n = K + 1`:
   `4 E = K (K + 1)² (K + 2) + 4 (K + 1)(2 K + 3 - D K (K - 1) - 2 C K)`.
3. So there is one polynomial curve through all these closures (`curve_unique`). It is the smooth part. It has no order and no width.
4. `S(M)` = curve at `M` minus the sum of the lowest `M` levels. It is zero at each closure.
5. With the straight line between two closures removed, `S` does not change if a straight line is added to the curve (`profile_add_line`). So the constant of about 14 MeV that other subtractions leave in the shell energy has no effect here.
6. A parabola would be a condition on the steps between the levels (`parabola_fixes_steps`); the levels do not satisfy it in general.

Closures 2, 8 and 20 are full oscillator shells, `M = (x³ - x)/3`, `4 E = x⁴ - x²`. Below 20 that curve is used. Between 20 and 28 the two families meet and nothing decides between the curves: the spin-orbit curve is used, and the other one is run as a check. All six emitters lie above 82.

**The premise.** A closed shell has no shell energy in the level sum. It is named, not proved. Another smooth curve, for instance one for which the shell energy averages to zero, differs from this one by a smooth function of `M`.

## The arms

- **P, profile only.** The table's values at the closures stay, with a straight line between them, and `ħω(A) S(M)` replaces the parabola. This answers the question.
- **Q, whole term.** `ħω(A) S(M)` alone. The table's closure values are dropped, as the premise says.

Each arm is run on the model as it is ("now") and with the three required terms A1 to A3 of `computations/probes/davies_nix_missing_terms/`. The damping with deformation stays as it is; it is a chosen factor.

Reported: median errors of bindings, alpha energies (all and A ≥ 150), beta energies and the six half-lives, and the six decay energies.

Check, not an arm: the depth of `S` at mid-shell against the same quantity from a Gaussian smoothing of widths 1.0 to 1.5. It shows how much the premise matters.

## What was known beforehand

- The measured energies and the present errors, and the after-the-fact table in `davies_nix_missing_terms/RESULTS.md`: the measurement would need the shell part to fall from 5.3 to about 0 MeV beyond 82 and 126.
- `docs/audits/2026-12-24-shell-term-from-levels.md`: with a Gaussian smoothing, the same levels in the production calculation made its alpha energies worse (17.4 to 22.4 %) and left its bindings about equal.
- None of the numbers of arms P and Q.

## Expectations

- `S ≤ 0` everywhere above 28.
- The depth of `S` at mid-shell agrees with the smoothed one within 30 % on the bands 50–82 and 82–126.
- The direction of the effect on decay energies is open.
