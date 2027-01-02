# Every pair meets once: what the closed braid (σ₁…σ_(t-1))^(2t-1) exchanges, and at what cost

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

**Language.** The owner ruled on the same day, relayed by the swarm manager after the calculation: *"knot language is deprecated"* and *"knot only observation cap cup"*. The manager reads this so: braids are the objects, and a knot appears only when an observation closes the strands with cap and cup. So `T(p, m)` is used below only as the *name* of the closed braid `(σ₁…σ_(p-1))^m`. Section 1 keeps its old words, since it was fixed before.

1. **There is a true map, and not only a count.** The thread of the closed braid `(σ₁…σ_(t-1))^(2t-1)`, named `T(t, 2t-1)`, falls by itself into `N = 2t-1` pieces, and every two pieces cross exactly once. This holds for all `t` (Lean).
2. **It is the edge of a general rule.** `T(p, m)` has `m` such pieces. All pairs meet exactly when `m ≤ 2p-1`, and no pair meets twice exactly when `m ≥ 2p-1` (Lean). So for `m` pieces, `T(t, 2t-1)` has the fewest strands with which everything meets, and nothing is done twice.
3. **The pieces are not the letters of `V` and `W`.** They are pieces of one thread, all alike. That they number `t + (t-1)` is a count.
4. **Is this braid forced?** That the thread is drawn as a closed braid is in the spirit of the owner's rule. Two conditions are still put in: the closure is one thread, and all crossings are of one kind. For five pieces `T(3,5)` is then the only result whose closure cannot be drawn with fewer crossings. If the drawing need not be a closed braid, there are others with the same exchange and the same cost. They too are closures of some braid, as every knot is (Alexander), but not with these ten crossings.
5. **9 and 10 come together only for `t = 3`, and no bracket follows.** This does not derive `[9][10]`.

## 3. The map (P2)

Draw `T(t, m)` as `m` equal steps on `t` strands. In each step the first strand passes over the `t-1` others and lands at the last place. Cut the thread before each of these over-passes. There are `m` pieces. Piece `s` passes over in step `s` and is then passed over `t-1` times, until it is first again. So in step `s` it passes over the pieces `s-1, ..., s-(t-1)`, counted mod `m` (Lean `piece_moves`, `piece_lands`, `crossing_pieces`).

The braid is `(σ₁…σ_(t-1))^m`, and one step is one factor.

> The crossing at step `s`, place `j` belongs to the pair `{s, s-j}`, `j = 1, ..., t-1`.

For `m = 2t-1` each difference mod `m`, up to sign, occurs once. So each pair occurs once (`every_pair_meets_once`). This is the manager's picture of rows, with the braid's own pieces. For `t = 2` it is the trefoil with its three arcs.

**The closing matters.** In the open braid the same cuts give `m + t - 1` pieces, since the pieces at the two ends are not joined. Two pieces more than `t-1` apart then never meet. So "every pair meets once" is true only after the strands are closed, by cap and cup.

**Letters?** No, for three reasons.
- *One thread.* All pieces have the same kind of strand. By S0 a strand does not change from `V` to `W`.
- *Symmetry.* A turn by one step moves every piece to the next. It is one cycle on the pieces, so it keeps no proper part of them, and no division into `t-1` and `t` pieces.
- *At each moment* `t` pieces are on the braid and `t-1` are not. This gives the two degrees as numbers, but every piece takes both parts in turn.

**The steps between letters.** With `N` letters of degrees `t-1` and `t` there are `2N-1 = 4t-3` different steps, the crossings of `T(2, 4t-3)`. Here I find only the count. The crossings of that closed braid are all alike and lie in a circle. The steps lie on a line, with a middle one, zero.

## 3a. All strands over one point (added later the same day, at the manager's request)

**A petal picture** draws a closed thread as a flower. It is a statement about the closed braid as it is seen, and not about the open braid. There is one crossing point, and the thread passes through it again and again, each time at another height. After each pass it makes a simple loop, a petal, and comes back. The petal number is the least number of passes.

**The theorem.** For `n`, `s` without common factor and `2 ≤ n < s < 2n`, the petal number of `T(n, s)` is `2s-1` (Lee and Lee, Theorem B). For `T(t, 2t-1)` with `t ≥ 3` it is `4t-3`, and this case is already in Kim, No and Yoo, Theorem 1. The trefoil is the case `t = 2`, with 5. So both numbers belong to **one** closed braid for every `t`: `N(t-1)` double crossings at least, or `4t-3` passes over one point. For `T(3,5)` they are 10 and 9. No second closed braid and no equal genus is needed.

*Checked here:* a flower with the heights 5, 7, 4, 9, 3, 8, 2, 6, 1 has the Alexander polynomial of `T(3,5)` (at three test values), and no flower with seven passes has it.

**Is it the "common tick", one point where everything meets?** Partly.
- *True:* every two passes meet, exactly once, at the same point of the picture. The picture is nothing but the order of the heights, a permutation of `4t-3` numbers.
- *What it says about the braid, from the proof of Lee and Lee:* `(σ₁…σ_(t-1))^(2t-1)` is one full turn of `t` strands and then `t-1` more steps. One full turn with one step takes `2t+1` passes, and each further step two more: `2t+1 + 2(t-2) = 4t-3`. So the flower holds one full turn, but it is not itself the full turn.
- *Not true:* the passes do not happen at the same time. They come one after the other along the thread, at different heights. The common point is a point of the projection, seen from above. A common tick is one moment for different clocks. So for the tick this is a picture, and not a relation.

**Are nine passes and ten crossings ever multiplied?** I found no natural way.
- They belong to two different drawings of the same closed braid. No drawing shows both: the flower with nine passes has 36 pairs at its point, and not ten.
- Nine passes have 45 pairs if a pass may be paired with itself, and 90 is twice that. But this is `n(n+1)` from nine alone. For general `t` it is `(4t-3)(4t-2)`, the form of the linked loops, and not passes times crossings. The pairs of a pass with itself do not occur in the picture.
- Both are least numbers over all drawings. Such numbers are compared, and I know no result that multiplies them.

So the product is still put in. I also have no map from the steps between letters to the passes: the passes lie in a circle, the steps on a line.

## 4. Most information for least computation (P3)

*The rule:* `N` pieces, every two meet; pay for each crossing. At least `N(N-1)/2` crossings are needed, and with that number each pair meets once. What reaches it?

| Conditions added | Result |
|---|---|
| none | many; for `N` open strands the half twist, which is the known least word |
| one thread, closed braid, all crossings of one kind, `N = 5`, ten letters | on 3 strands: 42 words of 682, all of them `T(3,5)`. On 5 strands: 1760 words of 260880, and in each one letter occurs only once, so a crossing can be untwisted |
| the same, and the closure has no diagram with fewer crossings | `T(3,5)` only |
| one thread, all crossings of one kind, and the drawing is not a closed braid | others (found by the independent reader). One has genus 3 and not 4. Its drawing is alternating with nothing to untwist, so it needs ten crossings |
| closed braid, one thread, signs free | others: the diagram of `T(3,5)` with alternating signs has the same pieces and is the knot 10_123 |

*Other numbers of strands.* A word with ten letters cannot close to one thread on an even number of strands, by parity. On 7 or more strands there are at least six kinds of letters. Ten letters are too few to use each twice, so again a crossing can be untwisted. So for closed braids and `N = 5` the list is complete. For `N = 7` and more I made no search of words, and there the uniqueness is open.

*Why the condition is needed.* If the drawing need not be a closed braid, the result is not unique. The reader searched all drawings on the sphere with five pieces and positive crossings. Fifty labelled ones are alternating with nothing to untwist, and none of them is `T(3,5)`. I checked one of them, which is in the script. The condition "a closed braid" was not in the rules of section 1. I had searched braids only and overlooked it, until the reader found these drawings. It agrees with the owner's rule that braids are the objects, which was not made for this result. But the rule does not exclude the other knots as such, only these drawings of them.

*Largest genus instead* (proof by the independent reader). Among the drawings that need ten crossings, `T(3,5)` is the only one of genus 4, without any condition on braids. Genus 4 with ten positive crossings means three loops after smoothing, in a row A, B, C. If A and C lie on different sides of B, the drawing is a closed braid on 3 strands, so the list above applies. If they lie on the same side, it is `T(2,a)` joined to `T(2,b)` with `a + b = 10`, both odd. For `a, b ≥ 3` it is alternating, and the reader's search found no such drawing with three loops. For `a` or `b = 1` a crossing can be untwisted.

**By count alone it is not forced.** Closed braids `T(p, m)` of one thread with `N(N-1)/2` crossings:

| N | 3 | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|---|
| pairs | 3 | 6 | 10 | 15 | 21 | 28 | 36 |
| closed braids | T(2,3) | none | T(3,5) | T(2,15), T(4,5) | T(2,21), T(4,7) | T(3,14), T(5,7) | T(5,9) |

For even `N` no `T(p, m)` has the property of section 3, since `2p-1` is odd. `T(4,5)` has 15 crossings but 5 pieces, and some pairs meet twice.

**"Least" does not choose the conditions.** That the drawing is a closed braid fits the owner's rule. That all pairs must meet, that the thread is one, and that the signs are equal is put in. This is the same limit as in the count of pairs of strands.

## 5. Neighbouring degrees (P4)

The braid needs only that `N` is odd; its number of strands is then `(N+1)/2`. For two strands of degrees `d < e` this is the larger degree exactly when `e = d+1` (Lean `strands_are_neighbours`). So neighbours are needed only if the braid is to run on `e` strands. That is a condition put in, not a result.

## 6. Comparisons (P5)

**With the earlier count of today.** Ten, or nine without the pair `VV`, is there the least number for five *different* strands, by the half twist. Here it is ten for five pieces of *one* thread. The numbers agree because both are all pairs once. The braids differ: closed up, the half twist gives three loops, and not one thread. That light is one direction of four, so a quarter of all pairs, belongs to the letters. It does not carry over, since the pieces are not letters.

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
- An earlier version of this note said that `T(3,5)` is the only result for one thread with crossings of one kind. That was too wide. I had searched closed braids only.
- A first run of the search counted words that leave a strand untouched. Those close to links. They are removed.
- The letters of `V` and `W` are counted with the line as 1, as the manager asked.
- **Literature.** Crossing number and genus of torus knots: standard (Murasugi 1991), from memory. Petal number: E.-K. Lee and S.-J. Lee, *Petal grid diagrams of torus knots*, J. Knot Theory Ramifications (2023), [doi 10.1142/S0218216523500992](https://doi.org/10.1142/S0218216523500992), [arXiv 2310.19486](https://export.arxiv.org/abs/2310.19486), Theorem B and Corollary 4.10, read in the arXiv version. Cited from there: H. Kim, S. No, H. Yoo, J. Knot Theory Ramifications 31 (2022) 2250096, Theorem 1; Z. Nie, *Petal diagram from simple braids* ([arXiv 2310.09569](https://export.arxiv.org/abs/2310.09569)), who has Theorem B independently; C. Adams and others, *Knot projections with a single multi-crossing*, J. Knot Theory Ramifications 24 (2015) 1550011; lower bound by N. Kuiper's superbridge index, Math. Ann. 278 (1987) 193-210. That 10_123 is the closure of the alternating word: knot tables, from memory. That an alternating drawing with nothing to untwist has the least number of crossings: Kauffman, Murasugi, Thistlethwaite (1987), from memory. I found no source for "every pair of pieces meets once" (one search); it is easy, so it may well be known.
