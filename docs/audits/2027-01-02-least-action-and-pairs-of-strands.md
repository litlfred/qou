# Least action and the number of pairs of strands

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text.
Owner, 2027-01-02, relayed by the swarm manager: *"use least action to get [9] ans [10] minimal for funadwmtnal strand counting across all sectors/interacrions"*.
Follows `2027-01-02-torus-knots-and-tetrahedral-folding.md` (#22969).

## 1. Rules, fixed before the results

*Known beforehand:* the counts 9 and 10, the target, and the manager's computations (a) to (d) as sent with the quote. I had sketched A2, A3 and A6 in my head. I had not yet read the page on least action.

- **A1. The principle.** The hypotheses of `prop:least-action-principle` are compared with the use made here. I say which part of the answer comes from "least" and which from the condition that is put in.
- **A2. Equal weight (the deciding question).** Is there a line, or another object of the model, that sees every pair of different letters with the same weight? It is answered for general degrees `d`, `e`. An object that needs a premise is listed with the premise.
- **A3. Leaving out one pair.** A reason to leave out `VV` counts only if the same reason, applied to `W`, does not change the answer.
- **A4. From length to `[c]`, and the product.** As in K4 and K5 of #22969. The base must come out as `q`.
- **A5. Theorem or choice.** Each statement is marked as a theorem for every datum or as a choice. The route is compared with the one by surface, genus and knot.
- **A6. The tetrahedron index.** I say which charges it has in this figure, and whether V, W and L give them. No number is drawn from it.
- No measured number is used.

Two questions were added later, before their answers were written:
- **A7. Strong and weak.** The manager proposes to label a side of the figure by the letters that its tetrahedra *share*. I ask whether this follows from `def:strand-force`, or is as free as the first labelling.
- **A8. All diagonal parts at once.** Which process acts by all of them, and is the share of light in it fixed by projection?

## 2. Answer

1. **The count is a theorem for every datum, and it needs no surface, genus or knot.** If every two of `N` strands must cross, the least number of crossings is `N(N−1)/2`. For `N = 5` it is 10. If one pair of neighbours must not cross, it is 9.
2. **But "least" does not choose the condition.** Without it the least action is zero crossings. "All pairs cross, except `VV`" is put in by hand.
3. **The deciding question has a clear answer. No single neutral line sees all pairs with the same weight.** That is a theorem for every datum with at least 3 letters. Electric charge cannot, and `L` cannot.
4. **Something else can:** all diagonal parts of `V`, `W` and `L` together. They give every pair the same weight *exactly* under the premise of one scale. The weight is then `−1/5`, and not 1.
5. **The base `q` comes out only for five strands of one kind** in their exterior state. That is an added datum, not in S0 to S2.
6. **So this does not derive `q[9][10]`.** It is a better source for the plain numbers 9 and 10 than the knots.

| statement | status |
|---|---|
| least number of crossings with all pairs: `N(N−1)/2`, reached only by the half twist | theorem, every `N` |
| with one pair left out: one less, exactly if the pair is adjacent | theorem, every `N` |
| all pairs must cross | choice |
| `VV` is left out in one process and not in the other | choice; the one reason found gives other numbers |
| no neutral line sees all pairs alike | theorem, `N ≥ 3`, Lean |
| all pairs alike under one scale, and only then | theorem, all `d`, `e`, Lean |
| strong and weak by what the tetrahedra share | choice, agrees with the pages |
| over all pairs light has the share `1/(N−1)` | theorem under one scale, for every neutral direction |
| `[c]` at `q` | needs five strands of one kind, and braid minus mirror |
| the product, and the extra factor `q` | no reason |

## 3. Least action (A1)

**The count.** In a positive word each crossing exchanges two neighbours. If all pairs cross, there are at least `N(N−1)/2` crossings. With equality each pair crosses once, so the order is reversed, and by Matsumoto all such words are one braid, the half twist. For `N = 5` there are 768 words, all ending in the same order.

**One pair left out.** If all other pairs cross exactly once, the pair left out must be adjacent in the order. Then the least number is `N(N−1)/2 − 1`. For a pair that is not adjacent some pairs must cross more often. For `N = 5` the least numbers are then 10, 11 and 12. So the manager's statement (a) is right, and so are the tours in (b).

**Do the hypotheses of the page fit?** `prop:least-action-principle` says: for positive words on equal strands, with one crossing algebra and one trace, the action is the number of crossings.
- *Positive words:* yes.
- *Equal strands:* no. Here there are 2 strands `V` and 3 strands `W`. By S0 a crossing of `V` with `W` is invisible to both. Taken apart, the page gives the action 1 for the two `V` and 3 for the three `W`, together **4 and not 10**. The six mixed pairs have no action of this kind.
- *The set:* the page finds the least word *in a given set*. It does not give the set.

So "least action" is the right name for five strands of one kind, and for no others on the page.

## 4. Who sees every pair with the same weight? (A2)

**No line.** Let a line give letter `i` the charge `x_i`. A pair then has the weight `x_i x_j`. Suppose that all pairs have the same weight, that it is not 0, and `N ≥ 3`. Then `x_i x_k = x_j x_k` with `x_k ≠ 0`, so all charges are equal. But the charges of all letters add up to 0, since the volume is the vacuum. So `N x = 0`, and all charges are 0. If all pairs have the weight 0, at most one charge is not zero, and by the sum it vanishes too. ∎ (Lean, `no_line_sees_all_pairs_alike`, over every commutative domain in which `N ≠ 0`.)

This covers electric charge, with only 6 pairs not zero, and `L`, with the weights 9, −6 and 4. It holds for every `V_i`, `L_i` with a neutral total.

**All diagonal parts together.** Two different letters of `V` cross with the diagonal exponent `−1/d`, two of `W` with `−1/e`, and a mixed pair with 0. The line adds `κ Y Y'`, with `Y = 1/d` on `V` and `−1/e` on `W`. Equal weight for all pairs means

`−1/d + κ/d² = −κ/(de) = −1/e + κ/e²`.

Each of the two equations gives `κ = de/(d+e)`, which is 6/5 for (2, 3). All pairs then have the weight `−1/(d+e)`. So

> every pair of different letters has the same weight **if and only if** like and unlike strands have one scale.

(Lean, `all_pairs_alike_iff` and `weight_of_all_pairs` for all degrees, `all_pairs_two_three` for (2, 3). That `de(d+e)t = 1` is the condition of one scale is `connecting_iff_all_scales` on main.)

This is a third form of the known condition, beside "one scale" and "the connecting pair is exterior". It shows that the owner's picture, which treats all pairs alike, *is* the premise of one scale.

**It is not light.** This form uses all four neutral directions of the five letters, and light is one of them. Light alone falls under the theorem above.

**And the weight is not 1.** Ten pairs give `q^(−2)`, nine give `q^(−9/5)`. Braid minus mirror then counts at the base `q^(1/5)`.

**Where the base is `q`.** Take five strands of one kind, a strand `X` with 5 letters, in the exterior state `Λ⁵X`. Each crossing, without its scale, acts there by `−1/q`. So a word with `c` crossings minus its mirror gives `±h[c]`. This holds for every `N` and every `c`. But:
- `X` in place of `V` and `W` with a line is an added datum. By S0 no crossing trades a letter of `V` for one of `W`.
- With its scale each crossing acts by `−q^(−6/5)`, and the base is not `q` any more.
- In the actual model, on `Λ²V ⊗ Λ³W` and without scales, the mixed crossings do not count. The half twist gives `[4]`, and `[3]` without `VV`.

## 5. Leaving out VV, and the product (A3, A4)

**A reason for leaving it out.** In the state `Λ²V` the pair `VV` is the volume of `V`, which is the vacuum. So the pair does not show itself to the rest. But the same holds for `W`: in `Λ³W` the three pairs `WW` together are the volume of `W`. Applied to both, the reason leaves the 6 mixed pairs, and not 9. So by A3 it does not count.

**Two processes.** In the tetrahedra the pair `VV` is missing before the move and there after it. That is a reason for two counts, 9 and 10. It is the picture of the earlier note, with its open points. I found no page that runs one process without `VV` and another with it.

**The product** has the same problem as in #22969. One process after the other adds lengths, to 19. A comparison gives a ratio or a difference.

## 6. Compared with the route by surface and knot (A5)

| | surface, genus, knot | pairs of strands |
|---|---|---|
| input | Bring's surface, genus 4, knots and not links | five strands, all pairs cross |
| general degrees | agrees only at (2, 3) | holds for every `N`, with `N(N−1)/2` |
| 9 and 10 | two crossing numbers | with and without one pair |
| "minus one" | no reason | right exactly for `d = 2`, one pair `VV` |
| still chosen | two strands, the part, product, `q` | which pairs cross, one kind of strand, product, `q` |

The second route needs less, and it holds for every datum. Both stop at the same place: the product, and the factor `q`.

## 7. The tetrahedron index in this figure (A6)

**Which charges?** On one tetrahedron: a whole number on each edge, with sum 0 at every corner. Then opposite edges have the same number, and 2 numbers are free. They are the two charges of the index. On the 9 edges of two joined tetrahedra 4 numbers are free, which are exactly the 2 + 2 of the two tetrahedra. After the move there are 6, with one condition, that the tenth edge has total 0. That leaves 5, and one of them does not show on any edge. It is the one that is summed.

*Checked on the identity itself (second reader).* Put `m`, `e`, `−m−e` on the three pairs of opposite edges of a tetrahedron. After the move take `(m₁, e₁+e₃, −m₁−e₁−e₃)`, `(m₂, e₂+e₃, −m₂−e₂−e₃)` and `(−e₃, −m₁−m₂, m₁+m₂+e₃)`; the third uses `I(m,e) = I(−e,−m)`. The tenth edge gets 0, the triangle gets `m₁, m₂, −m₁−m₂` before and after, and the edges to the tips agree. `e₃` shows on no edge.

These numbers have no direction. They only add up to 0 at a corner. A charge that flows along an edge has a direction, so the two are not the same kind of number.

(The index also has a fixed part, a shift from the angles. It is left out here.)

**Do V, W and L give them? No, not if the three letters of `W` are treated alike.**
- On 9 edges a corner of `V` has only its three mixed edges. Their numbers are equal and add up to 0, so they vanish. Then at a corner of `W` the two edges `WW` vanish too.
- This holds even if the two letters of `V` are different, as for electric charge.
- The two plain ways to make a number for an edge fail at once: `x_i x_j` has the sum `−x_i²` at a corner of the full figure, and `x_i + x_j` has `3x_i`.
- With all ten edges there is one solution that treats colours alike: `VV : VW : WW = −3 : 1 : −1`. But it has a number on the tenth edge, which the move does not allow.

So the index sees charges that depend on colour and position, and not the charge of a strand. It is no candidate for the charge of `L`.

## 8. Strong and weak: which label is right? (A7)

**The two labellings.** The same two tetrahedra can be named by the letters that are *left out* (one letter of `V` each) or by what they *share* (the triangle `W`). Both ways work for all degrees: `d` simplices share `W`, and `e` simplices share `V`. They are one fact said twice. So the figure alone does not choose, and there is no contradiction with the pages.

**Does `def:strand-force` choose?** Not by itself. It gives the force of a strand on an object, and it does not speak of simplices. But it does say which pairs feel a force: `V` acts on `V` and not on `W`, and the other way round. So one can ask which strand finds a pair of its own among the edges:

| | pairs `VV` | pairs `WW` | strands with a pair of their own |
|---|---|---|---|
| 2 tetrahedra, 9 edges | 0 | 3 | `W` only: strong |
| 3 tetrahedra, 10 edges | 1 | 3 | both |

- *First row:* this is a reason for "strong", and it agrees with the page.
- *Second row:* the edges do not single out the weak side. What is weak is the *step* from 9 to 10, since it adds the pair `VV`. That fits the reading of T(3,5) as a vertex, and not as a force.
- *Only for `d = 2`:* for `d ≥ 3` leaving out one letter of `V` at a time still shows all pairs `VV`. The manager's guess is right.

**What the page says.** `force-carrier-spectral-interpretation` gives one sentence: the lower crossing number dominates, so T(2,9) goes with the strong force. That assigns the label and does not derive it. The page adds that the label does not change the product.

**Result.** "Label by what is shared" agrees with the pages on both sides, and I recommend it. It is a *choice* with one supporting reason, in the first row. It makes no number. By #22969 it also gives no map from the figure to the knots.

## 9. Which process acts by all diagonal parts? (A8)

**The process.** It is the full turn of two bodies. For two states with the weights `λ` and `μ` the factor *without any exchange* is `q^(2(λ,μ))`, and under one scale `(λ,μ)` is the sum of all diagonal parts. Beside it there are parts that change the states, by exchange of carriers. They do not drop out. Two exchanges can even bring the states back, so what leaves both states as they are is more than this factor. (Example of the second reader: for two different letters of one strand, without scale, the full turn leaves the state alone with 1 in one order and with `1 + (q − 1/q)²` in the other. The factor is 1.) So no process on a page acts by the diagonal parts *alone*. Keeping only them is a reading, as is "long distance" for light.

**The share of light is fixed by projection, yes.** Under one scale the form on the letters is given, and light is the direction `Q`. The part along `Q` is `Q_A Q_B/∑Q_i²`, so `3/4 · Q_A Q_B`. Nothing is free once the scale and `Q` are given.

**But over all pairs together the share does not see the charge.** For every neutral direction `x` the sum of `x_i x_j` over all ordered pairs is `−∑ x_i²` (Lean, `pairs_of_a_line`). Divided by `∑ x_i²` this is `−1`, whatever `x` is. So each neutral direction has the same part of the whole, `1/(N−1)`. For five letters light has one quarter, and the three other neutral directions have the rest.

So the half turn of all strands knows that light is one direction of four. It does not know its charges. This is one more reason why counting all pairs cannot give the strength of light.

## 10. What was checked

- Script `computations/probes/least_action_pairs/checks.py`, exact: least words for 3, 4 and 5 strands, each pair left out, equal weight for degrees 2 to 8, the dimensions in section 7.
- Lean `QOU/Electromagnetism/PairsOfLetters.lean`, compiled directly, no `sorry`, standard axioms. It holds the theorem of section 4, "if and only if one scale", and the sum over pairs of section 9. The full library was not built.
- By hand, with a second reader: the rest.
- Not shown: that no other object sees all pairs alike.

## Literature

- H. Matsumoto, C. R. Acad. Sci. Paris 258 (1964) 3419–3422: two shortest words for one permutation are the same braid. From memory.
- Kwan Mei-Ko (1962), the shortest closed tour over all edges. From memory.
- For the index see the literature in #22969.
