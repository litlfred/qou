# Gears, the line, and the charge part of a turn

2027-01-02. Work item qou-vwl3. Research note: no page, number or definition changes. Follows `2027-01-02-all-strands-one-photon-loop.md` and
`2027-01-02-the-charge-symmetry-and-its-lens.md`. The carry between two gears is in the two-strands session's note on nine as a gear (#22828).

Owner, 2027-01-02, as relayed by the swarm manager:
- "[V.W] shoudl give the wight of the second gear ratio or so, no?"
- "what does this say about FSC... maybe a different formulation?"
- "not clear what is open/what is being calculated.  is it that maybe V+W* or W, W* interaction of whavet on L picks up somehitn.."

## The rules, committed before anything is proved

The text is left as committed. "Photon part" in it means the part along the charge, called *charge part* below; the photon itself is another object (see the note before this one).

Strands `X`, `Y` of coprime degrees `d`, `e` with trivial determinants, charged as `X ⊗ L^(ek)` and `Y ⊗ L^(-dk)`. `u` is the crossing of `L` with itself.

- **Rule G.** The ratio between the two gears is the full turn of one around the other.
- **Rule S (premise, not an axiom).** All crossings among the charged strands have one scale.
- **Rule F.** The photon part of a turn is its part along the direction `Q` that fixes the vacuum, in the form that gives the exponents of `q`.

**Tests.** The photon part must be a fixed number times the product of the two charges. Nothing may be chosen to reach a value, and nothing is compared with a measured number.

## Answer in short

1. **Bare gears do not touch.** With coprime degrees and trivial determinants the turn of `X` around `Y` is 1. So `V` around `W` gives no ratio.
2. **The line joins them.** The charged strands go around each other by `u^(-2dek²)`. By itself this is as free as `u`.
3. **Under the one-scale premise it is a power of `q`:** `q^(-2/(d+e))`, for the Standard Model `q^(-2/5)`. The charge unit `k` drops out.
4. **Under the same premise the charge part of a turn has a fixed exponent.** For states of charges `a`, `b` it is `q^(2ab/(Q,Q))`, and `q^(3ab/2)` in the Standard Model. The corpus lists
   electromagnetism as `q^(a Q₁Q₂)` with the exponent not fixed (table of forces as double braid channels). The premise fixes it, and the charge test is met.
5. **What is open** is the step from a turn to a coupling. No rule of the book gives it. The natural classical one contradicts the formula the book uses.

## What the line sees

The owner asked about "V+W* or W, W*":

| Pair | Line charge, general | Standard Model | `L` around the whole pair |
|---|---|---|---|
| `X X*`, `Y Y*` | 0 | 0 | 1, it sees nothing |
| `X Y*` | `(d + e) k` | `V W*`: `5k` | `u^(2(d+e)k)`, times roots of 1 |
| `Y X*` | `-(d + e) k` | `W V*`: `-5k` | the inverse |

So it is `V` with `W*` that picks something up, and not `W` with `W*`. One caution: this is about `L` going around the whole pair. Inside the pair `W W*` the two partners still see each other through the
line, by `u^(-8k²)`. (From `charge_channel` and `turn_dual`; the table by hand.)

## The two gears

| Statement | Status |
|---|---|
| If `X` meets `Y` by a number `m`, then `m^gcd(d, e) = 1`; for coprime degrees `m = 1` | on main, `meet_gcd`, `transparent_of_coprime`, `transparent_two_three` |
| All crossings of the two charged strands have one scale exactly if `s = u^((d+e)k²)`, where `q = s^(de)`. So `q = u^(de(d+e)k²)`; for 2 and 3 the exponent is 30 | Lean, `one_scale_degrees` |
| One around the other, to the power `d + e`, is `q^(-2)` | Lean, `mutual_turn` |
| The line's part in `X` around itself, to the power `d(d+e)`, is `q^(2e)`: `q^(3/5)` for `V`, and `q^(4/15)` for `W` by exchanging `d` and `e` | Lean, `self_turn` |

**Rule G** therefore holds only with the premise. Without it the ratio is the free number `u`. The common scale is `q^(-1/(d+e))`, the scale of one strand of degree `d + e` with trivial determinant. So the
premise says that the charged strands cross as if they were parts of one strand of degree 5. This is the one-channel reading of `rem:weak-mixing-angle-what-is-missing`, which is not derived there either.

**The order of the gears.** `[de]_q = [d]_q [e]_(q^d) = [e]_q [d]_(q^e)`: either gear can come first. This is arithmetic (`teeth_mul` in #22828) and does not use the crossings.

## The charge part of a turn

Under the premise the exponents of `q` on letters come from the form in which the five letters are orthonormal, on weights that add to 0. Take `Q` with the charge 1 on the upper letter of `V`, 0 on the lower, and `-1/r` on
each of `r` letters of `W`.

- **The split.** A weight `x` is its charge `a` times `Q/(Q,Q)` plus a part that does not see `Q`. So the form of `x` and `y` is `ab/(Q,Q)` plus the rest (Lean, `charge_part`, cleared of fractions).
- **The norm.** `(Q,Q) = 1 + 1/r` (Lean, `norm_of_charge`, in units of `1/r`), so `4/3` for three colours. A full turn has twice the crossing's exponent: `2ab/(Q,Q) = 3ab/2`.
- **The weak share** of the norm is `(T₃,T₃)/(Q,Q) = r/(2(r+1))`, which is `3/8` at `r = 3`. This is the value already on the page `rem:weak-mixing-angle-what-is-missing`.
- **General degrees.** With `d > 2` the vacuum on one letter of `X` leaves `d - 1` letters that are not told apart. There is one charge symmetry that treats them alike, with the charge `1/(d-1)` on each and
  `(Q,Q) = 1/(d-1) + 1/e`.

This is the diagonal part of the turn. The crossing of `V` also exchanges letters, and that part is not a number.

**Are `[9]` and `[10]` gears?** The gears give ratios and powers of `q`. They do not give the two integers of `prop:em-coupling-projection`, which that page calls chosen. The gear rule applied to 2 and 3 would put 6 and 7 there, so the
rule "product of the gears, and the next integer" is refuted as the source of 9 and 10.

## Which trace

Is the charge the difference between the pair `V V*` and the pair `W W*`?

- The neutral processes on `V + W` are `e_V` and `e_W`, by independence. The line charge is `3 e_V - 2 e_W`, or `e_V/2 - e_W/3`. So its line part is such a difference.
- The combination with quantum trace 0 is `e_V/[2] - e_W/[3]`, with quantum norm `1/[2] + 1/[3]`. **It is not the line charge**, unless `[2] = 2` (`q` is real and positive here): the line charge has the quantum trace `-(2δ+1)(δ-2)` with `δ = [2]` (Lean, `line_trace`; the same number is
  on the page above).
- The axioms decide between the two. The line is carried a whole number of times, and both determinants are neutral when the letters are counted plainly. So the electric charges are plain numbers and not quantum integers.
- The exponent `3/2` uses no trace. It comes from the crossing's own form on weights, where each letter counts once. A quantum trace would enter only in the other premise, one action with one trace. There the quantum trace also mixes
  `T₃` with `Y`, as the page says, so the split into charge and the rest would itself change.

The weight inside `V` must be added to get `Q`. It is no process, so no combination of `e_V` and `e_W` is the whole charge.

## From a turn to a coupling

- **In the corpus.** I found no rule that turns a crossing into a coupling. The table of forces imports the `1/r` shape from the classical lattice and leaves the exponent open. `def:writhe-character` reads half the writhe as a charge, and
  `half-writhe-not-electric-charge` says that this is not the electric charge. The formula `q^(-1)/([9][10])` is chosen. The search was by words and can have missed a differently worded rule.
- **The classical rule.** A circle around a unit charge at the speed of light has the Coulomb phase `2πα` at every radius. Setting `e^(2πα) = q^(2/(Q,Q))` gives `α = ln q / (π (Q,Q))`. It is the manager's identification and not the book's.
- **What it would contradict.** Both statements use only `q ≥ 1`.
  - At `q = 1` it gives 0, and the book's formula gives `1/90`.
  - It grows with `q`, and the book's `1/(q[9][10])` falls with `q`. The page on the fine-structure data uses this: a stronger coupling at high energy means `q` nearer to 1. The classical rule would reverse that.
  - `q` is real, so a turn is a stretch and not a phase. The rule needs a rotation from real to imaginary time that the book does not supply for this step.

So they are different functions of `q` and run in opposite directions. They agree at one value of `q > 1` only, and nothing singles it out. Nothing here chooses between them, and no value is given.

## Against the tests

The charge part is a fixed number times `ab`: passed, under Rule S. Nothing was chosen to reach a value. Rule G fails for bare strands and holds for charged ones only with Rule S.

## What is being calculated, and what is open

| | |
|---|---|
| Derived from the axioms | Which states have which charge; which pairs the line sees |
| Derived from the one-scale premise | The exponent of `q` in the charge part of a turn |
| A premise, not derived | One scale for all charged strands |
| Open | The step from a turn to a coupling |
| Chosen on the page | `q^(-1)`, 9 and 10 |

## Literature

No new search. The form on weights that gives the exponents of the crossing, and the scale `q^(-1/n)` for a trivial determinant, are standard for the quantum groups of `SL_n`. The ratio `3/8` is that of SU(5) (Georgi and Glashow).
