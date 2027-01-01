# Two selected choices that the definitions do not need

**Date:** 2027-01-01. **Choices:** the mirror side of the strong placement; the pairing table's reference mass number (N52).
**Wired on the owner's tap of 2027-01-01 19:26Z** ("Prove it and switch the calculation") in the Lipkin–Nogami production
arm; and, for the mirror side, on the tap of 20:19Z ("Yes, use the better-bound side") in the comprehensive mass table too.

## 1. The mirror side

The simplicial binding places the protons by a fixed rule and evaluates the strong part with `min(Z, N)` protons. Taking
the side with fewer protons is a named choice (`conj:strong-charge-symmetric`, last paragraph).

Proved in `QOU/Nuclear/StrongPlacementMirror.lean` (ring-first):

- The strong count of a placement equals that of the placement with protons and neutrons exchanged (`strongCount_compl`),
  because every cell only asks how many of its sites are protons.
- So the greatest strong count over all placements is charge symmetric, with no side to choose (`greatest_mirror`).
- If only the fixed placement and its exchange are compared, the better of the two is the only function that is at least
  both and equal to one of them (`better_side_unique`). The rule `min(Z, N)` agrees with it exactly when the side with
  fewer protons is never the worse one (`fewer_protons_eq_better_side_iff`).

That last condition fails: for 109 pairs with `A <= 239`, all with `N - Z <= 7`, the other side binds more
(`computations/probes/mirror_better_side/strong_side_check.py`, double precision, uses no measured binding energy).

What remains assumed: the ground state is the placement with the greatest binding. Only two placements per nucleus are
compared, so this is a lower bound for the greatest one.

In the comprehensive mass table (after the shell-term repair of PR 22572) the rule moves 213 of 14,970 tabulated nuclides, 57 of 2,542 measured
ones, as computed beforehand in `computations/probes/mirror_better_side`. Binding error: median 16.706 % to 16.649 %, mean 16.348 % to 16.305 %.
The beta energies of this table get slightly worse: median 194.47 % to 195.58 %. The rule was fixed before the rerun.

Eight comparison rows (ladder plus edge share, one-cell, turnback, projector, two-ended, unknown mechanism, and the two quartet pairs) read an
older saved table that always placed protons first. They now read both placements (`computations/probes/binding_error_budget/other_side.py`) and
each arm takes the larger binding. Some comparison tables with their own code still place `min(Z, N)` first: the state-keyed TL4/TL6 arms and the
N44 and recoil tables built on them. Their rows are Conditional, not Selected, so they are outside the count.

The Lipkin–Nogami production arm uses the same rule for `A <= 16` only; its bulk part is read at equal numbers of protons
and neutrons, where the two sides agree. There the other side binds more for four mirror pairs, `(5,6)`, `(6,7)`, `(6,8)`
and `(7,8)`, by 4.17, 3.26, 7.47 and 4.23 MeV. This was computed by filling the same stars in the opposite order. On
that arm the binding, beta (1009, canonical) and alpha medians and the six half-lives do not move; the binding mean goes
from 1.1361 % to 1.1368 % and the two-mass beta median from 11.966 % to 11.985 %. The three preregistered predictions
(`computations/probes/mirror_better_side/PREREGISTRATION.md`) hold.

## 2. The pairing table's reference mass number

The production arm solves the gap equations at `A = 150` and rescales. The gap is defined at the nucleus's own `A`.
Proved in `QOU/Nuclear/PairingTableOwnMass.lean`: the table is exact for every nucleus only if the ratio of the gap to the
smooth gap does not depend on `A`; if it does, every reference is wrong somewhere (`every_reference_wrong`). So the
reference is an approximation, not a parameter of the model.

Measured with `computations/probes/own_mass_pairing/` (preregistered). With `A = 150` for every nucleus the patched script
reproduces the production values to rounding.

| Quantity | now | own `A` | predicted bound |
|---|---:|---:|---:|
| binding median (2548) | 0.55711 % | 0.55709 % | 0.01 |
| beta median (1009, canonical) | 9.7155 % | 9.6370 % | 0.15 |
| alpha median (1051) | 17.934 % | 17.886 % | 0.30 |
| six half-lives, median | 0.8439 dex | 0.8530 dex | 0.05 |

All four predictions hold. A first run was discarded: it loosened a cut on a denominator that is tiny but not zero at
closed shells, and the `A = 150` check caught it.

## Literature

- H. J. Lipkin, *Ann. Phys.* 9 (1960) 272, and Y. Nogami, *Phys. Rev.* 134 (1964) B313: number projection is solved for
  each nucleus; no reference mass number appears.
- E. P. Wigner, *Phys. Rev.* 51 (1937) 106: charge symmetry of the nuclear forces.
- `QOU/Nuclear/MirrorPlacementSymmetry.lean`: the `min(Z, N)` rule is the only symmetric function agreeing with the
  placement for `Z <= N`. That characterises the choice; it does not remove it.

From memory, not re-read today: the two pairing papers and the Wigner paper.

## Counting the choices (owner rule, 2027-01-01 19:56Z)

"slected that is depnded on another slected dont count as unique slected. only top-level", "(otherwise eveyrhting counts)". The accuracy page
now names the choices inside every Selected row and counts each choice once (`scripts/selected_choices.py`). A row that lists every computed
version and picks none makes no choice itself; that is why the Higgs mass row, which now lists nine versions, no longer counts.
