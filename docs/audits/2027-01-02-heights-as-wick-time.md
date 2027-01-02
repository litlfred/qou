# Are the heights of the nine passes steps of Wick time?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no definition, no comparison with a measured value. Follows `2027-01-02-every-pair-meets-once.md`, section 3a.

Owner, 2027-01-02, relayed by the swarm manager, on the sentence that the passes lie over one point but not at one time: *"wick time"*.

The reading to test, by the manager: in the one-point picture of the closed braid `(σ₁…σ_(t-1))^(2t-1)` the thread passes `p = 4t-3` times over one point, at `p` different heights. If one step of height carries `q²`, the sum over the heights, middle at 0, is `[4t-3]`.

## 1. Rules, written before the calculation

- **H1. Grading or order.** The heights count as a grading only if the closed braid fixes their *differences*, and not only their order. Test: which changes of the heights leave the closed braid as it is? A weight `q^(2h)` is admitted only if it is the same after all of them, or changes in a way that a page allows. The thermal step of `def:reeb-thermal-circle` is used as defined there.
- **H2. Control.** The same sum is formed for other threads with the same number of passes, the unknotted one included. If it is the same, the sum knows the number of passes and nothing else.
- **H3. Cost of one level.** What happens to the closed braid if two neighbouring heights are exchanged. For `T(3,5)` all orders of nine heights are searched, and the number with its Alexander polynomial is reported, whatever it is.
- **H4. Caps.** The caps and cups of the thread are counted, for the braid and for the flower. The number is not adjusted to nine.
- **H5. Ten.** One more pass is examined as it is: is it one thread, and is it the same braid?
- **H6. Direction.** Whether up and down can be told apart.
- "No" is an answer. No number is compared with a measured one.

*Known before these rules:* the target `[9]` and `[10]`. In my head: an even number of passes does not give one thread, and the highest pass can be brought to the bottom. Open to me: the count in H3.

## 2. Answer

**No, a height is only an order.** `[9]` is put in by the choice that every step carries `q²`. The sum counts passes and knows nothing else of the braid.

**What remains** is a real picture: the heights lie on a *circle*, as Wick time does in `def:reeb-thermal-circle`. But then going once round all levels is *one* thermal step, and not nine.

| Question | Answer |
|---|---|
| Is the height a grading? | No. Only the order of the passes is fixed, and even this only up to bringing the top pass to the bottom |
| Is every height order allowed? | No. Of 40320 orders only 36 have the polynomial of `T(3,5)`. One exchange of neighbours always destroys it |
| How often does a cap close the thread? | 3 times in the braid, 5 times in the flower, never 9 |
| A reason for `[10]`? | No. Ten passes make five threads |
| Up or down? | Not fixed. `[9]` is the same both ways |

## 3. Why the height is no grading (H1, H2)

- *Distances mean nothing.* Every other choice of heights with the same order is the same closed braid. So no step has a size.
- *The heights lie on a circle.* The highest pass can be brought round the outside to the lowest place, and the closed braid stays as it is. (By hand; the script confirms it on the polynomial for all nine shifts of one example.)
- *A weight on this circle.* Suppose each level carries the same factor `u`. Then once round gives `u^p = 1`, and `u - 1` kills the sum of all weights (Lean `level_has_finite_order`, `sum_of_levels_vanishes`). With `u = q²` this says `q^18 = 1` and, where `q² - 1` can be cancelled, `[9] = 0`. The page says the opposite for real `q > 1`: the thermal step is never periodic on an element of nonzero weight.
- *With a cut.* The page allows a twist: an element may go from the front to the back if `σ_q` acts on it, `h(xy) = h(y σ_q(x))`. Read in this way, the whole circle of heights is **one** thermal step. It multiplies by `q^(-2n)`, and `n` is the weight of the element, not a height. Nine equal levels would then share it, `q^(2n/9)` each. That is not the step `q²`.
- *Control.* Nine passes with falling heights 9, 8, ..., 1 are an unknotted thread, and the sum over the heights is again `[9]`. Of the 40320 orders, 24992 have the polynomial 1 of the unknotted thread. So the sum is a count of passes.

The manager's remark is right that the letters of `V` and `W` do not enter. But for the same reason nothing else enters either.

## 4. The cost of one level (H3)

Two neighbouring passes meet once. To exchange their heights, one must go *through* the other. That changes one crossing into its opposite. It is not a move of the closed braid, and not a cap with a cup.

*Search for nine passes.* Up to bringing the top pass down there are `8! = 40320` orders. 36 have the polynomial of `T(3,5)`, in 4 classes under turning the flower, and the mirror image exchanges these classes. So at most 18 orders belong to `T(3,5)` itself, since it is not its own mirror image. None of the 36 possible exchanges of neighbours in the four classes keeps the polynomial. So the picture is rigid: a step of height is never free, and it always leads to another closed thread.

This is a difference to time. A thread can wait for one tick. Here it cannot move by one level and stay what it is.

## 5. Caps, ten passes, direction (H4 to H6)

- **Caps.** The closed braid on `t` strands has `t` caps and `t` cups. The flower turns always in the same sense, by half a turn and `1/(2p)` more from pass to pass. With `p = 4t-3` this is `(p+1)/2 = 2t-1` full turns, so `2t-1` caps and as many cups: 5 for `T(3,5)` (by hand). The weight of the page belongs to a cap. So it enters 3 or 5 times, and no count gives nine.
- **States and passes.** The owner's word *"each wick step is a step through each state of the character"* fits a strand with nine states: closing it gives `[9]`. That is a strand of degree 9. The thread here passes nine times, but it has the states of one fundamental strand.
- **Ten.** An even number `p` of passes gives `p/2` threads (Lee and Lee, introduction; script). So ten passes are five threads and not one. The next picture of one thread has eleven passes. A full turn more on three strands costs up to four passes more, and not one (by their Corollary 4.10). So `[10]` has no reason of this kind, and `[9]` and `[10]` do not stand side by side here.
- **Direction.** Turning the heights upside down gives the mirror image. The sum is the same, so it cannot decide between `q` and `1/q`.

*What would reopen it:* a structure on the closed braid that fixes the distance between two heights.

## 6. Checks and limits

- Lean: [`QOU/StandardModel/HeightsOnACircle.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/HeightsOnACircle.lean), three short theorems, no `sorry`.
- Script: `computations/audits/heights_as_wick_time.py`, whole numbers only. The polynomial is compared at three values mod a prime. So "36" counts orders with this polynomial. A change of the polynomial proves a change of the thread; agreement does not prove that it is the same.
- Page read: `def:reeb-thermal-circle`. That a whole turn of the heights is one thermal step is a reading of mine, and no page says it.
- **Literature.** As in `2027-01-02-every-pair-meets-once.md`: Lee and Lee, arXiv 2310.19486, for the flower. That `T(3,5)` is not its own mirror image is standard, from memory. I found no page or paper that reads the heights as time; I searched the corpus only.
