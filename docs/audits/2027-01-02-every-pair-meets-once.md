# Every pair meets once: what the torus knot T(t, 2t-1) exchanges, and at what cost

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no definition, no comparison with a measured value.

Owner, 2027-01-02, relayed by the swarm manager: *"and need to use torus knots computational mininial needs for maximum info transfer in general"* and *"prove for general model in QOU, not just SM"*.

## 1. Rules, written before the calculation

- **P1. Count.** For strands of degrees `t-1` and `t`, `N = 2t-1` letters, lines counted as 1: the pairs of letters, the steps between letters and the genera are treated for all `t`, in Lean.
- **P2. Map or count.** A crossing "stands for a pair" only if the pair can be read off the knot diagram: cut the thread at places the diagram itself names, and see which two pieces meet. If that works, a second question follows: are the pieces the *letters* of `V` and `W`? This counts only if the pieces can be told apart as `V` and `W` letters by the knot or by an axiom.
- **P3. The rule "most information for least computation".** *Exchanged:* each pair of pieces meets, once is enough. *Paid:* one unit per crossing. The rule is used as it stands: whatever meets all pairs at the least cost is admitted. Then I ask whether the torus knot is the only one. Controls: other torus knots with as many crossings as pairs, for all `N` up to 40; for `N = 5` all positive braid words with ten letters on 3 and on 5 strands; and other signs of the crossings.
- **P4. Neighbouring degrees.** Does the rule need them? Decided for two strands of any degrees.
- **P5. Compare** with the count of pairs of strands (`2027-01-02-least-action-and-pairs-of-strands.md`) and with the sum over linked loops, whose general form is `[4t-3][4t-2]`. Agreement at `t = 3` is called a reason only if an axiom asks for both.
- **P6.** No bracket `[n]` without a reason for the spacing `q^2`. No result is preferred because it gives 9 and 10.

*Known before these rules:* the manager's three counts and the idea of the rows; the target 9 and 10; and, in my head, that the thread of the usual diagram of `T(p,m)` falls into `m` pieces, and that two pieces meet according to their distance mod `m`. From a search result, seen before the rules: the petal number of `T(t, 2t-1)` is `4t-3`. Open to me: the controls in P3.

## 2. Answer

1. **There is a true map, and not only a count.** The thread of `T(t, 2t-1)` falls by itself into `N = 2t-1` pieces, and every two pieces cross exactly once. This holds for all `t` (Lean).
2. **It is the edge of a general rule.** `T(p, m)` has `m` such pieces. All pairs meet exactly when `m ≤ 2p-1`, and no pair meets twice exactly when `m ≥ 2p-1` (Lean). So for `m` pieces, `T(t, 2t-1)` has the fewest strands with which everything meets, and nothing is done twice.
3. **The pieces are not the letters of `V` and `W`.** They are pieces of one thread, all alike. That they number `t + (t-1)` is a count.
4. **The torus knot follows only with conditions added:** one closed thread, and all crossings of one kind. For five pieces it is then the only result that cannot be drawn with fewer crossings. Without these conditions there are others.
5. **9 and 10 come together only for `t = 3`, and no bracket follows.** This does not derive `[9][10]`.

## 3. The map (P2)

Draw `T(t, m)` as `m` equal steps on `t` strands. In each step the first strand passes over the `t-1` others and lands at the last place. Cut the thread before each of these over-passes. There are `m` pieces. Piece `s` passes over in step `s` and is then passed over `t-1` times, until it is first again. So in step `s` it passes over the pieces `s-1, ..., s-(t-1)`, counted mod `m` (Lean `piece_moves`, `piece_lands`, `crossing_pieces`).

> The crossing at step `s`, place `j` belongs to the pair `{s, s-j}`, `j = 1, ..., t-1`.

For `m = 2t-1` each difference mod `m`, up to sign, occurs once. So each pair occurs once (`every_pair_meets_once`). This is the manager's picture of rows, with the knot's own pieces. For `t = 2` it is the trefoil with its three arcs.

**Letters?** No, for three reasons.
- *One thread.* All pieces have the same kind of strand. By S0 a strand does not change from `V` to `W`.
- *Symmetry.* A turn by one step moves every piece to the next. It respects no division into `t-1` and `t` pieces.
- *At each moment* `t` pieces are on the braid and `t-1` are not. This gives the two degrees as numbers, but every piece takes both parts in turn.

**The steps between letters.** With `N` letters of degrees `t-1` and `t` there are `2N-1 = 4t-3` different steps, the crossings of `T(2, 4t-3)`. Here I find only the count. The crossings of that knot are all alike and lie in a circle. The steps lie on a line, with a middle one, zero.

*A better home for the second number.* By the literature (search result only) the petal number of `T(t, 2t-1)` is also `4t-3`: the least number of loops if the knot is drawn with a single crossing point for all strands. So both numbers belong to **one** knot for every `t`: `N(t-1)` double crossings, or `4t-3` petals. For `T(3,5)` they are 10 and 9. No second knot and no equal genus is needed. But I have no map from steps to petals, and no reason to multiply the two.

## 4. Most information for least computation (P3)

*The rule:* `N` pieces, every two meet; pay for each crossing. At least `N(N-1)/2` crossings are needed, and with that number each pair meets once. What reaches it?

| Conditions added | Result |
|---|---|
| none | many; for `N` open strands the half twist, which is the known least word |
| one thread, all crossings of one kind, `N = 5`, ten letters | on 3 strands: 42 words of 682, all of them `T(3,5)`. On 5 strands: 1760 words of 260880, all with the Alexander polynomial of `T(3,4)`, which has a diagram with 8 crossings |
| the same, and the knot has no diagram with fewer crossings | `T(3,5)` only |
| one thread, signs free | others: the diagram of `T(3,5)` with alternating signs has the same pieces and is the knot 10_123 |

Ten letters cannot give a knot on 2 or 4 strands. On 7 or more strands the genus is at most 2, and I did not search there. By genus such a knot is not `T(3,5)`; that it has a diagram with fewer crossings I take from the knot tables, from memory. For `N = 7` and more I made no search of words, so there the uniqueness is open.

**By count alone the torus knot is not forced.** Torus knots with `N(N-1)/2` crossings:

| N | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|
| pairs | 3 | 6 | 10 | 15 | 21 | 28 | 36 |
| torus knots | T(2,3) | none | T(3,5) | T(2,15), T(4,5) | T(2,21), T(4,7) | T(3,14), T(5,7) | T(5,9) |

For even `N` no torus knot has the property of section 3, since `2p-1` is odd. `T(4,5)` has 15 crossings but 5 pieces, and some pairs meet twice.

**"Least" does not choose the conditions.** That all pairs must meet, that the thread is one, and that the signs are equal is put in. This is the same limit as in the count of pairs of strands.

## 5. Neighbouring degrees (P4)

The knot needs only that `N` is odd; its number of strands is then `(N+1)/2`. For two strands of degrees `d < e` this is the larger degree exactly when `e = d+1` (Lean `strands_are_neighbours`). So neighbours are needed only if the knot is to run on `e` strands. That is a condition put in, not a result.

## 6. Comparisons (P5)

**With the earlier count of today.** Ten, or nine without the pair `VV`, is there the least number for five *different* strands, by the half twist. Here it is ten for five pieces of *one* thread. The numbers agree because both are all pairs once. The braids differ: closed up, the half twist gives three loops, and not a knot. That light is one direction of four, so a quarter of all pairs, belongs to the letters. It does not carry over, since the pieces are not letters.

**Only `t = 3`** (Lean `steps_and_pairs`, `genera`).

- `pairs - (steps + 1) = (2t-1)(t-3)`, and the genera `(t-1)^2` and `2(t-1)` differ by `(t-1)(t-3)`.
- So "`n` and `n+1`" and "the same genus" are one fact. The reason is the formula crossings = 2 genus - 1 + strands.

**With the linked loops.** Their general form is `[4t-3][4t-2]`, here it would be `[4t-3][(2t-1)(t-1)]`. They agree for `t = 3` only.

- The linked loops have the better ground for the *brackets*: they are values of loops, so the spacing is given. That their last colour is `4t-3` is not shown.
- The pairs have a real map, but only for the plain number. Nothing here gives `[10]`.

**Could `t = 3` follow from asking both to agree?** As algebra, yes. As a reason, no. One number grows like `4t`, the other like `2t^2`. That two such curves cross is no surprise. It would be a reason only if an axiom said that both count the same thing. I know none. The degree 3 stays an input of S0.

**Brackets (P6).** A crossing counts 1. The form `[c]` comes from a braid minus its mirror image, and `q` as its base is a choice (`2027-01-02-light-counts-crossings.md`).

## 7. Checks and limits

- Lean: [`QOU/StandardModel/EveryPairMeetsOnce.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/EveryPairMeetsOnce.lean), no `sorry`. That its labels describe the usual diagram of the torus knot is a definition there. The script reads the same labels off the braid word, for `p < 9`, `m < 20`.
- Script: `computations/audits/every_pair_meets_once.py`, whole numbers only. "All of them `T(3,5)`" is shown by braid moves, not by the polynomial alone.
- A first run of the search counted words that leave a strand untouched. Those close to links. They are removed.
- The letters of `V` and `W` are counted with the line as 1, as the manager asked.
- **Literature.** Crossing number and genus of torus knots: standard (Murasugi 1991), from memory. Petal number: [arXiv 2310.19486](https://arxiv.org/abs/2310.19486), seen as a search result only. That 10_123 is the closure of the alternating word, and that it needs ten crossings: knot tables, from memory. I found no source for "every pair of pieces meets once" (one search); it is easy, so it may well be known.
