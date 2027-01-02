# What are the five coordinates of Bring's surface?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Follows `2027-01-02-genus-from-the-braid-clock.md` and section 3d of `2027-01-02-why-nine-states.md`.

Owner, verbatim, relayed by the swarm manager: "keep pushing on what Bring's five are, try the clock ticks".

**The open point.** Genus 4 came from the symmetry of all five letters. This lets a letter of V change places with a letter of W, and no page allows that.

**The manager's proposal.** The five coordinates are *values*, not letters that change places. Take an operator `F` that keeps both strands, with values `x₁, x₂` on V and `x₃, x₄, x₅` on W. Bring's surface is the set of values, up to a common factor, for which the joint traces of `F`, `F²` and `F³` vanish.

No rules were committed before the work, and the target was known. So this is a check of a proposal and not a test.

## 1. Answer

1. **The proposal works, and more than the manager said.** No letter of V goes to W. The surface is the space of such operators `F` with an order of the values *inside* V and *inside* W. Its own exchanges are then only those of the two strands.
2. **Genus 4 needs neither the symmetry of five letters nor equal weights.** One condition each of degree 1, 2 and 3 on five values gives genus 4, whenever the curve is smooth. With weights it is smooth for *all* positive weights. So `2g+1 = 9` survives when V and W count differently. What is lost is that the curve is Bring's.
3. **The first condition has a page reason.** An infinitesimal motion of the charged strands V and W has joint trace 0 (axiom S1). The conditions of degree 2 and 3 have none. They are chosen.
4. **The clock is on the surface, but it does not move along it.** The five ticks at a fifth of a turn are a point. If all values are phases, these points are the *only* ones. If all values are real, there is none. So no observable and no symmetry of the strands in the usual sense walks along the surface.
5. **Without an order of the values the surface is a sphere.** So genus 4 needs someone who tells the values inside V and inside W apart.

## 2. No exchange of unlike letters

Let `F` be diagonalisable. (Where two values are equal, and the surface has such points, this has to be asked.) Two such operators `F = F_V + F_W` are the same up to a change of frame in V and in W exactly if their values agree, in any order inside V and inside W. So the space of these `F`, up to frame and a common factor, is the surface divided by `S₂ × S₃`. This is a sphere (script). The surface itself is the same space with an order of the values in V and one in W. It is in one piece, and the exchanges are `S₂ × S₃`, as the axioms allow.

| What is told apart | Genus |
|---|---|
| all values | 4 |
| values of W only | 1 |
| values of V only | 0 |
| nothing | 0 |

With equal weights the surface has more symmetry, all of `S₅`. This is then a *consequence*: the joint trace does not see which value belongs to which strand. This replaces the row "letters of different strands change places: chosen" in section 5 of the note on the clock.

## 3. Genus 4 without the symmetry

**Statement.** Let `N ≥ 5` and let `w₁, …, w_N` be weights, none of them zero, over a field of characteristic 0. The curve `Σ w_i x_i^k = 0` for `k = 1, …, N-2` in the space of `N` values up to a factor is singular if and only if some of the weights, one or more, have the sum zero.

*Proof.* The matrix of derivatives has the entries `k w_i x_i^(k-1)`. Its rank is the smaller of `N-2` and the number of different values. So at a singular point there are at most `N-3` different values. Group the equal ones. The sums of their weights solve `Σ_j W_j y_j^k = 0` for `k = 1, …, N-2`, and since the `y_j` are different, `W_j = 0` for each `y_j ≠ 0`. Conversely, if some weights have the sum zero, put 1 there and 0 elsewhere. (If these are all the weights, all values are 1.) That point has at most two different values, and two are at most `N-3`. ∎ The first half holds for every `N ≥ 3`. The second needs `N ≥ 5`: for `N = 4` only the sum of all weights counts (found by the checker). For five letters there are at most two values, and the step is **Lean** `weight_sum_zero`, in every ring without zero divisors.

- **Positive weights never have the sum zero.** So every choice of positive weights gives a smooth curve of the same genus as the power sums: `1 + (N-2)!·((N-1)(N-2)/2 - N)/2` (standard, for smooth complete intersections). For five: 4.
- This covers a weight `a` on V and another weight `b` on W. It also covers the cap weights `q, q⁻¹` and `q², 1, q⁻²` for real `q > 0`, if `F` keeps each letter. Then no exchange of letters is left at all, and the genus is still 4.
- **If V counts against W** with `2a + 3b = 0`, the curve is singular. So the sign matters.
- If the weights are not the same in the three degrees, I only know that almost all choices are smooth.
- Genus 4 by itself: a curve of genus 4 that is not hyperelliptic *is* one quadratic and one cubic condition on four numbers (classical). So "degrees 2 and 3" and "genus 4" say nearly the same. This is a translation and only half a reason.

*Strand by strand instead of jointly* (with equal weights; corrected by the checker):

| Conditions | Result |
|---|---|
| degree 1, 2, 3, all joint | genus 4 |
| V and W traceless one by one, and a joint quadratic one | sphere |
| V and W traceless one by one, and a joint cubic one | V drops out of the cubic. Three spheres through one point |
| joint trace, and a quadratic condition for V and one for W | the one for V splits into two factors, for all weights. Two spheres |

So "jointly" decides: strand by strand every piece is a sphere.

## 4. Why these conditions?

- **Degree 1:** yes, if `F` is an infinitesimal motion of the *charged* strands `V_y ⊕ W_x`. Axiom S1 makes the determinant of this sum trivial, so `tr_V F + tr_W F = 0`, with equal weights.
  - *The line makes genus 4 possible* (the checker). Without it `F` would keep a volume form on each strand. Then both traces vanish one by one, and all pieces are spheres.
  - For a turn, S1 gives determinant 1 and not trace 0. So for the clock of section 5 the condition of degree 1 has no reason from S1.
- **Degrees 2 and 3:** no page. S1 says nothing about them. The quadratic one alone is a real condition, since the charge that keeps both strands does not meet it: `F = (3, 3, -2, -2, -2)` has `tr F² = 30` and `tr F³ = 30`.
- **Two conditions and not one or three:** one leaves a surface of two dimensions. All four traces leave only points. "One free motion" is a wish for a curve. It is the same choice as "a family with one parameter" in the note on the clock.

## 5. The clock

Five consecutive ticks at a fifth of a turn are `1, z, z², z³, z⁴`. The traces of the powers 1 to 4 vanish. So it is a point of the surface, one of the 24 with a five-fold turn, and the strands cancel each other there: `tr_V = -tr_W ≠ 0`. All this is as the manager said.

**But the clock does not run along the surface.** Let all five values be phases, as for a turn of the strands. Then the inverse of each value is its conjugate. If the first three traces vanish, so does the sum of the inverses, and with it the fourth symmetric sum (**Lean** `fourth_zero`). Then `x_i⁵` is the same number for all `i` (**Lean** `fifth_power`). So the values are a regular pentagon.

| Values of `F` | Points on Bring's surface |
|---|---|
| all real (an observable) | none, since `tr F² > 0` |
| all phases (a turn of the strands) | the 24 pentagons only |
| neither | all others |

So between two ticks the clock leaves the surface. Who moves along it is an `F` that is neither an observable nor a turn. I know no such operator on the pages. For a Higgs field, which goes from one strand to another, the block form `F_V + F_W` does not fit.

## 6. The manager's questions

1. *Joint trace with equal weights?* For degree 1 it follows from S1. For degrees 2 and 3 it is allowed but not forced. Genus 4 does not need it, Bring does.
2. *Why `N-2` traces?* No page. It is the old choice "one parameter" in new words.
3. *Marking.* It needs only orders inside each strand. But what does not depend on the observer is the space without order, a sphere (`observation-closure-reading`: closed diagrams do not change under a change of frame). So genus 4 belongs to an observer who tells the values apart.
4. *Which `F`?* Open. Section 5 excludes observables and turns.
5. *The fourth trace and `D⁴`.* Not used.

## 7. Choices

| Before (clock note and the page) | Now |
|---|---|
| letters of different strands change places | gone |
| least genus, or one crossing and two roots | gone |
| a family with one parameter | one quadratic joint condition |
| | one cubic joint condition |
| all letters are marked at once | the values are told apart inside V and inside W |
| letters are moving points of a braid | there is an `F`, an infinitesimal motion that keeps both strands, with values neither real nor phases |
| the base curve of the model is this surface | the same |

Six become five. The one that was *against* the axioms is gone. The new ones are allowed by the axioms and not forced by them. To get Bring's surface itself, and not only genus 4, equal weights in degrees 2 and 3 are needed too.

**For the nine:** it needs "five values, one condition each of degree 1, 2 and 3, values told apart". It does not need the symmetry `S₅`.

## 8. Checks and limits

- Script: `computations/audits/what_brings_five_are.py` (exact: genera, quotients from the covers with orders 2, 4, 5, singular points in five cases modulo 1021, the clock).
- Lean: [`QOU/BringsSurface/ValuesOfTwoStrands.lean`](../../folio/quantum-observable-universe/lean/QOU/BringsSurface/ValuesOfTwoStrands.lean), three theorems, no `sorry`. The general statement of section 3, the genus formula and section 2 are by hand or standard.
- Section 2 is at `q = 1`, or for operators `F` that commute with everything that is used. A braided form is not worked out.
- I searched main for joint traces, weighted power sums and ticks of the clock and found none of this. The idea of an order of the values as a cover is known for Higgs bundles ("cameral cover", Donagi), from memory.
