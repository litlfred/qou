# Why nine states: points, curves and shapes

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no definition, no comparison with a measured value.

Owner, 2027-01-02, relayed by the swarm manager: *"keep pushing on the blow-up and why 9 states"*.

Two readings of the manager are tested. **Shapes:** a surface of genus `g` has `3g-3` independent shapes, 9 for genus 4, and `3g-2` with one marked point. **Points:** the two-sheeted surface `x² = y^n` has `n` swap points, and `n` points on a sphere are, up to a factor, one state of the strand of `n` copies of `V`.

## 1. Rules, written before the calculation

- **S1. General first.** Every statement is made for general `n`, general genus and general number of sheets. Genus 4 is put in last.
- **S2. Count or states.** "Nine states of one strand" is granted only if a weight that a page gives (the cap weight of `V`, or the dilation of the cone) makes the nine an even ladder with step `q²`. A count alone is called a count.
- **S3. Same rule for all.** Whatever rule picks the points for two sheets is applied to three sheets and to the closed surface, and the result is reported.
- **S4. Point or state.** Is a configuration of points a state? Decided at `q = 1` and, separately, at real `q`.
- **S5. Map or chance.** For the icosahedral group, is there a true map between the shapes of Bring's surface and the strand of nine states?
- **S6. One picture.** Do nine points, of which the observer holds one, give the *product* `[9][10]`, or another value?
- **S7. Choices** are counted and compared with the five of `2027-01-02-tetrahedral-flip-and-light.md`, section 10.
- No weight is fitted. "No" is an answer.

*Known before these rules:* the target `[9]`, `[10]`, all claims of the manager, and in my head: the closed two-sheeted surface has `2g+2` swap points and not `2g+1`; the curves between neighbouring points are the chain of earlier notes; and for three or more sheets the weights of the cone have no constant step. Open to me: S5.

## 2. Answer

1. **With two sheets there is a reason for nine, with the right weights.** The dilation of the cone `x² = y^n` itself gives `n` even steps, for every odd `n`. So `[n]` is the graded count of the places of `n` swap points, and `n = 2g+1` for genus `g`.
2. **With three or more sheets there is none.** For `x³ = y⁵`, the cone of `T(3,5)`, the weights 1, 4, 6, 7, 9, 10, 12, 15 are eight and no ladder. So the page-made Wick step does not give `[9]` there.
3. **The shapes of a surface, `3g-3`, give the number only.** On Bring's surface there is a true map to the strand of nine states, but only for the icosahedral group and not for the cap weight.
4. **The product `[9][10]` does not come from nine points of which one is held.** It comes, as on the chain of earlier notes, from comparing nine points with ten.
5. **Least action gives nine states without two sheets** (section 5a): eight strands of `V`, one for each of the `2g` loops, have `2g+1` states of least cost, for *every* connected arrangement, the branched tree of `T(3,5)` included. That each loop carries one `V`, and that neighbours pay for a cap and cup, are put in.
6. So "8 strands" is traced back to genus 4 and one of these two sets of premises. It is not derived.

## 3. Points (S1 to S3)

**The ladder.** Write `x² = y^n + a₁y^(n-1) + ... + a_n`, and let the cone be stretched by `y → q²y`, `x → q^n x`. Then `a_k` has the weight `2k`. The sum over the `a_k` is `q² + q⁴ + ... + q^(2n) = q^(n+1)[n]`. These `n` numbers are the places of the `n` swap points, where the two sheets meet.
- Without `a₁`, the common shift, `2g` are left, the true shapes near the tip. For genus 4: eight.
- *The step is no choice here,* if `y` is the ratio of the two letters of `V`: their cap weights are `q` and `q⁻¹`, so `y` has `q²`.
- *Why only two sheets.* For `x^p = y^m` without common factor, `3 ≤ p < m`, the highest weight is `pm` and the next is `pm - p`. A constant step would be `p`. But `pm - m` is a weight too, and `p` does not divide `m`. ∎ The script confirms it for `m < 30`.

**The same polynomial on the chain.** Neighbouring swap points are joined by a curve. So `n` points give a chain of `n-1` curves, and the form of the chain note has the determinant `1 + t + ... + t^(n-1)`, at `t = q²` the same ladder (`chainDet_geom`, Lean). Both hold for every `n`. I have no map that explains why.

**Three sheets in the same form.** The eight curves of `T(3,5)` form `E8`. Its determinant is `1 + t - t³ - t⁴ - t⁵ + t⁷ + t⁸`, which is 1 at `t = 1`, and not nine.

**The closed surface.** In the window `x² = y^n`, `n` odd, one more swap point sits at infinity. The closed two-sheeted surface of genus `g` has `2g+2`: ten for genus 4. With three sheets and only simple swap points it has twelve, by the formula of Riemann and Hurwitz. In general the window of `T(p,m)` has `(p-1)m` swap points, one for each crossing. Only for two sheets can they be placed freely.

## 4. Is a configuration a state? (S4)

- *At `q = 1`:* yes, up to a factor. A form of degree `n` in the two letters of `V` has `n` zeros on the sphere, and every set of `n` points comes from one form (standard).
- *At real `q`:* not as it stands. The two letters no longer commute, and a form does not split into points without an order. What remains are the states with `k` letters up and `n-k` down. They are exactly the configurations *that the dilation keeps*: `k` points at one end and `n-k` at the other. There are `n+1`, with the weights `n, n-2, ..., -n`, each once.
- So a loop of `n` strands does count configurations: those at rest under the Wick step. This is the best reason I have for "the loop runs over each state once". It does not say why the vacuum has such a loop.

**Two dictionaries, one apart.** They must not be mixed.

| | nine points | ten points |
|---|---|---|
| a strand for each *point* | 9 strands, `[10]` | 10 strands, `[11]` |
| a strand for each *curve* between neighbours | 8 strands, `[9]` | 9 strands, `[10]` |

The manager's pair of 8 and 9 strands is either 8 and 9 *points* (first row) or 9 and 10 *points* (second row). The second fits genus 4 better: nine points in the window and the tenth at infinity, or all ten in the window. In general `[2g+1][2g+2]`.

## 5. One picture or two? (S6)

Let the observer hold one of nine points. In the strand language nine strands split into eight and one. This does explain the single `V` and the neighbours 8 and 9. But it is *one* loop of nine, seen as eight and one. Closed, it gives `[10]`, and compared with the eight it gives `[10]/[9]`. The product needs two loops that do *not* share their points, and that is 17 points and not 9.

The product does come from a comparison: with one point more, the answer at the end of the chain goes from `[8]/[9]` to `[9]/[10]`, apart from the factor in front. The difference is `1/([9][10])` (`response_step`, `step_q`, Lean, for every `n`). So the picture with points is:

> The last swap point moves from infinity into the window. What the free end answers changes by `1/([2g+1][2g+2])`, up to the factor `q`.

This is the known chain, now with a meaning for 9 and 10 as numbers of points. It is not a new derivation.

## 5a. Least cost (added after the rules; lead shared with the swarm W-FSC)

W-FSC, relayed by the manager: put one `V` on each of the `2g` handle loops; among whole strands only the one with `2g+1` states has the loop value `[2g+1]`. Why this part? The manager: because it costs least, if a cap with a cup between neighbours costs. The manager also found that the determinant of section 3 is not `[9]` for the tree of `T(3,5)`, and asked what least cost gives there.

**Result: the same nine states, for a row or a tree.** Let the strands stand at the corners of a tree drawn in the plane, and let each edge carry a cap with a cup. The states on which all of them vanish are `n+1`, those of the one strand `Symⁿ V`.
- *Proof.* Where the cap-cup of an edge is zero, its crossing acts by the one number `q`. The crossings along the edges of a plane tree generate the braid group, and all are conjugate to each other. So every crossing acts by `q` on such a state (Lean `least_cost_eq`, over every commutative ring), also those of a row. For a row the count `n+1` is standard: the states are fixed by their value on ordered words. ∎
- *Check:* eight strands at `q = 3/2` (mod a prime): 9 for the row and 9 for `E8`. Two separate pieces give more: two pairs have 9 instead of 5.
- So the manager's remark that "neighbours in a row" is used also here is not needed. Only *connected* is used. For every genus: `2g` loops give `[2g+1]`, one loop more gives `[2g+2]`.

**What it does not explain.**
- *Loops and strands.* In the usual dictionary a turn along a loop is a crossing *between* two strands, so eight loops in a row belong to nine strands. Least cost of nine strands gives `[10]`. "One `V` for each loop" is another dictionary, and no page that I know gives it.
- *The two counts disagree for the tree.* The determinant of the loops is 1 at `q = 1`, and the states of least cost are nine. For the row both are nine.
- *The cost.* For real `q > 0` a cap with a cup is a non-negative operator, so zero is least if it *costs*. If it gains, the answer is another one. A note of today finds no energy of caps and cups in the formula for one nucleon (`2027-01-02-cap-cup-energy-one-nucleon.md`). So the cost is a premise.
- *The product* again needs two separate loops, or the comparison of `2g` with `2g+1`.

**Points or loops?** The manager asked which to keep. Keep the loops: no point has to be held, `[2g+1][2g+2]` follows from `2g` and `2g+1` loops, and no second point for a cap and cup has to be assumed. I would not use "the observer holds two points": it is fitted to the numbers.

## 6. Shapes (S5)

**The number.** `3g-3 = 2g+1` only for `g = 4`. So shapes and points agree there by chance of the two formulas.

**The weight.** On Bring's surface the nine shapes are products of three forms on one sphere and three on the other. Their cap weight is `[3][3]`, not `[9]`.

**A true map, for the finite group.** The second three-dimensional representation sits in the binary forms of degree 6. Multiplying by the forms of degree 2 gives the forms of degree 8, and this is one to one onto all nine (script, exact). So nine shapes and the strand of nine states are the same for the icosahedral group, by a real map and not only by equal characters. But the second factor consists of sums of different cap weights. So the map does not carry the cap weight, and `[9]` does not pass over. At real `q` the finite group does not act on the strand.

**The nine cutting loops.** They are the edges of a network with 6 vertices. For nine equal steps one would like a symmetry that turns them in one cycle. There is none: its third power would have to fix all six vertices and turn three parallel edges, and a connected network of genus 4 has no three parallel edges (by hand). The most even network, three corners joined to three, gives 3 x 3 again.

**Which page counts shapes?** None that I found. The probe space of `def:observation` is a span of braid words that the observer chooses. It contains no shapes of a surface.

## 7. What is still chosen (S7)

| | Points, or the chain (sections 3, 5) | Least cost (section 5a) |
|---|---|---|
| 1 | two sheets. Bring's surface has no such map (`quantum-gap-collapse-serre-remark`: not hyperelliptic) | one `V` for each loop |
| 2 | the answer is read at the free end | neighbours pay for a cap and cup |
| 3 | genus 4 | genus 4 |
| 4 | `2g` and `2g+1` loops are compared | two separate strands, from `2g` and from `2g+1` loops |
| 5 | the factor in front, `q` or `1/q` | one letter of `V`, and its direction |
| 6 | the number is the strength of light | the same |

Six on both sides, against five in the flip note, where "8 strands" is one entry. I draw no conclusion from six against five, since the lists are not cut equally fine. The right-hand side fits surfaces with three sheets too, so it does not contradict Bring. Neither is a derivation.

**What would help most:** a page reason that a loop of the surface carries one strand `V`.

## 8. Checks and limits

- Script: `computations/audits/why_nine_states.py`, whole numbers and fractions only. Lean: [`QOU/StandardModel/LeastCostStates.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/LeastCostStates.lean), three theorems, no `sorry`. The theorems of the chain are on main.
- By hand: the argument on the constant step, sections 4 and 5, the cutting loops.
- The map in section 6 uses Klein's form `xy(x¹⁰ + 11x⁵y⁵ - y¹⁰)`. It splits the forms of degree 6 into 3 + 4. That the 3 is the second one and not `Sym² V` is standard (spin 3 under the icosahedral group is `3' + 4`).
- The note was first written before the manager's third message. Sections 5a and 7 and answers 5 and 6 are from after it.
- **Literature**, from memory: crossings along a plane tree generate the braid group (Sergiescu 1993); deformations of `x^p = y^m` and their weights (Milnor; Brieskorn); forms and points on the sphere (Majorana); Klein's book on the icosahedron. `H⁰(2K)` of Bring's curve as `4 + 5` is from the manager's message and agrees with forms of bidegree (2,2) on the quadric. Not searched: whether the last map is in print.
