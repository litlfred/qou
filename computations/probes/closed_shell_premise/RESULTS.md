# Results: a closed shell's energy is free, the closures do not fix the levels, and why two errors rose

Plan: `PREREGISTRATION.md` (commit 709708cfdb, before any run). Program: `diagnosis.py` (16 s). Values: `diagnosis.json`. Lean: `QOU/Nuclear/ClosedShellPremiseFree.lean`, no `sorry`. No published row changes. The errors were used to explain a change, not to choose anything.

## 1. "A closed shell has no shell energy" is free

- For every polynomial `c(n)` there is exactly one smooth curve that gives the closure `n` the shell energy `c(n)` (`existsUnique_curve`). The premise is the choice `c = 0`.
- There is a second natural rule: the shell energy is zero on average. For the plain oscillator the two differ by a known amount. With "zero at a closure", the mean over the shell of `x (x + 1)` nucleons is exactly `-x (x + 1)/12 - 1/(315 x (x + 1))` ħω (`mean_primitive`, `mean_value`).
- No statement about growth decides between them. The difference grows like `n²`, and the curve has an `n²` term already (`shift_same_degree`).
- In energy, `n² ħω` grows like `A^(1/3)`. So the premise fixes one smooth term of the binding, the same power as the last term of the bond sum, which the Davies–Nix model leaves out (item B2 of `../davies_nix_missing_terms/`).

This does not show that no other QOU premise could fix it. None is known: a premise would have to give the energy of one closed shell, or the size of the `A^(1/3)` term.

## 2. The levels are not derived, and the closures do not fix them

- In a shell with two levels, energy can move from one to the other without a change in any closure's level sum or in the order of the levels, while the sum inside the shell changes (`transfer_sum`, `transfer_partial`, `transfer_order`). So neither the closures nor their energies determine the shell energy between them.
- What was known for the three parts of the level scheme:

| Part | Status | Where |
|---|---|---|
| Spin–orbit strength | not fixed by the seven closures; not a value any braiding, twist or closed trace can take | `SmallestMissingPremises` (PR #22915) |
| Orbital term | only its sign and a window against the spin–orbit strength | `TotalSpinShellNoGo`, `NilssonMuChamberWindow` |
| Spacing ħω | free; the one derived motion of a nucleon, the hop on the lattice, gives almost none | `docs/audits/2026-12-28-ladder-spacing-derivation-criterion.md` |

So the smallest missing premise is an operator for one nucleon in the nucleus. The postulates give energies of placed sets of nucleons, not levels.

## 3. Why bindings and beta energies got worse

The change from the parabola to the level profile is split into its mean over each band and the rest. Half-lives in powers of ten.

| | Binding % (signed, MeV) | Alpha % | Beta % | Half-life |
|---|---|---|---|---|
| parabola | 0.678 (+2.7) | 28.73 | 19.85 | 6.86 |
| + mean part only | 0.868 (-3.8) | 28.39 | 20.36 | 6.73 |
| + shape part only | 0.720 (+2.1) | 30.76 | 24.77 | 2.22 |
| both (arm P) | 0.842 (-3.1) | 28.35 | 25.30 | 2.52 |

| Hypothesis | Outcome |
|---|---|
| H1: the binding error rises because of the mean part | **Supported.** The mean part alone gives more than the whole rise (0.190 of 0.165 points) |
| H2: the beta error rises because of the shape part | **Supported.** The shape part alone gives 4.9 of the 5.4 points |
| H3: the half-life change comes from the shape part | **Supported.** 6.86 to 2.22 with the shape part alone |

- **Bindings.** The cause is the premise of section 1. It moves the median binding from 2.7 MeV too strong to 3.1 MeV too weak. The premise is free, so this rise says nothing about the profile.
- **Beta energies.** A beta energy is a difference between neighbours, so the smooth part cancels and the steps between the assumed levels remain. The rise is largest for steps at a closure (18.2 to 28.6 %), and smaller inside the bands (20.2 to 23.8 %). Between N = 82 and 126 the beta error falls (18.4 to 16.9 %).
- **Shapes.** With every nucleus held spherical, bindings rise from 0.649 to 0.857 % and beta errors from 19.9 to 26.4 %. So neither rise comes from the shape rule. The alpha energies do depend on it: held spherical, they go from 30.0 to 38.9 %.

The half-life gain and the beta loss come from the same part, the steps between the levels. Whoever keeps one keeps the other.

## Literature

Two web searches on the smooth part of an oscillator's shell energy and on the origin of the single-particle levels gave the standard shell-correction papers (for example arXiv:nucl-th/0403082, arXiv:1807.04006). They were seen as search results only, not read. That the shell energy is measured against an average, and that the average is a convention, is standard.
