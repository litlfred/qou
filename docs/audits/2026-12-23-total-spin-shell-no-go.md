# Shell closures: which kinds of term can give the magic ladder (2026-12-23)

Work items: the missing shell term in production binding (`qou-jn4w`), the regime switch
(`qou-fcn8`), `conj:magic-numbers-from-q` (`qou-5zjp`). Probe:
`computations/probes/total_spin_no_go/` (preregistered). Lean:
`QOU/MassTheory/TotalSpinShellNoGo.lean` (no `sorry`, standard axioms). Nothing is wired and no
block changes. **No spin-orbit strength is derived here.** The results exclude kinds of source, for
every strength.

## Setting

A level is `(N, l, j)`, filled in the Mayer-Jensen order. The property tested: for some `m > 0`,
the gaps at 2, 8, 20, 28, 50, 82, 126 are all at least `m`, and every other gap below 126 is less
than `m`. The seven-largest-gaps test at any cut-off of 126 or more implies it, so an exclusion
here also excludes there. 2, 8, ..., 126 are the property tested. No measured value or value of q
enters.

## Results (all in Lean)

1. **Total spin alone fails** (`no_total_spin_ladder`). No energy `w(N) + f(j)` works, for any
   shell energy `w` and any function `f`. This covers every term that sees only the total-spin
   colour: its twist, its Casimir, its quantum dimension, any invariant of a knot coloured by it.
   *Why.* The gap at 28 leaves a hole above j = 7/2, and the gap at 50 leaves one below it. Shell 5
   contains the same two holes, and only one outside level, 0i13/2, is there to bridge them.
   This extends the ribbon exclusion of 2026-12-20 from `0 < t <= 1/2` to all strengths and all
   functions of j, with any shell spacing.
2. **An orbital term must push the other way** (`orbital_term_must_rise`). If the energy is
   `w(N) + f(j) + a(l)`, then `a(5) > a(3)`.
3. **The window** (`nilsson_window`). For `w(N) - C (2 l.s) - D l(l+1)` with any `w`:
   `C > 0` and `1/4 < D/C < 4/5`. The probe finds solutions within 10^-6 of each bound, so
   neither can be improved by more than that. So two natural sources fail at every strength: the twist on J (`D = C`), and the double
   braiding of L with S (`D = 0`, `no_double_braiding_ladder`).
4. **Two twists** (`framing_window`). With integer framings a on J and -b on L in one unit,
   `D/C = 1 - b/a`, so `4b < 3a` and `a < 5b`. The smallest pair is a = 2, b = 1, which is the
   ratio D/C = 1/2, and it does occur for some shell energies (`magicGaps_two_one`).
5. **The shell spacing must grow** (`spacing_must_grow`). For `w(N) + g(l, j)` with any `g`,
   `w(4) - w(3) < w(6) - w(5)`. Equally spaced shells fail whatever the spin-orbit and orbit-orbit
   terms are (`no_equal_spacing_ladder`). In the Nilsson form the growth comes from subtracting
   the shell average of `l(l+1)`; so that subtraction is a needed input, not a convention.

## Relation to the window already on main

`NilssonMuChamberWindow` proves `1/4 < D/C < 17/41` for constant spacing with the shell average
subtracted, and with no false closure up to 184. There D/C = 1/2 fails. Result 3 allows any shell
energy and tests only up to 126, so its window is wider.

## Predictions against outcomes

| | predicted | found |
|---|---|---|
| T1 equal spacing, any f(j) | infeasible | infeasible |
| T2 same, any filling with the right counts, N <= 9 | infeasible | **feasible** (a filling that is not Mayer-Jensen) |
| T3 any spacing, any f(j) | feasible | **infeasible** |
| T4 shell average subtracted, any f(j) | none made | infeasible |
| T5 equal spacing, f(j) + a(l) | feasible | **infeasible** |
| T6 integer framings in the chamber of main | first is (3, 2) | (3, 2) |
| T7 unit ln q in that chamber | none | none |
| T8 double braiding only, any spacing | none made | infeasible |
| T9 range of D/C, any spacing | none made | 1/4 to 4/5, ends excluded |

T8 and T9 were added after the first run. T2 limits result 1: it needs the Mayer-Jensen filling.

## What a derivation must now supply

- an orbital twist opposite to the total-spin twist, with `1/5 < b/a < 3/4`;
- shell energies whose spacing grows between N = 3 and N = 6;
- the unit that both twists share, relative to the shell spacing.

The third is the open normalisation N43. The pair (2, 1) is only the smallest the window allows.
Nothing here derives it, and using it because it works would be a selection.

## The two other items

- `conj:magic-numbers-from-q` stays open. As worded ("some functional") it has no content, since
  the indicator of the magic set already satisfies the Lean property. Result 1 adds that a
  functional entering as a level energy through the total spin only cannot do it. The block's
  signal is a function of Z, not a level energy, so result 1 does not refute the conjecture.
- `BondExtensiveBinding` (`qou-fcn8`): `complete_graph_no_saturation` already excludes this law, and
  no Lean file outside its own uses the structure. It can only be retired, with the owner's consent.

## Literature

- Raychev, Roussev, Lo Iudice and Terziev, [nucl-th/9709034](https://arxiv.org/abs/nucl-th/9709034): the
  q-deformed oscillator with a spin-orbit term built from the J, L and S Casimirs. Its l(l+1) and
  l.s terms are separate, and the deformation is fitted to the modified oscillator. Read through an
  extracted summary, not in full.
- Liang, Meng and Zhou, [arXiv:1411.6774](https://arxiv.org/abs/1411.6774): pseudospin partners
  (l, l+1/2) and (l+2, l+3/2), which are the pair (3, 7/2), (5, 9/2) in the proof of result 1. Same
  limit: a summary of most of the text.
- Two searches found no statement of result 1. That is not evidence that it is new.

# Second round: one deformation supplies the spacing, the orbital term and the ratio

Probe: `round2_probe.py`, addenda 3 to 5 of the preregistration. Lean:
`QOU/MassTheory/OneDeformationShellLadder.lean` (no `sorry`, standard axioms).

## The family

To first order in the deformation t, the u_q(3) oscillator of Raychev and coauthors has levels
`ω N + t (N(N+1) - l(l+1))`. Add k whole double braidings of L with S in the same unit,
`- k t (2 l.s)`. Then D = t and C = k t, so D/C = 1/k. The only free data are the integer k and t/ω.

- **Growing spacing** (`oscShell_step`, `spacing_grows_iff`). The exact shell energy `[N] q^(N+1)`
  has spacing `q^(2N+2)`, which grows exactly when q > 1.
- **Ratio** (`magicGaps_iff`). For t > 0 the ladder holds if and only if k = 2 and
  1/36 < t/ω < 1/28, or k = 3 and 1/44 < t/ω < 1/36. So the ratio D/C can only be 1/2 or 1/3.
- **Cut-offs** (computed). With gaps counted up to 168 or 184, k = 3 keeps its whole interval and
  k = 2 keeps 1/36 < t/ω < 1/32.

## Filling order

Imposing only the counts 2, 8, ..., 126 (computed exactly by z3, shells N <= 8, not in Lean):

| Energy | Any filling order |
|---|---|
| the one-deformation family, any real C and any t > 0 | nothing new: C <= t and C >= 4t fail, and k = 2, 3 fail outside the closed intervals above |
| double braiding alone, any growing w | fails |
| f(j) nondecreasing, any growing w | fails |
| twist on J (D = C), any growing w | possible in general; fails once 2, 8, 20 are whole shells |
| f(j) nonincreasing, any growing w | possible, even when 2, 8, 20 are whole shells |

So the filling order is not an input for the one-deformation family. It is one for the first-round
theorem on a general f(j). For real C between t and 4t other than 2t and 3t nothing was tested.

## Strength

With ω = 1, t = ln q0 = 0.1043 is above both intervals, by a factor of 2.9 to 4.6. The unit of one
twist at q0 therefore fails for every k.

**A lead, found after the interval was known.** The Kauffman variable A has A^4 = q, and
ln(q0)/4 = 0.02609 lies in the k = 3 interval (ω/t = 38.34, between 36 and 44). The exact q-number
levels at deformation A with k = 3 give all seven magic numbers at every cut-off. Of the six points
scored (q0, q0^(1/2), q0^(1/4), each with k = 2, 3) this is the only one that passes. It is not
evidence: the point was put on the list because it had been seen to lie in the interval. In units
of A one twist of l has exponent 4 l(l+1), so a derivation has to explain a quarter of a twist, and
the number three. It has neither now.

## Predictions against outcomes

U1, U2, X2 and X3 as predicted. W1 wrong (both cases feasible). X1 half wrong: D = C fails as
predicted, f(j) nonincreasing does not.

## What is still assumed

1. a nucleon level has the energy of this family, with a minus sign on the double braiding;
2. the braiding term has the same unit as the orbital term;
3. k = 3 (or 2), and the unit t/ω.

## Proposal for `conj:magic-numbers-from-q` (owner's decision; nothing changed)

"Some functional" cannot be proved or refuted. Two precise replacements:

- **P1, the signal as defined.** "For K = 10 and q0, the strict local maxima of δ²Φ on even Z are
  the magic numbers." The block's own table already refutes this (maxima at 4, 12, 16). It would
  become a remark recording a negative.
- **P2, the level energy.** "The one-nucleon level energy is that of the u_A(3) oscillator with
  A^4 = q, minus three double braidings of orbit and spin in the same unit." Given this, the ladder
  is a theorem to first order (`magicGaps_iff`, with ln q0 between ω/11 and ω/9). What is
  conjectured is then only the energy itself.
