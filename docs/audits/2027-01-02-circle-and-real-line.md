# From the circle to the real line: does it make the share the strength of light?

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text. Follows `2027-01-02-is-the-share-lights-strength.md` (#23061, #23066).

Owner, relayed by the swarm manager: *"keep psuhing"* (pushing).

**The question** (swarm manager). What the surface says about the last loop sits at `q² = -1`, on the unit circle. What the circuit says about the size of the drop sits at real `q`. Does the book turn `q` from one to the other, for one and the same closed diagram? Does that give "one quantum"? And is "the row read in the Higgs direction" on a page?

*Not blind.* The target `1/(q[9][10])` is known, and there was no separate commit of rules. No measured value is used, no comparison is made, and no value of `q` is derived.

## 1. Answer

1. **Yes, the book turns `q`.** It is proved for the crossing (`categorical-wick-rotation`), and the owner has ruled what the step is: the Reeb turn by the imaginary angle `i ln q`.
2. **It carries the whole number, but no new fact.** The zeros on the circle fix the value at every real `q`. This holds for every length of the row.
3. **It counts ticks.** A row of `n` strands makes a full turn in `n` passes. So 9 and 10 are the numbers of passes for the two rows.
4. **No quantum.** At the tick the channel of the circuit has resistance zero, not one quantum. And a channel with a transmission fits the circle, while the drop lies on the real line.
5. **A better picture of the word.** Take the row in which *all* strands are neutral, as the Higgs vacuum would have it. Let one strand become charged and return. The **last** strand is then the **most likely** one, and its share is exactly `1/(q[n][n+1])`. Before, the last place was the least likely one. That a row is read in this way is on no page, and the strand changes its letter, which light does not do.

## 2. What the pages say about the turn

| Page or ruling | What it gives |
|---|---|
| `categorical-wick-rotation` | The crossing with the parameter `e_s`. For real `s` it is fixed by the conjugation. For imaginary `s` the conjugation gives its inverse. Turning twice reverses every crossing. |
| `markov-traces-at-roots-of-unity` | At `q = e^(iπ/e)` the crossing is unitary. At real `q` the involution fixes it. Positive traces: a finite list on the circle, an interval and two sequences at real `q`. |
| `reeb-thermal-circle` | The thermal step multiplies the weight `n` by `q^(-2n)`. For `q > 1` it never returns. |
| `quantum-integers-vanish-only-at-roots-of-unity` | `[n]` can be zero on the circle and is never zero at real `q > 1`. |
| `tv-rt-string-net-root-of-unity-only` | The constructions with finitely many labels exist on the circle only. What carries over are identities such as those of the 6j symbols. |
| Owner, 2026-12-27 | `q` acts only in the time step, "the Reeb turn by the imaginary angle `i ln q`". On Bring's surface the surface itself stays classical. |
| Owner, 2026-12-27 | *"there is plank time tick which is complete reeb circuit. then there is the wick time that is sub-plank and on which the crossings CNA happen. they are already related"* |

Two consequences:

- **The turn does not lead from a real `q` to a tick.** It takes `q = e^h` to `e^(ih)`, a turn by the angle `h = ln q`. The closing point of `n` strands is the angle `π/n`. To ask that they agree would be a condition on `q`. No page has it, and it would derive `q`, which the owner has excluded.
- **The ruling speaks against one mixed form.** If the surface stays classical, its statement about the last loop (`q² = -1`) is about the surface alone. The `q` of the drop belongs to the time step.

## 3. From the zeros to the number

Let `t = q + q⁻¹`. The row of `n` strands has `n-1` loops, and its form has the determinant

> `[n] = (t - 2cos(π/n)) (t - 2cos(2π/n)) … (t - 2cos((n-1)π/n))`.

The zeros lie on the circle, at `q = e^(iπk/n)`. At real `q` the value is the product of the distances from `t` to them. So for the same diagram the circle fixes the real line. The drop is

> `1/(q[n][n+1])`, with one factor for every zero of the two rows.

This is a real bridge: nine and ten are read off on the circle, and the size on the real line.

**What it does not do.**
- It holds for every `n`. It is the statement that a polynomial is known by its zeros.
- `[9]` and `[10]` are never zero at the same point. So there is no single tick for the product; there are two.
- The factor `q⁻¹` has no zero. On the circle it is only a phase.

## 4. The tick count

- **Strands.** One pass is `σ₁σ₂…σ₍n-1₎`: one strand goes over all the others. After `n` passes the braid is one full turn. So a pass is a ninth of a turn for nine strands and a tenth for ten.
- **Loops on the surface.** Let one pass be one Dehn twist along each loop of the row. Nine loops on genus 4: after **10** passes everything is back (the two ends are closed by discs). Eight loops: after **9** passes every loop is reversed, and after 18 everything is back. This is the classical chain relation. On the table of crossings I checked it exactly for 1 to 10 loops.
- **The sum.** `q^(n-1)[n] = 1 + u + … + u^(n-1)` with `u = q²`. On the circle this is a polygon with `n` equal turns, and it closes at the `n`th. At real `q` it is the sum of the same `n` steps, now as stretchings, which never close.

So "9 and 10 are the steps of a full turn" is right, and it is a plain count, like the number of strands. In the owner's words the full turn would be the tick and the passes lie below it. That fit is my reading. The length 9 stays put in.

## 5. One quantum?

- **At the tick the value is zero, not one.** The drop is `1/X` with `X = q[n][n+1]`. At a zero of `[n+1]` one has `[n]² = 1` and `X = 0`. The row with the added strand then has no resistance at all. Nothing there is equal to one quantum in units of the first resistor.
- **Two different sides.** A channel of `transport-material-boundary` has a transmission between 0 and 1. That fits a crossing that preserves lengths, so the circle. The drop needs real `q`, where the crossing stretches one state by `q` and shrinks the other to `q⁻¹`. So "one channel" and "the size of the drop" are natural on different sides of the turn. This is an argument and not a proof.

**So the gap of the last note stays: nothing here says that the step is one quantum.**

## 6. The row read in the Higgs direction

**What is on pages.**
- `sm-wk-higgs`: the Higgs field points in one direction, and the charge `Q = T₃ + Y` leaves it fixed.
- `higgs-bidoublet-vacuum`: under the full gauge group the vacuum is a vector that is not invariant. As a closed diagram, though, it is the cup, and it leaves the diagonal SU(2) unbroken. So as a *diagram* it prefers no letter. This agrees with Phase 8: no diagram that respects V gives the product.
- The neutral letter is then `d` with the weight `q⁻¹` (`2027-01-02-the-letter-and-the-share.md`, with the sign of `T₃` as on the pages).

**What is not on a page:** that nine strands V, sorted and closed, stand in this direction, or that a row is read letter by letter.

**And the word `u…ud` is not the Higgs row.** It has eight charged letters. The row in the Higgs direction is `d…dd`. Its share is `q^(-n)/[n+1]`, and this is not the formula.

**But one change of the Higgs row is.** Start with all `d`. Let strand `k` (`k = 1, …, n`) become `u`, sort, and change it back. The closed value, divided by `[n+1]`, is

> `q^(2k-1-2n)/([n][n+1])`, and for the last strand `k = n` it is `1/(q[n][n+1])`.

The value for the last strand is in Phase 8 (`C^{vac,d}`). New here is the comparison of the places:

| Row at rest | The changed strand with the largest share | Share of the last strand |
|---|---|---|
| all neutral (`d`) | **the last** | `1/(q[n][n+1])` |
| all charged (`u`) | the first | `q/([n][n+1])`, the smallest |

So three things improve against the word:
1. The equal letters are the vacuum's own, and not eight charged ones.
2. The factor `q⁻¹` goes with it: weight of the vacuum row `q^(-n)`, times `q^(n-1)/[n]` for the place.
3. "The last place" is singled out as the largest share. In `2027-01-02-why-nine-states.md` it was the least likely one, and that was an objection.

**Read as an opponent.**
- *The strand changes its letter.* `d` to `u` and back is what a charged W does. Light changes no letter (`field-of-light`). One can say that light only meets the strand while it is charged, but no page does.
- *The largest share is not the only share.* The other places are there too. Together they have `q^(-n)/[n+1]`, and `[n]` drops out. Light cannot tell the places apart.
- *The vacuum is looked at once.* If the background is left open, the sum over all backgrounds is another number (Phase 8, test 8C).
- *The side.* With the mirror image of the sorting, first and last exchange places. With the other sign of `T₃` the neutral row is the `u` row. This is the old yes or no.
- *Is it light's strength?* Nothing here says so.

## 7. What is left

- **Gain:** the "last strand" and the "letter" now come from one statement: the row stands in the Higgs direction, and its most likely single change is counted.
- **Still put in:** (1) the row of nine strands V, sorted and closed; (2) it stands in the Higgs direction; (3) the single most likely change is what counts; (4) its share is the strength of light. Beside them the sign of `T₃` with the side.
- The count is not smaller than before. The choices are better motivated, and two of them are physics that can be argued about: (2) and (3).
- **The turn of `q` is used up** for this question. It explains the numbers 9 and 10 as ticks, and it gives no quantum.

## 8. Checks

- `scripts/circle_and_real_line_check.py`, exact: the product over the zeros; the order of the turn and `[n]² = 1` at the zeros of `[n+1]`, for 1 to 10 loops; no common zero of `[9]` and `[10]`; the shares of all places for both rows, `n = 2` to `5`, at two rational values of `q`, with the sorting built from the crossing.
- The shares for every `n` follow from the formula of Phase 8 for the diagonal entries. The chain relation for Dehn twists is a textbook fact; I checked only its effect on the loops.
- No Lean. Sections 5 and 6 are arguments by hand.
