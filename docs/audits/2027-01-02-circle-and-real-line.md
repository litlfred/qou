# From the circle to the real line: does it make the share the strength of light?

Date: 2027-01-02. Status: research note. Work item `qou-vwl3`. No page text. Follows `2027-01-02-is-the-share-lights-strength.md` (#23061, #23066).

Owner, relayed by the swarm manager: *"keep psuhing"* (pushing).

**The question** (swarm manager). What the surface says about the last loop sits at `q² = -1`, on the unit circle. What the circuit says about the size of the drop sits at real `q`. Does the book turn `q` from one to the other, for one and the same closed diagram? Does that give "one quantum"? And is "the row read in the Higgs direction" on a page?

*Not blind.* The target `1/(q[9][10])` is known, and there was no separate commit of rules. No measured value is used, no comparison is made, and no value of `q` is derived.

## 1. Answer

1. **Yes, the book turns `q`.** It is proved for the crossing (`categorical-wick-rotation`), and the row of an owner ruling describes the step as the Reeb turn by the imaginary angle `i ln q`.
2. **It carries the whole number, but no new fact.** The zeros on the circle fix the value at every real `q`. This holds for every length of the row.
3. **It counts ticks.** A row of `n` strands makes a full turn in `n` passes. So 9 and 10 are the numbers of passes for the two rows.
4. **No quantum.** At the tick the channel of the circuit has the resistance zero, so the drop of the conductance has no value there. It is not one quantum. And a channel with a transmission fits the circle, while the drop lies on the real line.
5. **A better picture of the word.** Take the row in which *all* strands are neutral, as the Higgs vacuum would have it. Let one strand become charged and return. For `q > 1` the **last** strand is then the **most likely** one, and its share is exactly `1/(q[n][n+1])`. Before, the last place was the least likely one. That a row is read in this way is on no page, and the strand changes its letter, which light does not do.
6. **Better still** (added later, section 7d). Spread one charge over nine strands and let a tenth join. The largest chance falls by exactly `1/(q[9][10])`. No letter changes, and no end has to be named. The old yes or no is now "largest, not smallest". The fact was known before (`2027-01-02-one-charge-on-a-row-of-strands.md`); this wording is new. That this loss is the strength of light is still put in, and so is nine.

## 2. What the pages say about the turn

| Page or ruling | What it gives |
|---|---|
| `categorical-wick-rotation` | The crossing with the parameter `e_s`. For real `s` it is fixed by the conjugation. For imaginary `s` the conjugation gives its inverse. Turning twice reverses every crossing. |
| `markov-traces-at-roots-of-unity` | At `q = e^(iπ/e)` the crossing is unitary. At real `q` the involution fixes it. Positive traces: a finite list on the circle, an interval and two sequences at real `q`. |
| `reeb-thermal-circle` | The thermal step multiplies the weight `n` by `q^(-2n)`. For `q > 1` it never returns. |
| `quantum-integers-vanish-only-at-roots-of-unity` | `[n]` can be zero on the circle and is never zero at real `q > 1`. |
| `tv-rt-string-net-root-of-unity-only` | The constructions with finitely many labels exist on the circle only. What carries over are identities such as those of the 6j symbols. |
| Owner, 2026-12-27 | *"Only in the time step"* (the option chosen). The row adds: the Reeb turn by the imaginary angle `i ln q`. On Bring's surface the surface itself stays classical. |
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

- **At the tick the drop has no value.** The drop is `1/X`, and `X = q[n][n+1]` is a *resistance*. At a zero of `[n+1]` one has `[n]² = 1` and `X = 0`, so `1/X` does not exist there. The row with the added strand then has no resistance at all. At a zero of `[n]` it is the same with the shorter row (`[n+1]² = 1`). Nothing there is equal to one quantum in units of the first resistor.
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

The value for the last strand is in Phase 8 (`C^{vac,d}`). New here is the comparison of the places, for `q > 1` (for `q < 1` first and last exchange, and at `q = 1` all places are equal):

| Row at rest | The changed strand with the largest share | Share of the last strand |
|---|---|---|
| all neutral (`d`) | **the last** | `1/(q[n][n+1])` |
| all charged (`u`) | the first | `q/([n][n+1])`, the smallest |

So three things improve against the word:
1. The equal letters are the vacuum's own, and not eight charged ones.
2. The factor `q⁻¹` goes with it: weight of the vacuum row `q^(-n)`, times `q^(n-1)/[n]` for the place.
3. "The last place" is singled out as the largest share. In `2027-01-02-why-nine-states.md` it was the least likely one, and that was an objection.

**Read as an opponent.**
- *It is barely singled out near `q = 1`* (the checker). Neighbouring places differ by the factor `q²` only. Among all single changes the last place has the part `q^(n-1)/[n]`, and this goes to `1/n` when `q` goes to 1.
- *The strand changes its letter.* `d` to `u` and back is what a charged W does. Light changes no letter (`field-of-light`). One can say that light only meets the strand while it is charged, but no page does.
- *The largest share is not the only share.* The other places are there too. Together they have `q^(-n)/[n+1]`, and `[n]` drops out. Light cannot tell the places apart.
- *The vacuum is looked at once.* If the background is left open, the sum over all backgrounds is another number (Phase 8, test 8C).
- *The side.* With the mirror image of the sorting, first and last exchange places. With the other sign of `T₃` the neutral row is the `u` row. This is the old yes or no.
- *Is it light's strength?* Nothing here says so.

## 7. Two clocks, whole steps, and the factor one half (added later)

Owner, relayed: *"keep pushing on the wick rotation in q"*, *"keep pushing on the two clocks, 18 and 20 ticks"*, *"keep pushing on why light reads in whole steps"*. The ideas are the swarm manager's. I checked them. Section 7d is mostly a return to `2027-01-02-one-charge-on-a-row-of-strands.md`.

**Limits first.** 7a is true for every polynomial whose zeros lie on the circle. 7b is true for any two lengths without a common factor, also 3 and 5. Neither picks 9 and 10, and neither speaks of light.

### 7a. One clock for each row, and the turn

- **The clock** (Lean, `clock_product`). `q^(n-1)[n]` is the product of `q - ω` over the ticks `ω` of a clock with `2n` ticks, without `1` and `-1`. So 9 has 18 ticks and 10 has 20.
- **Once round the loop.** For `q > 1`

> `ln [n](q) = (n-1) ln q +` the average of `ln |[n](e^(it))|` over one turn, with the Poisson weight `(q²-1)/(q² - 2q cos t + 1)`.

  *Proof.* `q^(n-1)[n]` is `f(q) = 1 + q² + … + q^(2n-2)`, and `f(q) = q^(2n-2) f(1/q)`. All zeros of `f` lie on the circle. So `ln|f|` is harmonic inside, and its value at `1/q` is the average with this weight. The singularities on the circle are logarithms and do no harm (take the series of `ln(1 - z/ω)` term by term). ∎ The weight is the sum of `q^(-|m|) e^(imt)` over all whole `m`.
- **Is this damping the thermal step of the pages? Only for one sign of the charge.** The thermal step multiplies the weight `k` by `q^(-2k)`, so it makes negative weights larger. The Poisson weight damps both signs, by `q^(-|m|)`. The rates look different too, `q^(-|m|)` against `q^(-2k)`. They agree only if the weight `k` is read as half of `m`; for `ln|[n]|` only even `m` occur. No page has it. The pages on harmonic extension are about networks.
- **The factor `q^(2n)`** (Lean, `turns`): `q[n][n+1](1-q⁻²)² = q^(2n)(1-q^(-2n))(1-q^(-2n-2))`. It can be read as a turn. On a sorted row every crossing is the number `q`. One strand once round `n` others has `2n` crossings, so `q^(2n)`. With `n = 9` this is the tenth strand once round the nine. *But* the other sign, `q⁻¹[n][n+1]`, has `q^(2n-2)`, and this is one of the nine strands once round the other eight. So the reading fits both and decides nothing.
- **The last loop.** The ticks `±i` (`q² = -1`) are on the clock of 20 and not on that of 18. They give the size of `[10]` exactly one factor, `q + q⁻¹ = [2]`. That is all that the ninth loop carries over. The *response* of the chain is the ratio of the two clocks; the *drop* is one over their product.

### 7b. The vernier

- **The mark** (Lean, `two_scales`). The sums `a/[m] + b/[n]`, with `a, b` whole polynomials in `q, q⁻¹`, are exactly the multiples of `[g]/([m][n])`, `g = gcd(m, n)`. For neighbours this is `1/([n][n+1])`.
- **Generator, not "smallest".** The mark is fixed up to a factor that can be inverted, so up to a sign and a power of `q`. Multiplied by `q⁻¹, q⁻², …` it becomes as small as one likes. So the vernier does *not* give the factor `q⁻¹`.
- **What gives it** (Lean, `strongest_difference`): the difference of the two *largest* shares,

> `q^(m-1)/[m] - q^(n-1)/[n] = q⁻¹[n-m]/([m][n])` for `m < n`.

  With the two smallest shares one gets `q` in place of `q⁻¹`. For neighbours, and only for them if `q > 0`, the factor `[n-m]` is 1. So **one strand more is exactly one mark**, at every length.
- **One quantum?** One mark is *one* of something, and this is the nearest to "one quantum" so far. But its size changes with the length, and `e²/h` does not. No page connects them.

### 7c. Why whole steps?

- **By counting.** Put one charged letter on a sorted row of `n` strands. Each place has the share (a power of `q`)`/[n]`. A question "is the charge on one of these places?" adds such shares. So every answer is `a/[n]`, where `a` is a sum of powers of `q`, each taken 0 or 1 times. It is not a whole number: at `q = 1` it becomes one. The reading has to ask for the letter at places. A reading that mixes letters is excluded.
- **Pages.** `sm-fc-groups`: hypercharge is a whole number of units. `elementary-strand-force`, item 2: no power of an elementary line is the vacuum. `pieces-phase-force`: a state of charge `n` is multiplied by `λⁿ` for each strand `L` round it. So yes, charge comes in whole units. This is about charge and not about the reading.
- **Can light ask at one place?** `field-of-light` gives a phase to any object with a charge. So a line round *one* strand tells its neutral letter from its charged one and changes none. That is a reading which is diagonal in the letters.
- **The photon of the book is not.** It is a class of sums of crossings, and a crossing exchanges the letters of two places. On a sorted row every crossing is the number `q`, so there its element is only a number, `1 + φ₀q + φ₁q + φ₀₁`. It tells no place from another. How it is related to the field of light is open on the page itself.

### 7d. What a place pays

With one charge on `n` sorted strands let the places be numbered `k = 0, 1, …` from the most likely one. When a strand joins at the far end, the place `k` loses (Lean, `place_pays`, `losses_add_up`)

> `q^(-2k) · 1/(q[n][n+1])`,

and the `n` losses add up to the share of the new place, `q^(-n)/[n+1]`. The losses stand to each other like the resistors of `2027-01-02-is-the-share-lights-strength.md`: `1, q⁻², q⁻⁴, …`.

**Known before.** That strand 1 loses `1/(q[n][n+1])` and strand `i` loses `q^(1-2i)/([n][n+1])` is in `2027-01-02-one-charge-on-a-row-of-strands.md`, section 4 (Lean `first_loses`). New here are only the sum of the losses, the link to the resistors, and the wording without an end or a letter:

> **One charge is spread over nine strands. Let a tenth strand join. The largest chance falls by `1/(q[9][10])`.**

- *No letter changes.* So the objection "this is W and not light" of section 6 falls away.
- *No trace.* The shares are those of one state, and nothing is closed.
- *No letter, no end and no mirror image has to be named.* The largest chance is `q^(n-1)/[n]` before and `q^n/[n+1]` after, for `q > 1`, whichever letter is the odd one and at whichever end the strand joins. If it joins at the end of the most likely place, the largest chance after the step is on the new strand, and then it is no longer the loss of one strand.
- *But the yes or no has not gone* (the checker). The *smallest* chance falls too, from `q^(1-n)/[n]` to `q^(-n)/[n+1]`, and this is `q/([n][n+1])`. So the old choice "which letter, which end" is now the choice "largest or smallest", and for `q < 1` the two exchange. "Largest" is a more natural choice than an end, but it is a choice.
- *It is the circuit.* This is the drop from `G₉` to `G₁₀`, now as a chance.

**Against it.** It is a chance again, and the book has no Born rule. The largest chance is barely singled out near `q = 1`, where all places become equal. Why should the strength be the *loss* at *one* place? All places together lose exactly what the new one gains. And nine is put in. That note has two more objections, and they stand: the sorted row is not the vacuum of the book, and a chance is not the coefficient of `ħc/r`.

### 7e. Why α, and not 2α or 4πα?

- **The half.** `intro-sm-26-parameters` has `α = 1/(4πK)` in units with `ħ = c = 1`, with `K` the constant in the action of Maxwell. There `Z₀ = 1/K`. `transport-material-boundary` has `e²/h` for one channel, which is `e²/(2πħ)`. Together `α = (Z₀/2)(e²/h)`. So the half is `2π/4π`: one turn over the full sphere. It is *not* a free factor, once `α` is the number in Coulomb's law.
- **What is still put in.** That the unit of the row is `Z₀/2` and not `Z₀`. With `Z₀` the same number would be `2α`. I found no page that decides it. For a flat sheet the half comes from its two sides.
- So "no 2π enters" is right only because the quantum is `e²/h` for a whole turn. With `ħ` it would enter.

## 8. What is left

- **Gain:** the wording of 7d. It needs no change of a letter and no closing by the trace, and it names no letter and no end. The fact behind it was known.
- **Still put in:** (1) a sorted row of strands V with one charge on it; (2) nine; (3) the fall of the *largest* chance, and not of the smallest, is what counts when one strand joins; (4) this chance is the strength of light, in units where the first resistor is `Z₀/2`.
- So four and one sign, as before. The sign is now inside (3): "largest, not smallest".
- **The turn of `q`** explains 9 and 10 as ticks, and one strand more as one mark. It gives no quantum of a fixed size, and it does not choose nine.

## 9. Checks

- `scripts/circle_and_real_line_check.py`, exact: the product over the zeros; the order of the turn and `[n]² = 1` at the zeros of `[n+1]`, for 1 to 10 loops; no common zero of `[9]` and `[10]`; the shares of all places for both rows, `n = 2` to `5`, at two rational values of `q`, with the sorting built from the crossing.
- The shares for every `n` follow from the formula of Phase 8 for the diagonal entries. The chain relation for Dehn twists is a textbook fact; I checked only its effect on the loops.
- Lean (compiled directly, standard axioms, no `sorry`): `QOU/Electromagnetism/TwoClocks.lean` with `clock_product` (over a domain with a primitive `2n`-th root of one), `qnum_add`, `two_scales`, `strongest_difference`, `place_pays`, `losses_add_up`, `turns`, for every length and any commutative ring. The full library was not built.
- By hand: the average over one turn in 7a, 7c, 7e, and sections 5 and 6. The counting in 7c is not in Lean, since it only says that a sum of such terms is such a term.
